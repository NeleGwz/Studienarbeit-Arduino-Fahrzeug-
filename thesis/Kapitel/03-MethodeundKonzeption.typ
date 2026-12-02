= Anforderungen, Konzeption und Methodik
In diesem Kapitel werden ausgehend von der Motivation und Zielsetzung die einzelnen Konzepte der Systemkomponenten und Anforderungen an den Demonstartor abgeleitet, sowie die methodische Vorgehensweise zur Umsetzung und Bewertung des Gesamtsystems beschrieben.

== Anforderungen an den Demonstrator und das Gesamtsystem
Der Demonstrator und das Gesamtsystem müssen festgelegte Anforderungen erfüllen, damit das Projektziel sicher erreicht und anhand nachvollziehbarer Kriterien bewertet werden kann. Zusätzlich setzten die definierten Anforderungen den Maßstab für die Bewertung der technischen Entwicklung und möglichen Umsetzung zu Kommerziellen Nutzen. 

Für einen sicheren Betrieb ist eine wichitge Anforderungen an das Gesamtsystem die Möglichkeit über eine manuelle Not-Aus-Möglichkeit zu verfügen, mit der die Bewegung des Fahrzeugs unterbrochen werden kann. Die Fahrzeuggeschwindigkeit muss zusätzlich softwareseitig begrenzbar sein, da der Madbull 2WD serienmäßig eine Geschwindigkeit bis zu 30 km/h erreicht. Dies dient zum Schutz des Prototypen, zum Test des Sicherheitsystems und zum Test des Sicherheitsystem. Außerdem muss das Fahrzeug bei einer unterbrochenen BLE-Verbindung oder bei ausbleibenden beziehungsweise nicht eindeutig erkannten Steuerbefehlen in einen definierten Stoppzustand wechseln. Die Zuverlässigkeit der Verbindung und die Reaktion des Systems im allgemeinen sowie auf solche Fehlerfälle werden im Rahmen der zweiten Forschungsfrage untersucht.

Die KI-gestütze Gestenerkennung muss anhand ihrer Erkennungsqualität bewertet werden. Dazu wird geprüft, wie zuverlässig die Gesten unter unterschiedlichen Bedingungen erkannt werden, beispielsweise bei variierenden Lichtverhältnissen, Kameraabständen und Nutzern. Dabei soll eine hohe durschnittliche Erkennungsqualität in der Praxis von 85% bis 95% erreichen. Diese Untersuchung untersucht die erste Forschungsfrage.

Die Anforderungen an Erkennung und Sicherheit werden in realitätsnahen Testszenarien überprüft. Die Szenarien sollen unterschiedliche Einsatzbedingungen abbilden und sowohl die korrekte Umsetzung der Steuerbefehle als auch die sichere Reaktion des Fahrzeugs erfassen. Die konkreten Prüfbedingungen und gegebenenfalls erforderlichen Grenzwerte werden im Testkonzept festgelegt.

Die zentralen Anforderungen sind in @fig-anforderungen-uebersicht zusammengefasst.

#figure(
  image("../Bilder/Anforderungen-Übersicht.svg", width: 100%),
  caption: [Übersicht der Anforderungen an Gestenerkennung, Kommunikation und Sicherheit],
) <fig-anforderungen-uebersicht>

== Systemkonzept
Ein Systemkonzept bildet das technische und funktionale Fundament für einen Prototypen und stellt sicher, dass der Prototyp angepasst auf die gebildeten Anforderungen entwickelt wird. Der Fokus liegt daher auf einem angemessenen Funktionsumfang und einem effizienten Einsatz der verfügbaren Ressourcen. Zusätzlich werden dadurch die Basis der Testkriterien gebildet und die Basis für die Weiterentwicklung geschaffen. 

=== Systemarchitektur (Nele)
Die Systemarchitektur ist das technische und strukturelle Grundgerüst des Prototypen. Damit schafft es einen Gesamtüberblick über alle Systemkompoenten und verdeutlicht deren Zusammenhänge. Zusätzlich stellt es die Überprüfung der Systemarchitektur an die Anforderungen heraus. 

