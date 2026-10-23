#import "@preview/fletcher:0.5.8": diagram, node, edge

= Einleitung

== Motivation

Wie Menschen technische Geräte bedienen, hat sich in den letzten Jahren stark verändert.
Neben Tastatur, Maus und Touchscreen gibt es immer mehr Bedienkonzepte, bei denen man das
Gerät gar nicht mehr berühren muss.(Formulierung) Eine Möglichkeit dafür ist die Steuerung über Handgesten.
Gesten werden im Alltag selbstverständlich genutzt, beispielsweise beim Zeigen oder Winken, ohne dass dieser Kommunikationsvorgang bewusst wahrgenommen wird.(Frage: wie gut kann diese kommunikation von maschinen erkannt werden, kontextualisierung von Geste)
Dadurch gelten sie als eine natürliche und intuitive Form der Mensch-Maschine-Interaktion #cite(<zotero-item-127>, supplement: [S. 1, S.6]).
Die möglichen Einsatzbereiche sind entsprechend vielfältig. Im Fahrzeug können zum Beispiel
Funktionen des Infotainmentsystems per Geste bedient werden. Der Fahrer muss dadurch seltener
den Blick von der Straße nehmen, um nach einem Knopf zu suchen #cite(<zotero-item-127>, supplement: [S. 25]).//Pickering CA (2005) Gesture recognition driver controls. 
In der Robotik werden Handbewegungen genutzt, um Roboter zu steuern oder Objekte aus der Ferne zu greifen
//@rautaray2015. 
Im medizinischen Bereich ist vor allem die berührungslose Bedienung interessant.
Im Operationssaal können Ärztinnen und Ärzte so zum Beispiel Röntgenbilder durchblättern, ohne
die sterile Umgebung zu verletzen. //@wachs2008,Grätzel
Weitere Anwendungen finden sich in Virtual und
Augmented(Sprache) Reality, wo virtuelle Objekte direkt mit der Hand bewegt werden 
//@rautaray2015.

Ein wesentlicher Grund für die zunehmende Verbreitung gestenbasierter Bedienkonzepte ist der technologische Fortschritt in der Hand- und Gestenerkennung. Während frühe Systeme häufig auf spezielle Hardware wie Datenhandschuhe oder Tiefenkameras angewiesen waren, ermöglichen moderne Verfahren die Erkennung von Handbewegungen bereits mit herkömmlichen RGB-Kameras. Dadurch sinken sowohl die Kosten als auch die technischen Einstiegshürden für entsprechende Anwendungen.(Wirtschaftlichkeit am ende)
Gleichzeitig haben sich Verfahren des maschinellen Lernens erheblich weiterentwickelt. Vortrainierte Modelle können Hände in Echtzeit erkennen und ihre Position mit hoher Genauigkeit bestimmen, ohne dass für jedes Anwendungsgebiet ein eigenes Modell trainiert werden muss. Dadurch wird die Umsetzung gestenbasierter Mensch-Maschine-Interaktion auch auf Standardhardware wie Laptops oder Webcams möglich.(Microcontroller direkt erwähen. kamera im microcontroller)
 // QUELLE: Zhang et al. (2020), MediaPipe Hands: On-device Real-time Hand Tracking, arXiv:2006.10214
 // QUELLE: Lugaresi et al. (2019), MediaPipe: A Framework for Building Perception Pipelines, arXiv:1906.08172

Trotz erheblicher Fortschritte in der Gestenerkennung besteht weiterhin eine Lücke zwischen der Erkennung einer Geste und der zuverlässigen Steuerung eines realen technischen Systems. Viele Forschungsarbeiten bewerten ihre Verfahren hauptsächlich anhand von Datensätzen und Kennzahlen wie der Erkennungsgenauigkeit. Die praktische Einsetzbarkeit hängt jedoch von zusätzlichen Faktoren ab, die bei einer realen Anwendung auftreten.(wir schließen die Lücke zwischen Erkennung(unter realen bedingungen) und Steuerung, wir testen die gesamte Kette)
  // QUELLE: Sarowar et al. (2025) Hand Gesture Recognition Systems: A Review of Methods, Datasets, and Emerging Trends
  //Haroon et al. (2022) Hand Gesture Recognition with Symmetric Pattern under Diverse Illuminated Conditions Using Artificial Neural Network
