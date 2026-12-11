// test2.js –> Testkonzept 2: BLE-Fahrzeugkommunikation
// Test 2 sendet Fahrbefehle und wertet ACKs sowie Timeouts aus.
// Die gemeinsame serielle Verbindung wird von app.js bereitgestellt.
// Messwerte und Auswertungen werden als CSV gespeichert.

// Messdaten und Status
const measurements = [];
const pending = new Map();
let sequenceId = 0;
let autoTestRunning = false;
let disconnectCount = 0;

// Modus-Umschaltung
function updateMode2() {
  const current = $('testMode').value;
  const active = current === 'ble';
  $('blePanel').classList.toggle('hidden', !active);

  if (active) {
    $('gesturePanel').classList.add('hidden');
    $('modeDescription').textContent =
      'Testkonzept 2 -> BLE-Fahrzeugkommunikation: strukturierte Befehle mit Sequence-ID senden, ACK/Timeout erfassen und CSV ausgeben.';
  }
}

$('testMode').addEventListener('change', updateMode2);
updateMode2();

// Serielle Antworten
window.addEventListener('serial-message', event => {
  const fields = String(event.detail).split(';');
  if (fields[0] === 'ACK') handleAck(fields);
  else if (fields[0] === 'STATUS') handleStatus(fields[1] || 'UNBEKANNT');
});

window.addEventListener('serial-disconnected', () => {
  $('bleStatus').textContent = 'UNBEKANNT';
  $('bleStatus').className = 'warn';
  updateDashboard();
});

window.addEventListener('emergency-stop', cancelAutoTest);

function handleAck(fields) {
  // ACK einem Befehl zuordnen
  const id = Number(fields[1]);
  const received = fields[2];
  const status = fields[3] || 'EXECUTED';
  const processing = Number(fields[4]);
  const measurement = pending.get(id) || measurements.find(item => item.sequenceId === id);

  if (!measurement) {
    log('ACK ohne passende Sequence-ID: ' + id);
    return;
  }
  if (measurement.status !== 'PENDING') {
    measurement.status = 'DUPLICATE_ACK';
    measurement.passed = false;
    updateDashboard();
    return;
  }

  measurement.ackTimeMs = performance.now();
  measurement.rttMs = measurement.ackTimeMs - measurement.sendTimeMs;
  measurement.processingUs = Number.isFinite(processing) ? processing : null;
  measurement.status = received === measurement.command ? status : 'WRONG_COMMAND';
  measurement.passed = measurement.status === 'EXECUTED' && measurement.rttMs <= 100;
  pending.delete(id);
  updateDashboard();
}

function handleStatus(state) {
  // Verbindungsstatus anzeigen
  $('bleStatus').textContent = state;
  $('bleStatus').className = state.includes('CONNECTED') && !state.includes('DIS') ? 'ok' : 'warn';
  if (state.includes('DISCONNECTED')) disconnectCount++;
  updateDashboard();
}

function cancelAutoTest() {
  autoTestRunning = false;
}

async function sendTestCommand(command) {
  // Einzelnen Befehl senden
  const id = ++sequenceId;
  const sendTime = performance.now();
  const measurement = {
    testId: $('testId').value.trim() || 'TEST',
    sequenceId: id,
    command,
    distance: Number($('distance').value) || 0,
    scenario: $('scenario').value,
    sendTimeMs: sendTime,
    ackTimeMs: null,
    rttMs: null,
    processingUs: null,
    status: 'PENDING',
    passed: null,
    timestamp: new Date().toISOString()
  };
  measurements.push(measurement);
  pending.set(id, measurement);

  const message = `CMD;${id};${command};${sendTime.toFixed(3)}`;
  const sent = await writeLine(message);
  if (!sent) {
    measurement.status = 'NOT_CONNECTED';
    measurement.passed = false;
    pending.delete(id);
    updateDashboard();
    return measurement;
  }

  log('Testbefehl gesendet: ' + message);
  const timeout = Math.max(100, Number($('timeoutMs').value) || 1000);
  setTimeout(() => {
    if (measurement.status === 'PENDING') {
      measurement.status = 'TIMEOUT';
      measurement.passed = false;
      pending.delete(id);
      log('Timeout für Sequence-ID ' + id);
      updateDashboard();
    }
  }, timeout);
  updateDashboard();
  return measurement;
}