Als Basis des Prototyps dient der Tamiya Mad Bull 2WD Buggy. Er ist mit einem Tamiya-Fahrtregler TEU-101BK, einem Servo C507 und einem Hoovo-NiMH-Akkupack mit 7,2 V ausgestattet. Die Steuerungs- und Kommunikationsfunktionen werden mit zwei Arduino Nano 33 BLE Sense umgesetzt. Für erste Versuche wird die Kamera OV7675 aus dem Tiny Machine Learning Kit verwendet. Sollte sich diese für den vorgesehenen Einsatz als ungeeignet erweisen, wird eine alternative Kamera ausgewählt und die Entscheidung dafür begründet.

Die Kamera erfasst Bilder der Umgebung. Diese werden auf dem ersten Arduino Nano 33 BLE Sense mithilfe des mit Edge Impulse entwickelten Machine-Learning-Modells ausgewertet. Auf Grundlage des Auswertungsergebnisses wird ein Fahrbefehl bestimmt und an den zweiten Arduino im Fahrzeug weitergeleitet. 
 
-> Gesamtsystem mit zwei Ardunio Nano 33 BLE Sense
-> Kameraeinheit
-> Fahrzeugsteuerung
-> Bluetooth-Verbindung
-> Datenfluss durch das System

== Fahrzeugsteuerung
Die Fahrzeugsteuerung setzt die übermittelten Fahrbefehle in Steuersignale für Servo und Fahrtregler um. Der Servo bestimmt den Lenkeinschlag der Vorderräder, während der Fahrtregler den Elektromotor und damit die Geschwindigkeit beziehungsweise Fahrtrichtung steuert. Die vom Machine-Learning-Modell erkannten Steuerbefehle werden zuvor festgelegten Fahrmanövern zugeordnet. Für jedes Manöver werden passende Einstellungen für Lenkung und Antrieb definiert.

#table(
  columns: 4,
  align: center,
  stroke: 0.5pt,
  inset: 6pt,

  [*Steuerbefehl*], [*Fahrmanöver*], [*Servo*], [*Fahrtregler*],

  [Forward (F)], [Vorwärtsfahrt], [80], [1630],
  [Backward (B)], [Rückwärtsfahrt], [80], [1450],
  [Left (L)], [Linkskurve], [60], [1630 | 1450],
  [Right (R)], [Rechtskurve], [120], [1630 | 1450],
  [Background (B)], [Stopp], [80], [1500],
)

== Kommunikation
Die Kommunikation zwischen den beiden Arduino Nano 33 BLE Sense erfolgt drahtlos über Bluetooth Low Energy (BLE). Der Arduino, der die Kamerabilder auswertet, sendet den daraus abgeleiteten Fahrbefehl an den zweiten Arduino. Dieser empfängt den Befehl und setzt ihn über die Fahrzeugsteuerung um. Übertragen wird somit der Fahrbefehl und nicht das vollständige Kamerabild.

== Konzept der Gestenerkennung (Audrey)

Die Gestenerkennung erfasst Handgesten über eine Kamera und wandelt sie in Steuerbefehle für das Modellfahrzeug um. Jede definierte Geste wird einem bestimmten Befehl zugeordnet. Die Erkennung soll zuverlässig und schnell funktionieren, auch bei unterschiedlichen Lichtverhältnissen, Kameraabständen und Benutzern.

Für die Gestenerkennung wird ein Laptop mit einer Webcam eingesetzt. Die Kamerabilder werden mit Python und MediaPipe verarbeitet. MediaPipe stellt unter anderem vortrainierte Modelle zur Erkennung von Händen bereit (quelle). Für die Zuordnung der Handgesten werden zusätzlich Trainingsbilder verwendet. Wie die Gestenklassifikation technisch umgesetzt wird, ist im Umsetzungskapitel beschrieben.

