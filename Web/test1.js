// test1.js –> Testkonzept 1: Erkennungsgenauigkeit (Teilforschungsfrage A)
// Test 1 wertet die von app.js erkannten Gesten aus.
// Modell, Erkennungsschwelle und Entprellung bleiben unverändert.
// app.js übergibt jedes Klassifikationsergebnis über test1Hook an Test 1.
(function () {
  // Versuchsparameter
  const CFG = window.Test1Config = {
    // Zeiten werden beim Start aus dem Menü übernommen (Standard 2 s / 1 s / 2 s)
    VORLAUF_MS: 2000,       // Geste bilden, wird nicht gewertet
    FENSTER_MS: 1000,       // Bewertungsfenster
    PAUSE_MS: 2000,         // Hand zurück in Ruheposition
    COUNTDOWN_MS: 3000,     // Countdown vor dem ersten Versuch
    SCHWELLE_MEHRHEIT: 0.60 // Anteil der Bilder im Fenster für eine gültige Entscheidung
  };
  // Gesten und Labels
  const GESTEN = ['F', 'B', 'L', 'R', 'keine'];
  const ANZEIGE = {
    F: 'VORWÄRTS',
    B: 'RÜCKWÄRTS',
    L: 'LINKS',
    R: 'RECHTS',
    keine: 'KEINE GESTE'
  };
  const SESSIONS = {
    R0: { reihe: 'R0', bedingung: 'normal' },
    A1: { reihe: 'A', bedingung: 'schwach' },
    A2: { reihe: 'A', bedingung: 'gegenlicht' },
    B1: { reihe: 'B', bedingung: '30cm' },
    B2: { reihe: 'B', bedingung: '90cm' },
    C1: { reihe: 'C', bedingung: 'fremd' },
    V0: { reihe: 'V0', bedingung: 'vorversuch' }
  };
  const KUERZEL = ['FG', 'ZS', 'HR', 'ST', 'TE'];
  // CSV-Spalten
  const SPALTEN = [
    'session_id', 'trial_id', 'zeitstempel', 'reihe', 'bedingung', 'person', 'hand',
    'soll', 'ist_roh', 'ist_befehl', 'anteil_mehrheit', 'konfidenz_mittel',
    'bilder_im_fenster', 'unsicher_anteil', 'wechsel_im_fenster',
    't_erste_korrekt_ms', 'status', 'bemerkung', 'block', 'zeiten_ms',
    'git_commit', 'seed'
  ];
  const BACKUP_PREFIX = 'testA_';

  // Aktueller Testlauf
  const S = {
    running: false,
    paused: false,
    plan: [],
    rows: [],
    meta: null,
    current: null,
    lastRow: null
  };

  // Modus-Umschaltung 
  function updateMode1() {
    const current = $('testMode').value;
    const aktiv = current === 'accuracy';
    $('testAPanel').classList.toggle('hidden', !aktiv);

    if (aktiv) $('modeDescription').textContent =
      'Testkonzept 1 -> Gestenerkennungs-Auswertung: Das Programm fordert Gesten in zufälliger Reihenfolge an, wertet jeden Versuch aus und speichert eine CSV pro Session.';
    else if (current === 'gesture') {
      $('modeDescription').textContent =
        `${$('testMode').selectedOptions[0].textContent.trim()}: Kamera klassifiziert Gesten und sendet F/B/L/R/S an den Sender-Arduino.`;
    }

    $('gesturePanel').classList.toggle('hidden', aktiv);
  }
  $('testMode').addEventListener('change', updateMode1);
  updateMode1();
  $('taSeed').value = Math.floor(Math.random() * 1e6);

  // Standardwerte je Session: C1 = 20 je Geste mit Blockpause nach 50, V0 = 5, sonst 10
  function sessionStandard() {
    const sess = $('taSession').value;
    $('taReps').value = sess === 'C1' ? 20 : (sess === 'V0' ? 5 : 10);
    $('taBlock').value = sess === 'C1' ? 50 : 0;
    if (sess === 'C1') $('taPerson').value = 'P3';
  }
  $('taSession').addEventListener('change', sessionStandard);
  sessionStandard();

  // Hook -> wird von app.js bei jedem klassifizierten Bild aufgerufen
  window.test1Hook = function (key, conf) {
    const cur = S.current;
    if (!cur || cur.done) return;
    const cmd = COMMANDS[key];
    let cls = 'unsicher';
    if (conf >= THRESHOLD && cmd) {
      cls = cmd === 'S' ? 'keine' : cmd;
    }

    cur.frames.push({
      t: performance.now() - cur.t0,
      cls,
      conf,
      cmd: lastSent || ''
    });
  };

  // Zufallsreihenfolge
  function rng(seed) {
    let a = seed >>> 0;
    return function () {
      a |= 0;
      a = a + 0x6D2B79F5 | 0;
      let t = Math.imul(a ^ a >>> 15, 1 | a);
      t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t;
      return ((t ^ t >>> 14) >>> 0) / 4294967296;
    };
  }

  // Ausgeglichene Testblöcke
  function erzeugePlan(reps, seed, bloecke) {
    const r = rng(seed);
    const plan = [];

    for (let b = 0; b < bloecke; b++) {
      const teil = [];
      GESTEN.forEach(gesture => {
        for (let i = 0; i < reps / bloecke; i++) {
          teil.push(gesture);
        }
      });

      for (let i = teil.length - 1; i > 0; i--) {
        const j = Math.floor(r() * (i + 1));
        [teil[i], teil[j]] = [teil[j], teil[i]];
      }

      plan.push(...teil);
    }

    return plan;
  }

  function heute() {
    const date = new Date();
    const month = String(date.getMonth() + 1).padStart(2, '0');
    const day = String(date.getDate()).padStart(2, '0');
    return `${date.getFullYear()}-${month}-${day}`;
  }

  const runde = (x, n = 3) => Number.isFinite(x) ? Number(x.toFixed(n)) : '';

  // Versuch auswerten
  function bewerte(cur) {
    const von = CFG.VORLAUF_MS;
    const bis = CFG.VORLAUF_MS + CFG.FENSTER_MS;
    const frames = cur.frames.filter(frame => frame.t >= von && frame.t < bis);
    const counts = {};

    frames.forEach(frame => {
      counts[frame.cls] = (counts[frame.cls] || 0) + 1;
    });

    let ist = 'unsicher';
    let maximum = 0;
    for (const [klasse, anzahl] of Object.entries(counts)) {
      if (anzahl > maximum) {
        maximum = anzahl;
        ist = klasse;
      }
    }

    const anteil = frames.length ? maximum / frames.length : 0;

    let status;
    if (!frames.length) {
      status = 'nicht_erkannt';
    } else if (ist === cur.soll && anteil >= CFG.SCHWELLE_MEHRHEIT) {
      status = 'korrekt';
    } else if (ist === 'unsicher' || anteil < CFG.SCHWELLE_MEHRHEIT) {
      status = 'nicht_erkannt';
    } else if (cur.soll !== 'keine' && ist === 'keine') {
      status = 'nicht_erkannt';
    } else {
      status = 'falsch';
    }

    const konfs = frames
      .filter(frame => frame.cls === ist)
      .map(frame => frame.conf);
    let wechsel = 0;
    for (let i = 1; i < frames.length; i++) {
      if (frames[i].cls !== frames[i - 1].cls) wechsel++;
    }

    const erste = cur.frames.find(frame => frame.cls === cur.soll && frame.t < bis);
    const letzterBefehl = frames.length
      ? frames[frames.length - 1].cmd
      : (cur.frames.length ? cur.frames[cur.frames.length - 1].cmd : '');
    const meta = S.meta;

    return {
      session_id: meta.session_id,
      trial_id: cur.nr,
      zeitstempel: cur.zeit,
      reihe: meta.reihe,
      bedingung: meta.bedingung,
      person: meta.person,
      hand: meta.hand,
      soll: cur.soll,
      ist_roh: frames.length ? ist : 'unsicher',
      ist_befehl: letzterBefehl || '-',
      anteil_mehrheit: runde(anteil),
      konfidenz_mittel: konfs.length
        ? runde(konfs.reduce((a, b) => a + b, 0) / konfs.length)
        : '',
      bilder_im_fenster: frames.length,
      unsicher_anteil: frames.length ? runde((counts.unsicher || 0) / frames.length) : '',
      wechsel_im_fenster: wechsel,
      t_erste_korrekt_ms: erste ? Math.round(erste.t) : '',
      status,
      bemerkung: cur.bemerkung.join(' '),
      block: cur.block,
      zeiten_ms: `${CFG.VORLAUF_MS}/${CFG.FENSTER_MS}/${CFG.PAUSE_MS}`,
      git_commit: meta.version,
      seed: meta.seed
    };
  }

  // CSV formatieren
  function csvText(rows) {
    const quote = value => {
      const text = String(value ?? '');
      return /[",\n]/.test(text) ? '"' + text.replaceAll('"', '""') + '"' : text;
    };
    const header = SPALTEN.join(',');
    const records = rows.map(row => SPALTEN.map(column => quote(row[column])).join(','));
    return [header, ...records].join('\n');
  }

  // CSV herunterladen
  function download(name, text) {
    const anchor = document.createElement('a');
    anchor.href = URL.createObjectURL(new Blob([text], { type: 'text/csv;charset=utf-8' }));
    anchor.download = name;
    anchor.click();
    setTimeout(() => URL.revokeObjectURL(anchor.href), 1000);
  }

  // Lokal speichern
  function sichern() {
    if (!S.meta) return;
    try {
      localStorage.setItem(BACKUP_PREFIX + S.meta.session_id, JSON.stringify(S.rows));
    } catch (error) {
      log('Zwischenspeichern fehlgeschlagen: ' + error.message);
    }
    ladeBackupListe();
  }

  // Backups anzeigen
  function ladeBackupListe() {
    const select = $('taBackups');
    select.innerHTML = '';

    try {
      Object.keys(localStorage)
        .filter(key => key.startsWith(BACKUP_PREFIX))
        .sort()
        .forEach(key => {
          const rows = JSON.parse(localStorage.getItem(key)) || [];
          const option = document.createElement('option');
          option.value = key;
          option.textContent = `${key.slice(BACKUP_PREFIX.length)} (${rows.length} Versuche)`;
          select.appendChild(option);
      });
    } catch (error) {
      /* localStorage nicht verfügbar */
    }
  }

  ladeBackupListe();

  // Teststatus anzeigen
  function anzeigen(prompt, phase, counter) {
    if (prompt !== undefined) {
      $('taPrompt').textContent = prompt;
    }
    if (phase !== undefined) {
      $('taPhase').textContent = phase;
    }
    if (counter !== undefined) {
      $('taCounter').textContent = counter;
    }
  }

  // Markierungsziel setzen
  function tagZiel() {
    const target = S.current && !S.current.done
      ? S.current.nr
      : (S.lastRow ? S.lastRow.trial_id : null);
    $('taTagTarget').textContent = target ? `Versuch ${target}` : '–';
  }

  async   // Pause abwarten
  async function warteFallsPause() {
    while (S.paused && S.running) {
      anzeigen('PAUSE', 'Weiter mit Leertaste');
      await sleep(100);
    }
  }

  // Steuerelemente sperren
  function knoepfe(laeuft) {
    $('taStart').disabled = laeuft;
    $('taPause').disabled = !laeuft;
    $('taAbort').disabled = !laeuft;

    const inputs = [
      'taSession', 'taPerson', 'taHand', 'taReps', 'taBlock',
      'taVorlauf', 'taFenster', 'taPauseS', 'taVersion', 'taSeed', 'testMode'
    ];
    inputs.forEach(id => {
      $(id).disabled = laeuft;
    });
  }

  // Session starten
  async function starten() {
    if (S.running) return;
    if (!stream) {
      anzeigen('–', 'Zuerst „Kamera starten“ klicken.');
      log('Testkonzept A: Kamera ist nicht gestartet.');
      return;
    }

    if (!running) $('startRecognition').click();

    const sess = $('taSession').value;
    const person = $('taPerson').value;
    const reps = Math.max(1, Math.min(100, Number($('taReps').value) || 20));
    const seed = Number($('taSeed').value) || 1;
    const sekunden = (id, standard) => {
      const eingabe = Number($(id).value);
      return Math.round(1000 * (eingabe > 0 ? eingabe : standard));
    };

    CFG.VORLAUF_MS = sekunden('taVorlauf', 2);
    CFG.FENSTER_MS = sekunden('taFenster', 1);
    CFG.PAUSE_MS = sekunden('taPauseS', 2);

    const total = reps * GESTEN.length;
    let blockNach = Math.max(0, Number($('taBlock').value) || 0);
    let bloecke = 1;

    if (blockNach > 0 && blockNach < total) {
      const n = total / blockNach;
      if (Number.isInteger(n) && Number.isInteger(reps / n)) bloecke = n;
      else {
        log(
          `Blockpause nach ${blockNach} passt nicht zu ${total} Versuchen – ` +
          'Pause ohne ausgeglichene Blöcke.'
        );
      }
    } else {
      blockNach = 0;
    }

    let session_id = `${heute()}_${sess}_${person}`;

    try { // nicht versehentlich eine vorhandene Session überschreiben
      let i = 2;
      while (localStorage.getItem(BACKUP_PREFIX + session_id)) {
        session_id = `${heute()}_${sess}_${person}_${i++}`;
      }
    } catch (error) {
      /* ignorieren */
    }

    S.meta = {
      session_id,
      ...SESSIONS[sess],
      person,
      hand: $('taHand').value,
      version: $('taVersion').value.trim(),
      seed
    };
    S.plan = erzeugePlan(reps, seed, bloecke);
    S.blockNach = blockNach;
    S.rows = [];
    S.lastRow = null;
    S.running = true;
    S.paused = false;
    knoepfe(true);

    const zeitInfo =
      `Zeiten ${CFG.VORLAUF_MS}/${CFG.FENSTER_MS}/${CFG.PAUSE_MS} ms` +
      (blockNach ? `, Blockpause nach ${blockNach}` : '');
    log(
      `Testkonzept A gestartet: ${session_id}, ${S.plan.length} Versuche, ` +
      `Seed ${seed}, ${zeitInfo}.`
    );

    for (let s = Math.ceil(CFG.COUNTDOWN_MS / 1000); s > 0 && S.running; s--) {
      anzeigen(String(s), 'Gleich geht’s los – Hand in Ruheposition', session_id);
      await sleep(1000);
    }

    for (let i = 0; i < S.plan.length && S.running; i++) {
      if (S.blockNach && i > 0 && i % S.blockNach === 0) {
        S.paused = true;
        log(`Testkonzept A: Blockpause nach Versuch ${i}.`);

        while (S.paused && S.running) {
          anzeigen(
            'BLOCKPAUSE',
            `Hand ausschütteln – weiter mit Leertaste · Als Nächstes: ${ANZEIGE[S.plan[i]]}`
          );
          await sleep(100);
        }
      }

      await warteFallsPause();
      if (!S.running) break;
      if (!running) {
        log('Testkonzept A: Erkennung wurde gestoppt (z. B. SOFORT-STOPP) – Session wird beendet.');
        break;
      }

      const cur = {
        nr: i + 1,
        block: S.blockNach ? Math.floor(i / S.blockNach) + 1 : 1,
        soll: S.plan[i],
        t0: performance.now(),
        zeit: new Date().toISOString(),
        frames: [],
        bemerkung: [],
        done: false
      };
      S.current = cur;
      tagZiel();

      const zaehler = `${S.meta.session_id} · Versuch ${cur.nr}/${S.plan.length}`;
      anzeigen(ANZEIGE[cur.soll], 'Geste bilden …', zaehler);
      await sleep(CFG.VORLAUF_MS);
      anzeigen(undefined, 'HALTEN');
      await sleep(CFG.FENSTER_MS);

      cur.done = true;
      const row = bewerte(cur);
      S.rows.push(row);
      S.lastRow = row;
      sichern();
      tagZiel();

      const naechste = S.plan[i + 1];
      anzeigen(
        '–',
        naechste ? `Hand runter · Als Nächstes: ${ANZEIGE[naechste]}` : 'Hand runter'
      );
      await sleep(CFG.PAUSE_MS);
    }

    beenden(S.rows.length === S.plan.length ? 'Session abgeschlossen' : 'Session abgebrochen');
  }

  // Session beenden
  function beenden(grund) {
    S.running = false;
    S.paused = false;
    S.current = null;
    knoepfe(false);

    if (S.rows.length) {
      sichern();
      download(S.meta.session_id + '.csv', csvText(S.rows));
      const k = S.rows.filter(r => r.status === 'korrekt').length;
      anzeigen(
        'FERTIG',
        `${grund}: ${S.rows.length} Versuche gespeichert (${S.meta.session_id}.csv)`,
        `${k} von ${S.rows.length} korrekt`
      );
    } else {
      anzeigen('–', grund);
    }

    log(`Testkonzept A: ${grund}, ${S.rows.length} Versuche.`);
    $('taSeed').value = Math.floor(Math.random() * 1e6); // neue Reihenfolge für die nächste Session
  }

  // Versuch markieren
  function markieren(tag) {
    let ziel;
    if (S.current && !S.current.done) {
      if (!S.current.bemerkung.includes(tag)) {
        S.current.bemerkung.push(tag);
      }
      ziel = S.current.nr;
    } else if (S.lastRow) {
      const tags = S.lastRow.bemerkung ? S.lastRow.bemerkung.split(' ') : [];
      if (!tags.includes(tag)) tags.push(tag);
      S.lastRow.bemerkung = tags.join(' ');
      sichern();
      ziel = S.lastRow.trial_id;
    }

    if (ziel) {
      $('taTagInfo').textContent = `${tag} bei Versuch ${ziel} gespeichert.`;
      log(`Testkonzept A: ${tag} bei Versuch ${ziel}.`);
    }
  }

  // Bedienelemente
  $('taStart').addEventListener('click', starten);
  $('taPause').addEventListener('click', () => {
    S.paused = !S.paused;
    if (!S.paused) anzeigen('–', 'Weiter …');
  });
  $('taAbort').addEventListener('click', () => {
    S.running = false;
  });
  $('taDownload').addEventListener('click', () => {
    if (S.rows.length) download(S.meta.session_id + '.csv', csvText(S.rows));
  });

  document.querySelectorAll('[data-tag]').forEach(button => {
    button.addEventListener('click', () => markieren(button.dataset.tag));
  });

  $('taBackupDownload').addEventListener('click', () => {
    const key = $('taBackups').value;
    if (!key) return;

    const rows = JSON.parse(localStorage.getItem(key)) || [];
    download(key.slice(BACKUP_PREFIX.length) + '.csv', csvText(rows));
  });

  $('taBackupDelete').addEventListener('click', () => {
    const key = $('taBackups').value;
    if (key && confirm('Zwischenspeicher ' + key + ' löschen?')) {
      localStorage.removeItem(key);
      ladeBackupListe();
    }
  });

  // Tastaturkürzel behandeln
  document.addEventListener('keydown', e => {
    if ($('testMode').value !== 'accuracy' || ['INPUT', 'SELECT'].includes(e.target.tagName)) return;
    if (e.code === 'Space' && S.running) {
      e.preventDefault();
      $('taPause').click();
    }

    const index = Number(e.key) - 1;
    if (index >= 0 && index < KUERZEL.length && S.running) {
      markieren(KUERZEL[index]);
    }
  });
})();