//eher in zielsetzung: 
Zur praktischen Untersuchung der Gestensteuerung wird in dieser Arbeit ein Modellfahrzeug als Demonstrator eingesetzt. Ein solches System ermöglicht die Betrachtung der vollständigen Wirkkette von der Bildaufnahme über die Gestenerkennung und Funkübertragung bis hin zur Ansteuerung der Aktoren. Gleichzeitig bietet ein Modellfahrzeug eine sichere und kostengünstige Testumgebung, da Fehler in der Steuerung keine Gefährdung von Personen oder Sachwerten verursachen.(Übertragbar?)

Ein weiterer Vorteil des gewählten Ansatzes(haben noch kein ansatz) liegt in seiner Wirtschaftlichkeit. Die Gestenerkennung basiert auf einer Webcam sowie einem Standard-Laptop und benötigt keine kostenintensive Hardware.(microcontroller) Durch die Verwendung frei verfügbarer Open-Source-Software können zusätzliche Lizenzkosten vermieden werden.

Auch hinsichtlich der Nachhaltigkeit bietet das Projekt Vorteile. Für den Demonstrator wurde ein bereits vorhandenes RC-Fahrzeug weiterverwendet. Komponenten wie Fahrtregler, Servoantrieb und Fahrgestell mussten dadurch nicht neu beschafft werden. Neben der Ressourcenschonung reduziert dies gleichzeitig die Projektkosten erheblich.

- Überleitung
  - Offen ist, wie zuverlässig und schnell eine solche Kette unter wechselnden Bedingungen
    tatsächlich funktioniert -> Problemstellung (vielleicht den Bezug darauf, dass die Arbeit testen soll, wie sinnvoll und zuverlässig diese Gestenerkennung für die Praxis ist -> Wichitgkeit in der Industrie 4.0)

== Problemstellung

- Kontext: Gestensteuerung als verteilte Wirkkette
  - Kette aus mehreren Teilsystemen: Kamera -> Handerkennung (MediaPipe) -> Gestenklassifikation
    -> Befehlserzeugung -> Funkübertragung (BLE) -> Mikrocontroller -> Fahrtregler/Servo -> Fahrzeugbewegung
  - Jedes Glied kann Fehler und Verzögerungen verursachen
  - Gesamtqualität ergibt sich erst aus dem Zusammenspiel, nicht aus Einzelkomponenten
  -> evtl. Abbildung der Wirkkette (eigene Darstellung)
  -> mögliche Schwachstellen in den einzelen Komponenten

  - Teilproblem 1: Erkennung unter realen Umgebungsbedingungen (-> Teilforschungsfrage A)
  - MediaPipe auf großen Datensätzen trainiert, Genauigkeit unter Laborbedingungen angegeben
  // QUELLE: Zhang et al. (2020), MediaPipe Hands, Angaben zur Genauigkeit
  - Reale Nutzung weicht davon ab:
    - Lichtverhältnisse: Dämmerung, Gegenlicht, Kunstlicht, Schatten auf der Hand
    - Abstand zur Kamera: Hand wird bei großem Abstand klein im Bild, weniger Bildpunkte pro Finger
    - Unterschiedliche Nutzer: Handgröße, Hautton, Ausführung der Geste, Schmuck/Ärmel
  // QUELLE: MediaPipe Hands Model Card (Google), enthält Fairness-Auswertung
  //         über verschiedene Hauttöne und Regionen
  // QUELLE: Arbeit zum Einfluss von Beleuchtung auf kamerabasierte Handerkennung
  //         (in Kap. 2 recherchieren)
  - Unklar, wie stark diese Faktoren die Erkennungsgenauigkeit im konkreten Anwendungsfall beeinflussen

  - Teilproblem 2: Umsetzung in Fahrbefehle in Echtzeit (-> Teilforschungsfrage B)
  - Steuerung eines bewegten Systems erfordert geringe Latenz
  - Mensch nimmt Verzögerungen ab ca. 100 ms als spürbar wahr, ab ca. 1 s bricht der Bedienfluss
  // QUELLE: Miller (1968), Response time in man-computer conversational transactions
  // QUELLE: Nielsen (1993), Usability Engineering (Grenzwerte 0,1 s / 1 s / 10 s)
  - Latenz setzt sich aus vielen Anteilen zusammen:
    - Bildaufnahme (bei 30 fps ca. 33 ms pro Bild)
    - Verarbeitung MediaPipe und Gestenlogik auf dem Laptop
    - BLE-Übertragung, abhängig vom Verbindungsintervall
    // QUELLE: Bluetooth Core Specification (Connection Interval 7,5 ms bis 4 s)
    - Signalerzeugung Arduino (Servo-/ESC-Signal mit 20 ms Periode)
    - Mechanische Trägheit von Servo und Antrieb (Servo C 507: 0,17 s / 40°)
    // QUELLE: Datenblatt Graupner C 507
  - Anteile und Gesamtlatenz im Vorfeld nicht bekannt, Engpass unklar
  - Zuverlässigkeit der Funkverbindung: Störungen im 2,4-GHz-Band (WLAN), Verbindungsabbrüche
  // QUELLE: Literatur zur Koexistenz BLE/WLAN im 2,4-GHz-Band

  - Teilproblem 3: Sicherheit bei Fehlern (würde in Teilforschungsfrage B behandelt werden -> Ergänzung)
  - Fehlerkennung oder Funkabbruch führt nicht nur zu falscher Anzeige, sondern zu realer Bewegung
  - Fahrzeug mit 540er-Motor erreicht ungedrosselt hohe Geschwindigkeiten
  - Anforderung: definierter sicherer Zustand (Stopp) bei jeder Art von Fehler
  // QUELLE: Grundprinzip "fail-safe" bzw. sicherer Zustand, z.B. DIN EN ISO 12100 (allgemein)
  //         oder Lehrbuch zur funktionalen Sicherheit

  - Forschungslücke
  - Bisherige Arbeiten bewerten Gestenerkennung häufig isoliert (Genauigkeit auf Datensätzen)
  - Systematische Betrachtung der gesamten Kette von Geste bis Fahrzeugreaktion
    unter variierenden Bedingungen seltener
  // QUELLE: 2–3 verwandte Arbeiten zur Gestensteuerung von Robotern/Fahrzeugen,
  //         die keine Ende-zu-Ende-Latenz oder keine Umgebungsvariation untersuchen
  //         (wichtig! Belegt die Relevanz, in Kap. 2 recherchieren)


  - Nutzen der Arbeit
  - Quantitative Aussagen: Wie gut funktioniert die Erkennung unter welchen Bedingungen?
  - Aufschlüsselung der Latenz -> Identifikation von Engpässen
  - Ableitung von Einsatzgrenzen und Handlungsempfehlungen (z.B. Mindestbeleuchtung, optimaler Abstand)
  - Funktionsfähiger Demonstrator als Grundlage für Weiterentwicklung (Lehre, Robotik)