// PRÜFEN: Genauer Zusammenhang zwischen MediaPipe, den Trainingsbildern und dem Klassifikationsmodell.
// PRÜFEN: Begründung für Laptop statt Arduino/TinyML einmalig in der Systemarchitektur (Nele) ergänzen.

Für die Fahrzeugsteuerung sind fünf Fahrfunktionen vorgesehen: Vorwärtsfahrt (V), Linkskurve (L), Rechtskurve (R), Rückwärtsfahrt (...) und Stopp (S). Die zugehörigen Gesten sollen sich möglichst eindeutig unterscheiden und von verschiedenen Personen einfach ausgeführt werden können. Die Zuordnung ist in @tab:gesten dargestellt.

// PRÜFEN: Befehle mit Fahrzeugsteuerung und Testkonzept FF2 abstimmen

#figure(
  table(
    columns: (auto, auto, 1fr),
    align: left,
    table.header([*Befehl*], [*Fahrfunktion*], [*Handgeste*]),
    [V], [Vorwärtsfahrt], [pruefen],
    [L], [Linkskurve], [pruefen],
    [R], [Rechtskurve], [pruefen],
    [..], [Rückwärtsfahrt], [pruefen],
    [S], [Stopp], [pruefen],
  ),
  caption: [Zuordnung der Handgesten zu den Fahrbefehlen],
) <tab:gesten><tab:gesten>

Die Kamerabilder werden fortlaufend ausgewertet, um die aktuell ausgeführte Geste zu erkennen. Das Ergebnis der Klassifikation bildet die Grundlage für die Auswahl des entsprechenden Steuerbefehls. Wird keine oder keine eindeutige Geste erkannt, wird ein Stoppbefehl ausgegeben(siehe /*@sec:sicherheitskonzept)*/.

Die Aufgabe der Gestenerkennung endet mit der Ausgabe des Steuerbefehls. Dieser erhält einen Zeitstempel und wird an die Fahrzeugsteuerung übergeben. Der Zeitstempel dient als Bezugspunkt für die spätere Untersuchung des zeitlichen Verhaltens. Die anschließende Übertragung und Umsetzung des Befehls wird im entsprechenden Unterkapitel beschrieben.

== Sicherheitskonzept (Nele)
Zur Gewährleistung der Betriebssicherheit werden mehrere Schutzmaßnahmen umgesetzt. Ein Not-Aus-Taster ermöglicht es, das Fahrzeug jederzeit unmittelbar anzuhalten. Zusätzlich wird bei einem Kommunikationsverlust zwischen den beiden Systeminstanzen, dem Arduino des Fahrzeugs und dem Arduino der Kamera, ein Stoppverfahren eingeleitet. Dabei werden Bremsbefehle aktiviert und die Motoren in eine neutrale Stellung gebracht, sodass unbeabsichtigte Fahrbewegungen vermieden werden. Durch diese Maßnahmen soll sichergestellt werden, dass das Fahrzeug auch bei einem Systemfehler oder Kommunikationsausfall in einen sicheren Betriebszustand übergeht. Dadurch sollen unbeabsichtigte Fahrbewegungen vermieden und sichere Betriebszustände auch bei Fehlern oder Kommunikationsausfällen gewährleistet werden.
-> Not-Aus-Taster
-> Stopp bei Kommunikationsverlust (2.Instanzen -> Ardunio Auto + Ardunio Kamera)
-> Bremsen und Neutrale Motorstellung
-> Sichere Betriebszustände

== Testkonzept

 Die Untersuchungen sind nach den beiden Forschungsfragen gegliedert. Forschungsfrage 1 betrachtet die Erkennungsqualität der Gestenerkennung. Forschungsfrage 2 untersucht die Zuverlässigkeit und Reaktionszeit der Fahrzeugsteuerung. Für beide Teile werden die Versuchsbedingungen und Bewertungskriterien vorab festgelegt

== Testkonzept zur Forschungsfrage 1 (Audrey)

Die erste Forschungsfrage untersucht, welchen Einfluss unterschiedliche Umgebungsbedingungen auf die Erkennungsqualität der Gestenerkennung haben. Dazu werden die definierten Handgesten unter verschiedenen Lichtverhältnissen, Kameraabständen und mit unterschiedlichen Testpersonen untersucht. Ziel ist es, die Zuverlässigkeit der Erkennung zu bewerten und mögliche Einschränkungen festzustellen.

Als wichtigste Messgröße dient die Erkennungsgenauigkeit. Sie gibt an, wie viele der ausgeführten Gesten vom System korrekt erkannt werden. Falsch erkannte Gesten werden als Fehlklassifikationen erfasst. Wird keine gültige Geste erkannt, wird dies gesondert dokumentiert. Zusätzlich wird die Verarbeitungszeit der Bilder untersucht, um die Geschwindigkeit der Gestenerkennung zu bewerten.

Für die Untersuchung wird zunächst eine Referenzbedingung festgelegt. Vorgesehen sind eine gleichmäßige Raumbeleuchtung, ein Kameraabstand von 60 cm und eine Testperson. Anschließend werden die Einflussfaktoren einzeln verändert. Die übrigen Bedingungen bleiben möglichst gleich, damit die Ergebnisse miteinander verglichen werden können. Die geplanten Versuchsreihen sind in @tab:versuchsplan dargestellt.

// PRÜFEN: Versuchsbedingungen abstimmen.

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: left,
    table.header(
      [*Versuchsreihe*],
      [*Einflussfaktor*],
      [*Testbedingungen*],
    ),
    [Referenz], [Keine Veränderung],
    [Normales Licht, 60 cm, Person A],

    [A], [Lichtverhältnisse],
    [Normal, schwach, Gegenlicht],

    [B], [Kameraabstand],
    [30 cm, 60 cm, 90 cm],

    [C], [Testperson],
    [Person A, Person B, Person C],
  ),
  caption: [Geplante Versuchsreihen zur Untersuchung der Gestenerkennung],
) <tab:versuchsplan>

