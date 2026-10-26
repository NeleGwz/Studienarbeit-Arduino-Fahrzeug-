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

= Methode (iterativen Prototyping-Ansatz in Anlehnung an den PDCA-Zyklus) (Audrey)