- Kernproblem in einem Satz (Überleitung zu Zielsetzung)
  - Es ist nicht bekannt, ob und unter welchen Bedingungen eine kamerabasierte Gestenerkennung
    mit MediaPipe zuverlässig und schnell genug ist, um ein reales Fahrzeug sicher zu steuern.


== Zielsetzung und Anforderungen

- Hauptziel
  - Entwicklung und Bewertung eines Demonstrators zur kamerabasierten Gestensteuerung
    eines RC-Modellfahrzeugs (Tamiya Mad Bull)
  - Gestenerkennung mit MediaPipe auf Laptop mit Webcam,
    Übertragung per BLE an Arduino Nano 33 BLE im Fahrzeug
  - Systematische Untersuchung von Zuverlässigkeit und Echtzeitverhalten
    unter verschiedenen Umgebungsbedingungen
  - Testung, Validierung, Bewertung KI basierte Gestenerkennung unter realen Bedingungen 

- Teilziele
  - Z1: Gestenerkennung mit MediaPipe inkl. Zuordnung zu Steuerbefehlen umsetzen (A)
  - Z2: Einfluss von Licht, Abstand und Nutzer auf die Erkennung messen und bewerten (A)
  - Z3: Fahrzeugansteuerung über vorhandenen Fahrtregler und Lenkservo umsetzen (B)
  - Z4: Drahtlose Übertragung mit Sicherheitslogik (Timeout, Stopp) umsetzen (B)
  - Z5: Ende-zu-Ende-Latenz und Zuverlässigkeit der Befehlsumsetzung messen (B)
  - Z6: Gesamtbewertung und Ableitung von Einsatzgrenzen (gemeinsam)