In jeder Versuchsreihe werden alle fünf Handgesten untersucht. Jede Geste soll unter den jeweiligen Bedingungen 20-mal ausgeführt und für etwa zwei Sekunden gehalten werden. Das Erkennungsergebnis wird zu einem festgelegten Zeitpunkt bewertet. Anschließend wird dokumentiert, ob die Geste korrekt, falsch oder nicht erkannt wurde.

// PRÜFEN:
// - Anzahl der Wiederholungen bestätigen.
// - Dauer der Gestenausführung bestätigen.
// - Zeitpunkt der Bewertung festlegen.

Die Trainingsbilder der Gestenklassifikation stammen von den beiden Projektmitgliedern. Um die Erkennung bei unbekannten Benutzern zu untersuchen, wird zusätzlich eine Person einbezogen, deren Handgesten nicht im Training enthalten waren. Dadurch kann geprüft werden, ob die Erkennung auch bei bisher unbekannten Personen funktioniert.

Die Erkennungsgenauigkeit wird für jede Geste und jede Versuchsbedingung berechnet. Dazu wird die Anzahl korrekt erkannter Gesten durch die Gesamtzahl der durchgeführten Versuche geteilt. Mithilfe einer Konfusionsmatrix werden zusätzlich die Fehlklassifikationen dargestellt. So lässt sich erkennen, welche Gesten häufig miteinander verwechselt werden.

Abschließend werden die Ergebnisse der einzelnen Versuchsreihen mit der Referenzmessung und den festgelegten Anforderungen verglichen. Dadurch kann bewertet werden, wie sich die untersuchten Umgebungsbedingungen auf die Gestenerkennung auswirken.


== Testkonzept zur Forschungsfrage 2 (Nele)
-> nochmal überarbeiten
Die zweite Forschungsfrage untersucht, wie zuverlässig und reaktionsschnell erkannte Gesten in Fahrbefehle für das Modellfahrzeug umgesetzt werden können. Dabei wird nicht nur die Bluetooth-Kommunikation betrachtet, sondern die vollständige Steuerkette vom Erkennungsergebnis bis zur Umsetzung am Fahrzeug. Je nach Messaufbau setzt sich die Ende-zu-Ende-Latenz aus der Verarbeitungszeit der Gestenerkennung, der Übergabe an den Sender-Arduino, der Funkübertragung, der Verarbeitung auf dem Empfänger und der Aktualisierung von Motor beziehungsweise Servo zusammen.