async function startAutoTest() {
  // Befehlsfolge abspielen
  if (autoTestRunning) return;

  autoTestRunning = true;
  $('startAutoTest').disabled = true;
  $('stopAutoTest').disabled = false;
  const count = Math.min(10000, Math.max(1, Number($('commandCount').value) || 100));
  const interval = Math.max(100, Number($('intervalMs').value) || 1000);
  const commands = ['F', 'L', 'S', 'B', 'R', 'S'];
  log(`Automatischer Test gestartet: ${count} Befehle.`);

  for (let i = 0; i < count && autoTestRunning; i++) {
    await sendTestCommand(commands[i % commands.length]);
    await sleep(interval);
  }

  autoTestRunning = false;
  $('startAutoTest').disabled = false;
  $('stopAutoTest').disabled = true;
  log('Automatischer Test beendet.');
}

function quantile(values, q) {
  if (!values.length) return null;
  const rank = (values.length - 1) * q;
  const lower = Math.floor(rank);
  const upper = Math.ceil(rank);
  return values[lower] + (values[upper] - values[lower]) * (rank - lower);
}

function updateDashboard() {
  // Kennzahlen aktualisieren
  const total = measurements.length;
  const success = measurements.filter(item => item.status === 'EXECUTED');
  const rtts = success.map(item => item.rttMs).filter(Number.isFinite).sort((a, b) => a - b);
  const timeouts = measurements.filter(item => item.status === 'TIMEOUT').length;
  const wrong = measurements.filter(item =>
    ['WRONG_COMMAND', 'DUPLICATE_ACK', 'DUPLICATE', 'STALE', 'OUT_OF_ORDER'].includes(item.status)
  ).length;
  const rate = total ? 100 * success.length / total : 0;
  const average = rtts.length ? rtts.reduce((a, b) => a + b, 0) / rtts.length : null;
  const p95 = quantile(rtts, 0.95);

  $('mTotal').textContent = total;
  $('mSuccess').textContent = rate.toFixed(1).replace('.', ',') + ' %';
  $('mAvg').textContent = average === null ? '–' : average.toFixed(1) + ' ms';
  $('mP95').textContent = p95 === null ? '–' : p95.toFixed(1) + ' ms';
  $('mTimeouts').textContent = timeouts;
  $('mDisconnects').textContent = disconnectCount;
  $('mWrong').textContent = wrong;

  const passed = total > 0 && rate >= 95 && (p95 ?? Infinity) <= 100 && wrong === 0;
  $('mResult').textContent = total ? (passed ? 'BESTANDEN' : 'PRÜFEN') : '–';
  $('mResult').className = passed ? 'ok' : 'warn';
  $('measurementRows').innerHTML = measurements.slice(-200).reverse().map(item =>
    `<tr><td>${item.sequenceId}</td><td>${item.command}</td><td>${item.distance}</td><td>${escapeHtml(item.scenario)}</td><td>${Number.isFinite(item.rttMs) ? item.rttMs.toFixed(1) : '–'}</td><td>${item.processingUs ?? '–'}</td><td>${item.status}</td></tr>`
  ).join('');
}

function escapeHtml(value) {
  return String(value).replace(/[&<>"']/g, character => ({
    '&': '&amp;',
    '<': '&lt;',
    '>': '&gt;',
    '"': '&quot;',
    "'": '&#39;'
  }[character]));
}

