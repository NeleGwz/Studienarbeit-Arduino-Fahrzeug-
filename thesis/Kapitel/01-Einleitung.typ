#import "@preview/fletcher:0.5.8": diagram, node, edge

= Einleitung

== Motivation

Die Interaktion zwischen Mensch und Maschine hat sich in den vergangenen Jahren kontinuierlich weiterentwickelt. Während technische Systeme lange Zeit hauptsächlich über klassische Eingabegeräte wie Tastaturen, Mäuse oder Touchscreens bedient wurden, gewinnen zunehmend natürliche und intuitive Bedienkonzepte an Bedeutung. Insbesondere berührungslose Interaktionsformen ermöglichen eine intuitive Bedienung technischer Systeme, ohne dass physische Eingabegeräte verwendet werden müssen.

Eine vielversprechende Form der berührungslosen Interaktion stellt die Steuerung durch Handgesten dar. Gesten sind ein wesentlicher Bestandteil der menschlichen Kommunikation und werden im Alltag häufig unbewusst eingesetzt, beispielsweise beim Zeigen, Winken oder Signalisieren von Bewegungsrichtungen. Menschen können die Bedeutung solcher Gesten meist intuitiv und unter Berücksichtigung des jeweiligen Kontexts interpretieren. Für technische Systeme stellt dagegen nicht nur die Erkennung der Geste selbst, sondern auch deren Interpretation im Anwendungskontext eine Herausforderung dar. Gleichzeitig ermöglicht die technische Erkennung und Verarbeitung von Handgesten, die natürliche Form der Kommunikation auch für die Interaktion mit Maschinen nutzbar zu machen. Dadurch gelten Handgesten als eine natürliche und intuitive Form der Mensch-Maschine-Interaktion.

Die Anwendungsgebiete gestenbasierter Bedienkonzepte sind vielfältig. Im Fahrzeugbereich können beispielsweise Funktionen des Infotainmentsystems durch Handbewegungen gesteuert werden, wodurch die Ablenkung des Fahrers reduziert werden kann. In der Robotik dienen Gesten zur Steuerung von Robotersystemen oder zur Fernmanipulation von Objekten. Auch im medizinischen Umfeld bieten berührungslose Bedienkonzepte Vorteile, da Informationen aufgerufen oder gesteuert werden können, ohne sterile Arbeitsbereiche zu beeinträchtigen. Darüber hinaus werden Handgesten zunehmend in Anwendungen der virtuellen und erweiterten Realität eingesetzt, um virtuelle Objekte direkt und intuitiv zu steuern.

Die zunehmende Verbreitung solcher Systeme wird maßgeblich durch technologische Fortschritte in der Gestenerkennung ermöglicht. Während frühe Ansätze oftmals auf spezielle Hardware wie Datenhandschuhe oder Tiefenkameras angewiesen waren, können moderne Verfahren Handbewegungen bereits mithilfe herkömmlicher RGB-Kameras erfassen. Gleichzeitig haben sich Methoden des maschinellen Lernens erheblich weiterentwickelt. Vortrainierte Modelle ermöglichen heute, Hände in Echtzeit zu erkennen und ihre Position mit hoher Genauigkeit bestimmen, ohne dass für jede Anwendung ein eigenes Modell entwickelt und trainiert werden muss. Dadurch wird die Umsetzung gestenbasierter Mensch-Maschine-Interaktion auch auf kostengünstiger Standardhardware und eingebetteten Systemen zunehmend praktikabel.

Trotz der Fortschritte in der Gestenerkennung besteht weiterhin eine Diskrepanz zwischen der Bewertung von Gestenerkennungsverfahren unter Laborbedingungen und ihrem Einsatz in realen Anwendungen. Viele Forschungsarbeiten konzentrieren sich auf die Bewertung der Erkennungsgenauigkeit anhand standardisierter Datensätze und Laborbedingungen. Für den praktischen Einsatz sind jedoch weitere Faktoren von Bedeutung. Dazu zählen unter anderem die Robustheit gegenüber wechselnden Lichtverhältnissen, die Zuverlässigkeit der Erkennung, geringe Reaktionszeiten sowie die fehlerfreie Umsetzung erkannter Gesten in konkrete Systemaktionen.

Vor dem Hintergrund von Industrie 4.0 und der zunehmenden Vernetzung technischer Systeme steigt der Bedarf an intuitiven und flexiblen Bedienkonzepten kontinuierlich. Für einen praktischen Einsatz ist daher entscheidend, ob eine gestenbasierte Steuerung nicht nur unter idealen Laborbedingungen, sondern auch unter realen Einsatzbedingungen zuverlässig funktioniert. Insbesondere auf ressourcenbeschränkter Hardware muss untersucht werden, ob eine zuverlässige und reaktionsschnelle Umsetzung möglich ist.

Vor diesem Hintergrund erscheint die Untersuchung einer gestenbasierten Fahrzeugsteuerung als geeigneter Anwendungsfall, um die Praxistauglichkeit moderner Verfahren der Gestenerkennung zu bewerten.


== Problemstellung