Die zentrale Untersuchungsgröße ist die Ende-zu-Ende-Latenz zwischen der Ausgabe eines Fahrbefehls und der bestätigten Umsetzung am Fahrzeug. Zusätzlich werden die Antwortzeit der Kommunikation, die Arduino-Verarbeitungszeit und die Zeit bis zur sichtbaren beziehungsweise messbaren Fahrzeugreaktion erfasst. Die tatsächliche Messbarkeit dieser Zeitabschnitte hängt vom verwendeten Aufbau ab. Daher werden die Messgrößen getrennt ausgewiesen, damit die Ende-zu-Ende-Latenz nicht mit der reinen Bluetooth-Rundlaufzeit verwechselt wird.

Die Fahrzeugbefehle werden in einer festgelegten Folge wiederholt übertragen: Vorwärts, Stopp, Links, Stopp, Rechts, Stopp, Rückwärts und Stopp. Jeder Befehl erhält eine eindeutige Sequence-ID. Das Webprogramm sendet die Befehlsnachricht im Format `CMD;<id>;<befehl>;<Sendezeit>` über die serielle Verbindung an den Sender-Arduino. Dieser leitet den Befehl über BLE an den Fahrzeug-Arduino weiter. Nach der Verarbeitung sendet der Fahrzeug-Arduino eine Antwort im Format `ACK;<id>;<befehl>;EXECUTED;<Verarbeitungszeit_us>` zurück. Über die Sequence-ID werden gesendeter Befehl und Antwort eindeutig zugeordnet.

Die Antwortzeit zwischen dem Absenden eines Befehls und dem Empfang des ACK stellt die Rundlaufzeit der Kommunikation dar. Sie wird als mittlere Antwortzeit und als 95-Perzentil der Antwortzeiten ausgewertet. Das 95-Perzentil beschreibt dabei die Laufzeit, die in mindestens 95 Prozent der Messungen nicht überschritten wird. Die Arduino-Verarbeitungszeit wird gesondert ausgewertet. Damit lässt sich feststellen, ob eine erhöhte Gesamtantwortzeit eher durch die Funkübertragung, die serielle Schnittstelle oder die Verarbeitung auf dem Mikrocontroller verursacht wird.

Für die Vergleichbarkeit werden ein festgelegter Abstand und definierte Szenarien festgelegt. Soweit baulich möglich, werden mindestens die Abstände unmittelbar am Fahrzeug, im mittleren Reichweitenbereich und nahe der praktischen Grenze berücksichtigt. Zusätzlich werden eine störungsarme Referenzumgebung, eine Umgebung mit anderen Funkquellen und gegebenenfalls Hindernissen sowie ein realer Fahrversuch auf dem vorgesehenen kleinen Parkour untersucht. Der Abstand, das Szenario, die Befehlsfolge und die Anzahl der Wiederholungen werden für jede Messreihe dokumentiert. Alle Einstellungen bleiben innerhalb einer Versuchsreihe möglichst unverändert, sodass sich die Wirkung eines einzelnen Einflussfaktors auswerten lässt.

Als Fehlmessung gilt eine Nachricht, die nicht innerhalb des eingestellten ACK-Timeouts beantwortet wird, eine Antwort mit falscher Sequence-ID oder einem unerwarteten Befehl sowie eine vom Fahrzeug nicht ausgeführte oder falsch ausgeführte Fahrfunktion. Mehrere Timeout-Meldungen bei aufeinanderfolgenden Befehlen werden ebenso als Kommunikationsausfall dokumentiert wie Verbindungsabbrüche. Die Erkennungsqualität der Gesten wird nicht in diesem Testkonzept neu bewertet, da sie Gegenstand des Testkonzepts zur Forschungsfrage 1 ist. Für die Gesamtbewertung werden jedoch erkannte Gesten beziehungsweise vorgegebene Fahrbefehle aus derselben Steuerkette verwendet.