- Begriffsklärung (wichtig für Messbarkeit)
  - Zuverlässigkeit: Anteil korrekt erkannter Gesten und korrekt ausgeführter Fahrbefehle,
    Anteil Fehlsteuerungen, Stabilität der Verbindung
  - Echtzeit: hier weiche Echtzeit, d.h. Reaktion innerhalb einer festgelegten Zeitgrenze,
    gelegentliche Überschreitung führt nicht zum Systemversagen
  // QUELLE: Kopetz (2011), Real-Time Systems: Design Principles for Distributed
  //         Embedded Applications, Springer (Definition harte/weiche Echtzeit)
  - Erkennungsgenauigkeit: Accuracy pro Geste, ergänzend Konfusionsmatrix
  // QUELLE: Grundlagenwerk Klassifikationsmetriken, z.B. Géron (2022),
  //         Hands-On Machine Learning, O'Reilly (Details in Kap. 2)

- Anforderungen (mit IDs, damit sie in Kap. 4 und 5 überprüfbar sind)
  - Funktional
    - F1: Erkennung von mind. 4 Steuerzuständen (z.B. vorwärts, links, rechts, Stopp)
    - F2: Drahtlose Übertragung der Befehle an das Fahrzeug
    - F3: Ansteuerung von Fahrtregler und Lenkservo durch den Arduino
    - F4: Keine Hand / keine gültige Geste -> Stopp
  - Nichtfunktional (Zielwerte als Vorschlag, im Team festlegen und begründen)
    - NF1: Erkennungsgenauigkeit ≥ 90 % unter Normalbedingungen
    - NF2: Ende-zu-Ende-Latenz (Geste -> Fahrzeugreaktion) ≤ 200–300 ms
    - NF3: Bewertungskonzept:
    // QUELLE: Nielsen (1993) bzw. Miller (1968), Wahrnehmungsgrenzen aus 1.2
    - NF3: Bildverarbeitung mit mind. 15–20 fps auf dem Laptop
  - Sicherheit
    - S1: Stopp bei Verbindungsverlust innerhalb ≤ 500 ms (Timeout)
    - S2: Software-Geschwindigkeitsbegrenzung des Fahrzeugs
    - S3: Fernabschaltung durch Bediener jederzeit möglich
  -> evtl. Anforderungen als Tabelle (ID, Beschreibung, Zielwert, Prüfung in Kap. 4)

- Abgrenzung (was die Arbeit bewusst nicht leistet)
  - Begrenzte Anzahl statischer Gesten --> Rahmen 
  - Keine normgerechte Not-Aus-Funktion, sondern softwarebasiertes Stoppkonzept
  - Kein Umbau der Leistungselektronik, Nutzung des vorhandenen Fahrtreglers(wirtschaftlichkeit)


== Forschungsfragen

=== Übergeordnete Forschungsfrage
- Inwieweit eignet sich eine kamerabasierte Gestenerkennung mittels MediaPipe zur zuverlässigen
  Echtzeitsteuerung eines Modellfahrzeugs unter verschiedenen Umgebungsbedingungen?
- Bewertet wird anhand: Erkennungsgenauigkeit (aus A), Latenz und Befehlszuverlässigkeit (aus B),
  Erfüllung der Anforderungen aus 1.3

=== Teilforschungsfrage A: Gestenerkennung und Bildverarbeitung
- Welchen Einfluss haben Umgebungsbedingungen wie Lichtverhältnisse, Abstand zur Kamera
  und unterschiedliche Benutzer auf die Erkennungsgenauigkeit der Gestenerkennung mittels MediaPipe?
- Untersuchte Einflussgrößen (unabhängige Variablen):
  - Licht: z.B. 3 Stufen (dunkel / Raumlicht / hell), gemessen in Lux
  - Abstand: z.B. 0,5 / 1,0 / 1,5 / 2,0 m
  - Benutzer: mehrere Personen (Handgröße, Hautton, Ausführung)
- Messgröße (abhängige Variable): Erkennungsgenauigkeit pro Geste und Bedingung,
  ergänzend Erkennungsausfälle (keine Hand erkannt)
- Erwartetes Ergebnis: Einsatzbereich (Mindestlicht, optimaler Abstand), Nutzerabhängigkeit
// QUELLE: MediaPipe Model Card (Fairness-Auswertung) als Vergleich zu eigenen Nutzerergebnissen

=== Teilforschungsfrage B: Fahrzeugsteuerung und Echtzeitverhalten
- Wie zuverlässig und reaktionsschnell können erkannte Gesten in Fahrbefehle
  für ein Modellfahrzeug umgesetzt werden?
