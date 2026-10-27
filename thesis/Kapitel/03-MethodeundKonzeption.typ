= Konzeption und Methode
== Systemkonzept
=== Systemarchitektur (Nele)
-> Gesamtsystem mit zwei Ardunio Nano 33 BLE Sense
-> Kameraeinheit
-> Fahrzeugsteuerung
-> Bluetooth-Verbindung
-> Datenfluss durch das System

=== Fahrzeugsteuerung
-> Ansteuerung des Servos
-> Ansteuerung des Fahrtenreglers
-> Zuordung von Steuerbefehlen zu Fahrmanövern

=== Kommunikation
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