In jeder Messreihe wird die Befehlsfolge wiederholt ausgeführt, bis die eingestellte Anzahl der Befehle erreicht ist. Das Intervall zwischen zwei Befehlen und das ACK-Timeout werden vor Beginn festgelegt. Bei einem Timeout wird der Vorgang protokolliert und mit der nächsten Messung fortgesetzt. Das Stoppen des Testlaufs sendet zusätzlich den Stoppbefehl, um das Fahrzeug in einen definierten ruhenden Zustand zu versetzen. Diese Softwarefunktion ersetzt keinen Hardware-Not-Aus.

Ergänzend werden Stoppreaktion und Sicherheitsverhalten untersucht. Dazu wird während einer Vorwärtsfahrt ein Stoppbefehl beziehungsweise ein Not-Aus ausgelöst. Gemessen wird die Verzögerung vom empfangenen Stopp- beziehungsweise Not-Aus-Signal bis zum Stillstand des Fahrzeugs. Bei einem Kommunikationsverlust wird geprüft, ob das definierte Stoppverfahren ausgelöst wird. Für einen praktischen Fahrversuch wird ein kleiner Parkour mit Vorwärtsfahrt, Kurven, Richtungswechseln und angeordneten Stoppbedingungen verwendet. Damit werden nicht nur einzelne Funksignale, sondern die Wiederholbarkeit der Fahrzeugreaktion im realen Einsatz bewertet.

Die Browser-Auswertung erfasst laufend gesendete Befehle, erfolgreiche Antworten, mittlere und maximale Antwortzeiten, das Antwortzeit-95-Perzentil, Timeouts und Fehlbefehle. Eine Messreihe gilt nach der festgelegten Browser-Auswertung als bestanden, wenn mindestens 95 Prozent der Befehle erfolgreich ausgeführt werden, das 95-Perzentil der Antwortzeit höchstens 100 Millisekunden beträgt und kein Fehlbefehl erkannt wird. Diese Grenzwerte beziehen sich auf die gemessene Rundlaufzeit des Kommunikationsprotokolls. Für die Aussage zur Ende-zu-Ende-Reaktionszeit werden zusätzlich die Verarbeitungszeit der Gestenerkennung und gegebenenfalls die mechanische Reaktionszeit des Fahrzeugs berücksichtigt.

Die Einzelmessungen werden als CSV-Datei exportiert. Sie enthalten unter anderem Sequence-ID, Befehl, Entfernung, Szenario, Sendezeit, Antwortzeit, Arduino-Verarbeitungszeit und Ergebnisstatus. Das Auswertungsprogramm erstellt zusätzliche Auswertungen nach Befehl, Entfernung und Szenario sowie eine Liste fehlgeschlagener Befehle. Dabei werden auch doppelte Sequence-IDs und ungültige Befehle erkannt. Durch diese Struktur lässt sich unterscheiden, ob ein Fehler bei einer bestimmten Fahrfunktion, in einem bestimmten Reichweitenbereich oder unter einer bestimmten Störbedingung gehäuft auftritt.

Die zweite Forschungsfrage wird abschließend anhand der Erfolgsquote, der Antwort- und Ende-zu-Ende-Latenz, der Reichweitenstabilität, der Störanfälligkeit und der Stoppreaktion bewertet. Reicht die gemessene Reaktionsgeschwindigkeit für eine kontrollierbare Fahrzeugsteuerung aus und bleiben Befehle bei zunehmendem Abstand beziehungsweise unter Störeinfluss zuverlässig eindeutig, kann die Umsetzung als zuverlässig und reaktionsschnell bewertet werden. Andernfalls werden die Grenzwerte des stabilen Betriebs und erforderliche Verbesserungen der Erkennung, Kommunikation oder Fahrzeugsoftware dokumentiert.