- Messgrößen:
  - Ende-zu-Ende-Latenz, aufgeteilt in Teilstrecken (Erkennung, Übertragung, Aktorik)
  - Anteil korrekt ausgeführter Befehle, Paketverluste
  - Reaktionszeit der Sicherheitslogik bei Verbindungsabbruch
- Erwartetes Ergebnis: Latenzbudget, Identifikation des Engpasses, Nachweis des Stoppverhaltens

=== Zusammenhang der Teilforschungsfragen
- A betrachtet den Anfang der Wirkkette (Geste -> erkannter Befehl),
  B das Ende (erkannter Befehl -> Fahrzeugbewegung)
- Schnittstelle: der erkannte Steuerbefehl inkl. Zeitstempel
  -> klare Trennung der Verantwortung, gemeinsame Messbasis für die Gesamtlatenz
- Erst die Kombination beantwortet die übergeordnete Frage:
  System nur dann geeignet, wenn Erkennung zuverlässig (A) UND Umsetzung schnell und sicher (B)
- Gegenseitige Abhängigkeit: Erkennungsfehler aus A wirken direkt als Fehlsteuerung in B,
  Glättung/Filterung in A erhöht die Latenz in B -> Zielkonflikt, wird in Kap. 5 diskutiert
-> Abbildung: Wirkkette mit Markierung der Bereiche A und B und der Schnittstelle (eigene Darstellung)

Geste → Webcam → MediaPipe → Gestenklassifikation → [Befehl + Zeitstempel] → BLE → Arduino → ESC/Servo → Bewegung
|——————————————— Teilfrage A ———————————————|        Schnittstelle          |——————— Teilfrage B ———————|

//#figure(
  {
    set text(size: 9pt)
    diagram(
      spacing: (8mm, 10mm),
      node-stroke: strich,
      node-corner-radius: 3pt,
      node-inset: 6pt,
      edge-stroke: 0.7pt,

      // Hintergrundflächen der Teilbereiche
      node(enclose: ((-1, 0), (3, 0)), fill: farbe-a, stroke: none, inset: 6pt, layer: -1),
      node(enclose: ((-1, 2), (3, 2)), fill: farbe-b, stroke: none, inset: 6pt, layer: -1),

      // Bereichsbeschriftungen
      node((-1, 0), align(left)[*Teilfrage A*\ Gesten-\ erkennung], stroke: none),
      node((-1, 2), align(left)[*Teilfrage B*\ Fahrzeug-\ steuerung], stroke: none),

      // Teilfrage A: Geste -> Befehl
      node((0, 0), [Geste\ (Nutzer)], fill: white),
      node((1, 0), [Webcam], fill: white),
      node((2, 0), [MediaPipe\ Hands], fill: white),
      node((3, 0), [Gesten-\ klassifikation], fill: white),

      // Schnittstelle
      node((3, 1), [Steuerbefehl\ + Zeitstempel], fill: white,
        stroke: (thickness: strich, dash: "dashed")),
      node((2, 1), text(style: "italic")[Schnittstelle A/B], stroke: none),

      // Teilfrage B: Befehl -> Bewegung
      node((3, 2), [BLE-\ Übertragung], fill: white),
      node((2, 2), [Arduino Nano\ 33 BLE], fill: white),
      node((1, 2), [Fahrtregler\ / Lenkservo], fill: white),
      node((0, 2), [Fahrzeug-\ bewegung], fill: white),

      // Wirkkette
      edge((0, 0), (1, 0), "-|>"),
      edge((1, 0), (2, 0), "-|>"),
      edge((2, 0), (3, 0), "-|>"),
      edge((3, 0), (3, 1), "-|>"),
      edge((3, 1), (3, 2), "-|>"),
      edge((3, 2), (2, 2), "-|>"),
      edge((2, 2), (1, 2), "-|>"),
      edge((1, 2), (0, 2), "-|>"),

      // Rückkopplung über den Menschen
      edge((0, 2), (0, 0), "--|>", [visuelle\ Rückmeldung], label-side: right),
    )
  },
  caption: [Wirkkette der Gestensteuerung mit Zuordnung der Teilforschungsfragen (eigene Darstellung)],
) <wirkkette>

== Aufgabenaufteilung
1.5 Aufbau der Arbeit und Aufgabenaufteilung
typst
Copy code
== Aufbau der Arbeit und Aufgabenaufteilung