Die Realisierung einer gestenbasierten Fahrzeugsteuerung umfasst deutlich mehr als die reine Erkennung von Handgesten. Vielmehr handelt es sich um eine verteilte Steuerungskette, die aus mehreren aufeinander aufbauenden Teilsystemen besteht. Vom Erfassen der Handbewegung durch eine Kamera über die Handerkennung und Gestenklassifikation bis hin zur drahtlosen Übertragung und der anschließenden Ansteuerung von Fahrantrieb und Lenkung müssen sämtliche Komponenten zuverlässig zusammenarbeiten. Die Qualität des Gesamtsystems ergibt sich dabei aus dem Zusammenspiel aller Komponenten innerhalb der vollständigen Wirkkette.

Jedes Glied dieser Kette kann Verzögerungen verursachen oder Fehlerquellen einbringen. So hängt die Qualität der Gestenerkennung unter anderem von den Umgebungsbedingungen ab. Veränderungen der Beleuchtung, unterschiedliche Abstände zwischen Nutzer und Kamera sowie Unterschiede in der Ausführung von Gesten können die Erkennungsleistung beeinflussen. Obwohl moderne Verfahren wie MediaPipe auf umfangreichen Datensätzen trainiert wurden und unter definierten Bedingungen eine hohe Genauigkeit erreichen, ist nicht unmittelbar ersichtlich, wie zuverlässig diese Verfahren im konkreten Anwendungsfall einer gestenbasierten Fahrzeugsteuerung arbeiten.

Neben der Erkennungsgenauigkeit stellt auch die Reaktionsfähigkeit des Gesamtsystems eine zentrale Herausforderung dar. Zwischen dem Ausführen einer Geste und der daraus resultierenden Fahrzeugbewegung durchläuft ein Steuerbefehl mehrere Verarbeitungsschritte. Dazu zählen die Bildaufnahme, die Auswertung durch das Gestenerkennungssystem, die Erzeugung des Steuerbefehls, die drahtlose Übertragung mittels Bluetooth Low Energy sowie die Verarbeitung durch den Mikrocontroller und die anschließende Ansteuerung der Aktoren. Die dabei entstehenden Verzögerungen addieren sich zu einer Gesamtlatenz, deren Größe und Einfluss auf die Bedienbarkeit des Systems im Vorfeld nicht bekannt sind.

Darüber hinaus besitzt die Zuverlässigkeit des Systems besondere Bedeutung, da erkannte Gesten unmittelbar in reale Bewegungen des Fahrzeugs umgesetzt werden. Im Gegensatz zu rein softwarebasierten Anwendungen können fehlerhafte Erkennungen oder Kommunikationsstörungen reale Auswirkungen auf das Verhalten des Fahrzeugs haben. Daher muss untersucht werden, wie sich das System bei Fehlinterpretationen, Übertragungsfehlern oder Verbindungsabbrüchen verhält und ob ein sicherer Betriebszustand gewährleistet werden kann.

Obwohl zahlreiche Forschungsarbeiten die Leistungsfähigkeit einzelner Gestenerkennungsverfahren untersuchen, erfolgt die Betrachtung häufig unter Laborbedingungen und mit Fokus auf die reine Erkennungsgenauigkeit. Die systematische Untersuchung einer vollständigen Steuerungskette von der Gestenerkennung bis zur Reaktion eines realen Fahrzeugs unter variierenden Umgebungsbedingungen wird dagegen deutlich seltener betrachtet.

Daraus ergibt sich die Notwendigkeit, die Leistungsfähigkeit einer solchen Gesamtlösung unter praxisnahen Bedingungen zu untersuchen und sowohl die Erkennungsqualität als auch die Reaktionsfähigkeit und Zuverlässigkeit des Systems zu bewerten.


== Zielsetzung und Anforderungen
Ziel dieser Projektarbeit ist die Entwicklung und Bewertung eines Demonstrators zur kamerabasierten Gestensteuerung eines RC-Modellfahrzeugs. Als Versuchsplattform dient ein Tamiya Mad Bull 2WD Buggy, dessen Fahr- und Lenkbewegungen durch zuvor definierte Handgesten gesteuert werden sollen.

Die Erkennung der Gesten erfolgt mithilfe von der Kamera OV7675 und einem Ardunio Nano 33 BLE aus dem Tiny Machine Lerning Kit von Ardunio. Eine erkannte Gesten wird dabei in die festgelegten Steuerbefehle wie Vorwärts, Links, Rechts und Stopp zugeordnet und über Bluetooth Low Energy (BLE) an einen Arduino Nano 33 BLE im Fahrzeug übertragen. Der Arduino verarbeitet die empfangenen Steuerbefehle und steuert damit den Fahrtregler des Motors sowie das Lenkservo an. Dadurch werden die entsprechenden Fahr- und Lenkbewegungen ausgeführt.

Neben der technischen Umsetzung steht insbesondere die systematische Untersuchung der Zuverlässigkeit und des Echtzeitverhaltens des Gesamtsystems im Mittelpunkt. Hierzu wird die Gestenerkennung unter unterschiedlichen Umgebungsbedingungen untersucht. Insbesondere werden der Einfluss von Lichtverhältnissen, Abstand zur Kamera und unterschiedlichen Nutzern auf die Erkennungsgenauigkeit betrachtet. Ergänzend werden die Ende-zu-Ende-Latenz zwischen Geste und Fahrzeugreaktion sowie die zuverlässige Übertragung und Umsetzung der Steuerbefehle analysiert.