= Methodisches Vorgehen (Audrey) 

Das Gestensteuerungssystem wird schrittweise entwickelt und geprüft. Planung, Umsetzung und Prüfung der einzelnen Komponenten sollen dabei nachvollziehbar bleiben. Abschließend werden die Zuverlässigkeit und Reaktionsgeschwindigkeit des Systems anhand festgelegter Anforderungen und gezielter Versuche bewertet.

Als Orientierung dient das V-Modell nach VDI/VDE 2206:2021-11 (quelle). Die Richtlinie beschreibt die Entwicklung mechatronischer und cyber-physischer Systeme, bei denen Mechanik, Elektronik und Software zusammenwirken (quelle). Das trifft auch auf das vorliegende Projekt zu, da Bildverarbeitung, Mikrocontroller, Funkkommunikation und Fahrzeugtechnik miteinander verbunden werden. Das V-Modell verknüpft die Entwicklungsphasen mit entsprechenden Prüfungen. Schon beim Entwurf ist damit klar, wie die Anforderungen später geprüft werden.

Das V-Modell wird an den Umfang des Demonstratorprojekts angepasst. Übernommen werden vor allem die Phasenstruktur und die Zuordnung von Prüfungen zu den Entwicklungsphasen. Die vollständige Anwendung aller Prozesse der Richtlinie ist nicht vorgesehen. /*@fig:v-modell*/ zeigt den vereinfachten Projektablauf.

// Platzhalter für die eigene Abbildung <fig:v-modell>

Zu Beginn werden aus der Zielsetzung die Anforderungen an das System abgeleitet. Jede Anforderung erhält eine eindeutige ID und ein möglichst messbares Akzeptanzkriterium (Kapitel pruefen). Danach wird das System in die beiden Bereiche Gestenerkennung und Fahrzeugsteuerung aufgeteilt. Beide Bereiche werden zunächst getrennt entwickelt und über eine festgelegte Schnittstelle miteinander verbunden. Sicherheitsfunktionen werden bereits beim Systementwurf berücksichtigt.

Die Komponenten werden nach und nach integriert, bis die gesamte Steuerungskette vom Laptop bis zum Fahrzeug funktioniert. Nach der Integration folgt die Überprüfung und Bewertung des Gesamtsystems.

Die Umsetzung erfolgt inkrementell. Jede Teilfunktion wird direkt nach der Implementierung getestet. So kann beispielsweise die Lenkreaktion des Servos geprüft werden, bevor weitere Komponenten dazukommen. Fehler fallen dadurch früh auf und lassen sich gezielter beheben.

Bei der Prüfung des Systems wird zwischen Verifikation und Validierung unterschieden (quelle). Die Verifikation untersucht, ob das System die festgelegten Anforderungen erfüllt. Die Validierung bewertet dagegen, ob sich das System für den vorgesehenen Einsatzzweck eignet. Beispielsweise gehört die Überprüfung einer Sicherheitsfunktion bei einem Verbindungsabbruch zur Verifikation. Ob sich das Modellfahrzeug im praktischen Einsatz zuverlässig mit Handgesten steuern lässt, ist dagegen eine Frage der Validierung.

Zur Überprüfung dienen Komponenten- und Integrationstests sowie Versuche zur Erkennungsgenauigkeit, Zuverlässigkeit und Reaktionszeit. Untersucht wird auch, ob eine stabilere Gestenerkennung zu einer längeren Reaktionszeit führt. Die Prüfbedingungen und die Auswertung sind im Testkonzept beschrieben (Kapitel pruefen).

Entwicklungsentscheidungen und Änderungen werden fortlaufend dokumentiert. Software und Projektdokumente werden mit Git versioniert und in einem gemeinsamen GitHub-Repository verwaltet. Dort liegen neben dem Programmcode auch die Tests, die benötigten Bibliotheken und die Dokumentation. Jede Änderung wird mit Datum gespeichert. So lässt sich später nachvollziehen, mit welcher Version ein Testergebnis entstanden ist.

