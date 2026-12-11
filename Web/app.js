// Modellparameter
const MODEL_WIDTH = 96;
const MODEL_HEIGHT = 96;
const THRESHOLD = 0.80;
const REQUIRED_SAME_RESULTS = 3;
const INFERENCE_INTERVAL_MS = 150;
const COMMANDS = {
  forward: 'F',
  backward: 'B',
  left: 'L',
  right: 'R',
  background: 'S'
};

// DOM-Elemente
const $ = id => document.getElementById(id);
const video = $('video');
const canvas = $('canvas');
const ctx = canvas.getContext('2d', { willReadFrequently: true });
const classifier = new EdgeImpulseClassifier();

// Laufzeitstatus
let stream = null;
let running = false;
let serialPort = null;
let serialWriter = null;
let serialReader = null;
let serialBuffer = '';
let previousLabel = '';
let sameCount = 0;
let lastSent = '';

canvas.width = MODEL_WIDTH;
canvas.height = MODEL_HEIGHT;

// Hilfsfunktionen
function log(message) {
  $('log').textContent =
    `[${new Date().toLocaleTimeString()}] ${message}\n${$('log').textContent}`;
}

function setStatus(message, ok = false) {
  $('status').textContent = message;
  $('status').className = ok ? 'ok' : 'warn';
}

function sleep(ms) {
  return new Promise(resolve => setTimeout(resolve, ms));
}

// Modell laden
(async () => {
  try {
    await classifier.init();
    setStatus('bereit', true);
    log('Edge-Impulse-Modell geladen.');
  } catch (error) {
    setStatus('Modellfehler');
    log(error.message);
  }
})();

// Kamera starten
$('startCamera').addEventListener('click', async () => {
  try {
    stream = await navigator.mediaDevices.getUserMedia({
      video: { facingMode: 'user' },
      audio: false
    });
    video.srcObject = stream;
    await video.play();
    $('startRecognition').disabled = false;
    log('Kamera gestartet.');
  } catch (error) {
    log('Kamerafehler: ' + error.message);
  }
});

// Serial-Kommunikation
$('connectSerial').addEventListener('click', async () => {
  if (!('serial' in navigator)) {
    log('Web Serial wird nicht unterstützt. Chrome oder Edge verwenden.');
    return;
  }

  try {
    serialPort = await navigator.serial.requestPort();
    await serialPort.open({ baudRate: 115200 });
    serialWriter = serialPort.writable.getWriter();
    $('serialStatus').textContent = 'verbunden';
    $('serialStatus').className = 'ok';
    log('Arduino mit 115200 Baud verbunden.');
    readSerial();
    setTimeout(() => writeLine('GET_STATUS'), 250);
  } catch (error) {
    log('Serielle Verbindung fehlgeschlagen: ' + error.message);
  }
});

async function readSerial() {
  const decoder = new TextDecoder();
  serialReader = serialPort.readable.getReader();

  try {
    while (true) {
      const { value, done } = await serialReader.read();
      if (done) break;

      serialBuffer += decoder.decode(value, { stream: true });
      const lines = serialBuffer.split(/\r?\n/);
      serialBuffer = lines.pop();

      for (const line of lines) {
        handleSerial(line.trim());
      }
    }
  } catch (error) {
    log('Serieller Lesefehler: ' + error.message);
  } finally {
    serialReader?.releaseLock();
    serialReader = null;
    $('serialStatus').textContent = 'getrennt';
    $('serialStatus').className = 'warn';
    window.dispatchEvent(new Event('serial-disconnected'));
  }
}

function handleSerial(line) {
  if (!line) return;
  log('Arduino: ' + line);
  window.dispatchEvent(new CustomEvent('serial-message', { detail: line }));
}

async function writeLine(line) {
  if (!serialWriter) {
    log('Nicht gesendet, Arduino ist nicht verbunden: ' + line);
    return false;
  }

  await serialWriter.write(new TextEncoder().encode(line + '\n'));
  return true;
}

// Gestenerkennung
$('startRecognition').addEventListener('click', () => {
  running = true;
  $('startRecognition').disabled = true;
  $('stopRecognition').disabled = false;
  log('Gestenerkennung gestartet.');
  classifyLoop();
});

$('stopRecognition').addEventListener('click', () => {
  stopAll('Erkennung manuell beendet');
});

async function classifyLoop() {
  while (running) {
    const started = performance.now();

    try {
      ctx.drawImage(video, 0, 0, MODEL_WIDTH, MODEL_HEIGHT);
      const rgba = ctx.getImageData(0, 0, MODEL_WIDTH, MODEL_HEIGHT).data;
      const features = new Array(MODEL_WIDTH * MODEL_HEIGHT);

      for (let pixel = 0, index = 0; pixel < rgba.length; pixel += 4, index++) {
        features[index] = (rgba[pixel] << 16) | (rgba[pixel + 1] << 8) | rgba[pixel + 2];
      }

      const result = classifier.classify(features);
      const candidates = result.results.filter(item => Number.isFinite(item.value));
      if (!candidates.length) throw new Error('Keine Klassifikation');

      const best = candidates.reduce((a, b) => b.value > a.value ? b : a);
      const key = String(best.label).trim().toLowerCase();
      $('label').textContent = best.label;
      $('confidence').textContent = (best.value * 100).toFixed(1) + ' %';

      if (best.value >= THRESHOLD && COMMANDS[key]) {
        sameCount = key === previousLabel ? sameCount + 1 : 1;
        previousLabel = key;

        if (sameCount >= REQUIRED_SAME_RESULTS) {
          const command = COMMANDS[key];
          $('command').textContent = command;

          if (command !== lastSent) {
            await sendGestureCommand(command, key);
            lastSent = command;
          }
        }
      } else {
        previousLabel = '';
        sameCount = 0;
      }

      window.test1Hook?.(key, best.value);
    } catch (error) {
      log('Fehler: ' + error.message);
      stopAll('Erkennung angehalten');
      break;
    }

    await sleep(Math.max(0, INFERENCE_INTERVAL_MS - (performance.now() - started)));
  }
}

async function sendGestureCommand(command, label) {
  log(`Geste erkannt: ${label} -> ${command}`);
  await writeLine(command);
}

// Stoppbehandlung
async function emergencyStop(reason = 'SOFORT-STOPP') {
  window.dispatchEvent(new Event('emergency-stop'));
  running = false;
  $('startRecognition').disabled = !stream;
  $('stopRecognition').disabled = true;
  $('command').textContent = 'S';
  lastSent = '';
  await writeLine('S');
  log(reason + ': STOP-Befehl S gesendet.');
}

function stopAll(reason) {
  emergencyStop(reason);
  previousLabel = '';
  sameCount = 0;
}

$('emergencyStop').addEventListener('click', () => emergencyStop());

window.addEventListener('beforeunload', () => {
  if (stream) stream.getTracks().forEach(track => track.stop());
});