Ein weiterer Schwerpunkt liegt auf der sicheren Reaktion des Demonstrators auf ungültige oder ausbleibende Steuerinformationen. Bei fehlender Hand, einer nicht eindeutig erkannten Geste oder einem Verbindungsverlust soll das Fahrzeug in einen definierten Stoppzustand übergehen. Ergänzend werden eine softwareseitige Geschwindigkeitsbegrenzung sowie eine Möglichkeit zur manuellen Fernabschaltung vorgesehen.

Abschließend wird das entwickelte Gesamtsystem unter realitätsnahen Bedingungen getestet, validiert und bewertet. Dafür wird ein umfangreiches Testkonzept verwendet, um alle Aspekte zu betrachten. Auf Grundlage der Ergebnisse sollen die Leistungsfähigkeit und Grenzen der KI-basierten Gestensteuerung aufgezeigt und mögliche Einsatzgrenzen des gewählten Ansatzes abgeleitet werden.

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

Aus der beschriebenen Problemstellung ergibt sich die übergeordnete Frage, ob eine kamerabasierte Gestenerkennung mit MediaPipe für die Steuerung eines realen technischen Systems geeignet ist. Zur Beantwortung dieser Fragestellung wird die vollständige Steuerungskette von der Erkennung einer Handgeste bis zur resultierenden Fahrzeugbewegung betrachtet. Da unterschiedliche Einflussfaktoren entlang dieser Kette wirken, wird die Untersuchung in zwei Teilbereiche gegliedert.

=== Übergeordnete Forschungsfrage
#quote[
Inwieweit eignet sich eine kamerabasierte Gestenerkennung mittels MediaPipe zur zuverlässigen und reaktionsschnellen Steuerung eines Modellfahrzeugs unter vunterschiedlichen Umgebungsbedingungen?
]

Die Beantwortung dieser Frage erfolgt anhand der Erkennungsleistung des Gestenerkennungssystems, des Zeitverhaltens der Steuerungskette sowie der Zuverlässigkeit der Umsetzung erkannter Gesten in Fahrzeugbewegungen.

=== Teilforschungsfrage A: Gestenerkennung und Bildverarbeitung
#quote[
Welchen Einfluss haben Umgebungsbedingungen wie Lichtverhältnisse, Abstand zur Kamera und unterschiedliche Nutzende auf die Erkennungsgenauigkeit der kamerabasierten Gestenerkennung mittels MediaPipe?
]
Im Mittelpunkt steht die Untersuchung der Robustheit des Gestenerkennungssystems unter praxisnahen Bedingungen. Dazu wird analysiert, wie sich verschiedene Umgebungsbedingungen auf die Erkennungsrate definierter Gesten auswirken und in welchen Situationen Einschränkungen oder Erkennungsausfälle auftreten. Ziel ist die Bestimmung geeigneter Einsatzbedingungen sowie die Bewertung der Nutzerunabhängigkeit des Systems.


=== Teilforschungsfrage B: Fahrzeugsteuerung und Echtzeitverhalten
#quote[
Wie zuverlässig und reaktionsschnell können erkannte Gesten in Fahrbefehle für ein Modellfahrzeug umgesetzt werden?
]

Hierbei wird die gesamte Steuerungskette von der Erkennung eines Steuerbefehls über die Bluetooth-Übertragung bis zur Ansteuerung der Fahrzeugaktoren untersucht. Neben der Gesamtlatenz werden die einzelnen Teilstrecken analysiert, um mögliche Engpässe zu identifizieren. Zusätzlich wird bewertet, wie zuverlässig Steuerbefehle übertragen und ausgeführt werden und wie sich das System bei Kommunikationsstörungen oder Fehlerfällen verhält.

=== Zusammenhang der Teilforschungsfragen
Die beiden Teilforschungsfragen betrachten unterschiedliche Abschnitte derselben Steuerungskette. Während Teilforschungsfrage A den Prozess von der Handgeste bis zur Erzeugung eines Steuerbefehls untersucht, betrachtet Teilforschungsfrage B die Umsetzung dieses Befehls in eine Fahrzeugbewegung.

Erst die gemeinsame Betrachtung beider Teilbereiche ermöglicht eine Bewertung der praktischen Eignung des Gesamtsystems. Eine zuverlässige Fahrzeugsteuerung setzt sowohl eine robuste Gestenerkennung als auch eine schnelle und fehlerfreie Umsetzung der erzeugten Befehle voraus. Erkennungsfehler wirken sich unmittelbar auf die Fahrzeugsteuerung aus, während Maßnahmen zur Verbesserung der Erkennungsrobustheit gleichzeitig Einfluss auf die Reaktionszeit des Systems haben können. Die Ergebnisse beider Teiluntersuchungen werden daher gemeinsam betrachtet, um die übergeordnete Forschungsfrage zu beantworten.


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