function downloadCsv(filename, rows) {
  // CSV-Datei herunterladen
  const csv = rows.map(row =>
    row.map(value => '"' + String(value).replaceAll('"', '""') + '"').join(';')
  ).join('\n');
  const url = URL.createObjectURL(new Blob(['\ufeff' + csv], { type: 'text/csv;charset=utf-8' }));
  const anchor = document.createElement('a');
  anchor.href = url;
  anchor.download = filename;
  anchor.click();
  setTimeout(() => URL.revokeObjectURL(url), 1000);
}

function exportSummaryCsv() {
  // Auswertung exportieren
  if (!measurements.length) {
    log('Keine Messdaten für die Auswertung vorhanden.');
    return;
  }

  const groups = new Map();
  for (const measurement of measurements) {
    if (!groups.has(measurement.testId)) groups.set(measurement.testId, []);
    groups.get(measurement.testId).push(measurement);
  }

  const rows = [[
    'test_id', 'befehle', 'erfolgreich', 'erfolgsrate_prozent', 'rtt_mittel_ms',
    'rtt_p95_ms', 'timeouts', 'nicht_verbunden',
    'falsche_oder_ungeordnete_befehle', 'gesamturteil'
  ]];

  for (const [testId, items] of groups) {
    const success = items.filter(item => item.status === 'EXECUTED');
    const rtts = success.map(item => item.rttMs).filter(Number.isFinite).sort((a, b) => a - b);
    const p95 = quantile(rtts, 0.95);
    const rate = 100 * success.length / items.length;
    const timeouts = items.filter(item => item.status === 'TIMEOUT').length;
    const notConnected = items.filter(item => item.status === 'NOT_CONNECTED').length;
    const wrong = items.filter(item =>
      ['WRONG_COMMAND', 'OUT_OF_ORDER', 'STALE', 'DUPLICATE_ACK', 'DUPLICATE'].includes(item.status)
    ).length;
    const passed = rate >= 95 && p95 !== null && p95 <= 100 && wrong === 0;
    const average = rtts.length ? rtts.reduce((a, b) => a + b, 0) / rtts.length : '';

    rows.push([
      testId, items.length, success.length, rate.toFixed(2), average === '' ? '' : average.toFixed(2),
      p95 === null ? '' : p95.toFixed(2), timeouts, notConnected, wrong,
      passed ? 'BESTANDEN' : 'NICHT_BESTANDEN'
    ]);
  }

  const filename = ($('testId').value || 'BLE_Test') + '_Auswertung_' +
    new Date().toISOString().replaceAll(':', '-') + '.csv';
  downloadCsv(filename, rows);
}

function exportMeasurementsCsv() {
  // Einzelmessungen exportieren
  if (!measurements.length) {
    log('Keine Messdaten zum Exportieren vorhanden.');
    return;
  }

  const rows = [[
    'test_id', 'timestamp', 'sequence_id', 'command', 'distance_m', 'scenario',
    'send_time_ms', 'ack_time_ms', 'rtt_ms', 'processing_us', 'status', 'passed'
  ], ...measurements.map(item => [
    item.testId, item.timestamp, item.sequenceId, item.command, item.distance, item.scenario,
    item.sendTimeMs, item.ackTimeMs ?? '', item.rttMs ?? '', item.processingUs ?? '',
    item.status, item.passed ?? ''
  ])];
  const filename = ($('testId').value || 'BLE_Test') + '_' +
    new Date().toISOString().replaceAll(':', '-') + '.csv';
  downloadCsv(filename, rows);
}

// Schaltflächen verbinden
for (const button of document.querySelectorAll('[data-command]')) {
  button.addEventListener('click', () => sendTestCommand(button.dataset.command));
}
$('startAutoTest').addEventListener('click', startAutoTest);
$('stopAutoTest').addEventListener('click', () => emergencyStop('Automatischer Test abgebrochen'));
$('exportSummaryCsv').addEventListener('click', exportSummaryCsv);
$('exportCsv').addEventListener('click', exportMeasurementsCsv);
$('clearMeasurements').addEventListener('click', () => {
  measurements.length = 0;
  pending.clear();
  disconnectCount = 0;
  updateDashboard();
  log('Messdaten gelöscht.');
});

