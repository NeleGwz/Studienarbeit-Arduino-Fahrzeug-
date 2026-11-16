= Anforderungen, Konzeption und Methodik
In diesem Kapitel werden ausgehend von der Motivation und Zielsetzung die einzelnen Konzepte der Systemkomponenten und Anforderungen an den Demonstartor abgeleitet, sowie die methodische Vorgehensweise zur Umsetzung und Bewertung des Gesamtsystems beschrieben.

== Anforderungen an den Demonstrator und das Gesamtsystem
Der Demonstrator und das Gesamtsystem müssen festgelegte Anforderungen erfüllen, damit das Projektziel sicher erreicht und anhand nachvollziehbarer Kriterien bewertet werden kann. Zusätzlich setzten die definierten Anforderungen den Maßstab für die Bewertung der technischen Entwicklung und möglichen Umsetzung zu Kommerziellen Nutzen. 

Für einen sicheren Betrieb ist eine wichitge Anforderungen an das Gesamtsystem die Möglichkeit über eine manuelle Not-Aus-Möglichkeit zu verfügen, mit der die Bewegung des Fahrzeugs unterbrochen werden kann. Die Fahrzeuggeschwindigkeit muss zusätzlich softwareseitig begrenzbar sein, da der Madbull 2WD serienmäßig eine Geschwindigkeit bis zu 30 km/h erreicht. Dies dient zum Schutz des Prototypen, zum Test des Sicherheitsystems und zum Test des Sicherheitsystem. Außerdem muss das Fahrzeug bei einer unterbrochenen BLE-Verbindung oder bei ausbleibenden beziehungsweise nicht eindeutig erkannten Steuerbefehlen in einen definierten Stoppzustand wechseln. Die Zuverlässigkeit der Verbindung und die Reaktion des Systems im allgemeinen sowie auf solche Fehlerfälle werden im Rahmen der zweiten Forschungsfrage untersucht.

Die KI-gestütze Gestenerkennung muss anhand ihrer Erkennungsqualität bewertet werden. Dazu wird geprüft, wie zuverlässig die Gesten unter unterschiedlichen Bedingungen erkannt werden, beispielsweise bei variierenden Lichtverhältnissen, Kameraabständen und Nutzern. Dabei soll eine hohe durschnittliche Erkennungsqualität in der Praxis von 85% bis 95% erreichen. Diese Untersuchung untersucht die erste Forschungsfrage.

Die Anforderungen an Erkennung und Sicherheit werden in realitätsnahen Testszenarien überprüft. Die Szenarien sollen unterschiedliche Einsatzbedingungen abbilden und sowohl die korrekte Umsetzung der Steuerbefehle als auch die sichere Reaktion des Fahrzeugs erfassen. Die konkreten Prüfbedingungen und gegebenenfalls erforderlichen Grenzwerte werden im Testkonzept festgelegt.

-> Grafik Übersicht Anforderungen 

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

  [Noch festzulegen], [Vorwärtsfahrt], [Wert ergänzen], [Wert ergänzen],
  [Noch festzulegen], [Rückwärtsfahrt], [Wert ergänzen], [Wert ergänzen],
  [Noch festzulegen], [Linkskurve], [Wert ergänzen], [Wert ergänzen],
  [Noch festzulegen], [Rechtskurve], [Wert ergänzen], [Wert ergänzen],
  [Noch festzulegen], [Stopp], [Wert ergänzen], [Wert ergänzen],
)

== Kommunikation
Die Kommunikation zwischen den beiden Arduino Nano 33 BLE Sense erfolgt drahtlos über Bluetooth Low Energy (BLE). Der Arduino, der die Kamerabilder auswertet, sendet den daraus abgeleiteten Fahrbefehl an den zweiten Arduino. Dieser empfängt den Befehl und setzt ihn über die Fahrzeugsteuerung um. Übertragen wird somit der Fahrbefehl und nicht das vollständige Kamerabild.
-> Bluetooth Low Energy
-> Sender- und Empfänger
-> Übertragene Daten

== Konzept der Gestenerkennung (Audrey)
-> Auswahl der Varianten
-> Auswahl der Gesten und Zuordnung von Gesten zu Fahrbefehlen
-> Datenerfassung
-> TinyML-Ansatz
-> Klassifikation auf dem Ardunio

== Sicherheitskonzept (Nele)
-> Not-Aus-Taster
-> Stopp bei Kommunikationsverlust (2.Instanzen -> Ardunio Auto + Ardunio Kamera)
-> Bremsen und Neutrale Motorstellung
-> Sichere Betriebszustände

== Testkonzept
-> Strukturierung in die beiden Forschungsfragen

== Testkonzept zur Forschungsfrage 1 (Audrey)
Ziel: Bewertung der Gestenerkennung
Testkriterien: 
- Erkennungsgenauigkeit
- Fehlklassifikation 
- Reaktionszeit der Klassifikation
- Einfluss verschiedener Lichtverhältnisse
- Einfluss unterschiedlicher Benutzer 
- etc.

== Testkonzept zur Forschungsfrage 2 (Nele)
Ziel: Bewertung der Fahrzeugsteuerung
Testkriterien: 
- Reaktionszeit
- Zuverlässigkeit der Bluetooth-Verbindung
- Korrekte Umsetzung der Fahrbefehle 
- Zeit / Weg von Signal Stopp bis Halten
- Funktion Not-Aus
- Stabilität des Gesamtsystems
Testszenarien: 
1. Vorwärtsfahrt
2. Rückwärtsfahrt
3. Linkskurve
4. Rechtskurve
5. Stopp
6. Not-Aus während der Fahrt
7. Kleiner Parkour mit verschiedenen Verhalten / Befehlen

= Methodisches Vorgehen (Audrey)

- Ziel: Systematische Entwicklung und Bewertung des Gestensteuerungssystems

- Vorgehensmodell
  - Orientierung am V-Modell für mechatronische Systeme
  - Verbindung von Anforderungen, Entwicklung und Prüfung

- Projektablauf
  - Definition der Anforderungen
  - Entwurf der Systemarchitektur
  - Implementierung der Teilkomponenten
  - Integration zum Gesamtsystem
  - Durchführung von Tests und Versuchen

- Inkrementelle Entwicklung
  - Umsetzung in mehreren Teilschritten
  - Prüfung jeder Funktion bereits während der Entwicklung
  - Frühe Erkennung und Behebung von Fehlern

- Verifikation
  - Überprüfung der definierten Anforderungen
  - Test der einzelnen Komponenten und des Gesamtsystems

- Validierung
  - Untersuchung der Forschungsfragen
  - Bewertung der Praxistauglichkeit des Systems

- Dokumentation
  - Testprotokolle der Versuche
  - Versionsverwaltung mit Git und GitHub

- Eigene Darstellung
  - Übersicht des Projektablaufs in Anlehnung an das V-Modell