- Aufbau der Arbeit (je Kapitel 1–2 Sätze)
  - Kap. 2 Stand der Technik: Grundlagen Gestenerkennung und MediaPipe,
    RC-Fahrzeugtechnik, BLE, Echtzeit; verwandte Arbeiten und Forschungslücke
  - Kap. 3 Methode und Umsetzung: Systemarchitektur, Umsetzung der Gestenerkennung,
    Fahrzeugansteuerung und Übertragung, Sicherheitskonzept, Versuchsplanung
  - Kap. 4 Ergebnisse: Messergebnisse zu Teilfrage A und B, Prüfung der Anforderungen aus 1.3
  - Kap. 5 Fazit: Beantwortung der Forschungsfragen, kritische Reflexion,
    Wirtschaftlichkeit und Nachhaltigkeit, Ausblick
  -> Verweis auf Wirkkette (wirkkette): Kapitel folgen der Kette von der Geste zur Bewegung

- Grundprinzip der Aufteilung
  - Arbeit im Zweierteam, Aufteilung entlang der Wirkkette
  - [Name A]: Teilforschungsfrage A, Gestenerkennung und Bildverarbeitung
  - [Name B]: Teilforschungsfrage B, Fahrzeugsteuerung und Echtzeitverhalten
  - Trennlinie: der Steuerbefehl mit Zeitstempel als definierte Schnittstelle (siehe 1.4)
  - Vorteil: eigenständige, einzeln bewertbare Beiträge bei gemeinsamem Gesamtsystem

  - Gemeinsame Aufgaben
  - Festlegung der Schnittstelle (Befehlsformat, Zeitstempel, Gestenset)
  - Systemintegration und Ende-zu-Ende-Tests
  - Messung der Gesamtlatenz (benötigt Daten aus beiden Teilen)
  - Einleitung, Fazit, Beantwortung der übergeordneten Forschungsfrage
  - Projektorganisation: Versionsverwaltung (Git), Literaturverwaltung (Zotero), Typst-Vorlage

- Kennzeichnung im Dokument
  - Verantwortliche Person pro Kapitel in Tabelle (siehe unten),
    ggf. zusätzlich Kennzeichnung in der Kapitelüberschrift oder Fußnote
  // QUELLE: Leitfaden / Prüfungsordnung der Hochschule zu Gruppenarbeiten
  //         (Vorgabe zur Kennzeichnung prüfen, keine Literaturquelle nötig)

  #figure(
  {
    set text(size: 9pt)
    table(
      columns: (auto, 1fr, auto),
      align: (left, left, left),
      inset: 5pt,
      stroke: 0.5pt,
      table.header([*Kapitel*], [*Inhalt*], [*Verantwortung*]),

      [1],   [Einleitung], [gemeinsam],

      table.cell(colspan: 3, fill: luma(240))[*2 Stand der Technik*],
      [2.x], [Kamerabasierte Gestenerkennung, MediaPipe Hands, Klassifikationsmetriken], [Name A],
      [2.x], [RC-Fahrzeugtechnik, Mikrocontroller, BLE, Echtzeitsysteme], [Name B],
      [2.x], [Verwandte Arbeiten und Forschungslücke], [gemeinsam],

      table.cell(colspan: 3, fill: luma(240))[*3 Methode und Umsetzung*],
      [3.x], [Systemarchitektur und Schnittstelle], [gemeinsam],
      [3.x], [Umsetzung Gestenerkennung und Befehlserzeugung], [Name A],
      [3.x], [Umsetzung Fahrzeugansteuerung, Übertragung und Sicherheitslogik], [Name B],
      [3.x], [Versuchsplanung Umgebungsbedingungen], [Name A],
      [3.x], [Versuchsplanung Latenz und Zuverlässigkeit], [Name B],

      table.cell(colspan: 3, fill: luma(240))[*4 Ergebnisse*],
      [4.x], [Ergebnisse Teilforschungsfrage A], [Name A],
      [4.x], [Ergebnisse Teilforschungsfrage B], [Name B],
      [4.x], [Gesamtsystem und Anforderungsprüfung], [gemeinsam],

      [5],   [Fazit, Diskussion und Ausblick], [gemeinsam],
    )
  },
  caption: [Aufgabenaufteilung nach Kapiteln],
) <tab-aufgabenteilung>
