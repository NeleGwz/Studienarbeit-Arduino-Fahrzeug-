= Technischen Hintergrund

Hier folgt der technische Hintergrund und der aktuelle Stand der Forschung.

== Embededded Systems (Audrey)

Eingebettete Systeme (Embedded Systems) sind spezialisierte Rechnersysteme, die für die Ausführung bestimmter Aufgaben innerhalb eines technischen Gesamtsystems entwickelt werden. Im Gegensatz zu universell einsetzbaren Computersystemen wie Personal Computern sind sie auf klar definierte Funktionen ausgelegt und häufig direkt in das jeweilige Gerät integriert. Hard- und Software bilden dabei eine funktionale Einheit, die speziell an die Anforderungen der jeweiligen Anwendung angepasst ist.

Ein Embedded System erfasst typischerweise Informationen aus seiner Umgebung über Sensoren, verarbeitet diese Daten und reagiert darauf durch die Ansteuerung von Aktoren. Dadurch bilden eingebettete Systeme die Grundlage zahlreicher technischer Anwendungen, bei denen Mess-, Steuerungs- oder Regelungsaufgaben automatisiert ausgeführt werden.

Zu den charakteristischen Eigenschaften eingebetteter Systeme zählen ein geringer Energieverbrauch, eine hohe Zuverlässigkeit sowie die Fähigkeit, Aufgaben innerhalb vorgegebener Zeitgrenzen auszuführen. Da viele Anwendungen sicherheits- oder zeitkritisch sind, spielt insbesondere die Einhaltung definierter Reaktionszeiten eine wichtige Rolle. Solche Anforderungen treten beispielsweise in der Fahrzeugtechnik, der industriellen Automatisierungstechnik, der Medizintechnik oder der Robotik auf.

Aufgrund ihrer kompakten Bauweise sowie ihrer direkten Anbindung an Sensoren und Aktoren bilden Embedded Systems die technische Grundlage zahlreicher moderner Geräte und Anlagen. Sie bilden die technische Grundlage moderner vernetzter Systeme und sind ein zentraler Bestandteil zahlreicher Anwendungen im Umfeld von Industrie 4.0.

=== Mikrocontroller

Mikrocontroller stellen die zentrale Recheneinheit vieler eingebetteter Systeme dar. Sie sind speziell für Steuerungs-, Regelungs- und Überwachungsaufgaben entwickelt und vereinen die dafür benötigten Komponenten auf einem einzigen integrierten Schaltkreis. 

Zu den grundlegenden Bestandteilen eines Mikrocontrollers zählen die Recheneinheit (Central Processing Unit, CPU), Programmspeicher, Arbeitsspeicher sowie verschiedene Ein- und Ausgabeschnittstellen. Über diese Schnittstellen können Sensoren eingelesen und Aktoren angesteuert werden. Darüber hinaus verfügen moderne Mikrocontroller häufig über Kommunikationsschnittstellen wie UART, SPI, I²C oder drahtlose Übertragungsverfahren wie Bluetooth oder WLAN.

Die Arbeitsweise eines Mikrocontrollers basiert auf der kontinuierlichen Ausführung eines Programms, bei dem Eingangssignale erfasst, verarbeitet und entsprechende Ausgangssignale erzeugt werden. Auf diese Weise können physikalische Prozesse überwacht und gesteuert werden. Aufgrund ihrer geringen Leistungsaufnahme, ihrer kompakten Bauweise und ihrer vergleichsweise niedrigen Kosten werden Mikrocontroller in zahlreichen technischen Anwendungen eingesetzt.

Für die Realisierung der gestenbasierten Fahrzeugsteuerung übernimmt der Mikrocontroller die Verarbeitung der empfangenen Steuerbefehle und die Ansteuerung der Fahrzeugaktoren. Er bildet damit die Verbindung zwischen der softwarebasierten Gestenerkennung und der physischen Bewegung des Modellfahrzeugs.

=== Einsatz und Bedeutung

Mikrocontroller und andere eingebettete Systeme sind heute ein zentraler Bestandteil zahlreicher technischer Anwendungen. Sie übernehmen Steuerungs-, Regelungs- und Überwachungsaufgaben in Bereichen wie der Automatisierungstechnik, der Fahrzeugtechnik oderder Robotik. Durch ihre kompakte Bauweise, ihren geringen Energieverbrauch und ihre hohe Zuverlässigkeit eignen sie sich besonders für Systeme, die kontinuierlich und autonom arbeiten müssen.

In vielen Anwendungen bestehen zudem Anforderungen an das Echtzeitverhalten eines Systems. Eingehende Signale müssen innerhalb kurzer Zeit verarbeitet werden, damit die resultierende Reaktion rechtzeitig erfolgt. Solche Anforderungen finden sich beispielsweise bei mobilen Robotern, Fahrerassistenzsystemen oder industriellen Steuerungen. Die Fähigkeit, Informationen nahezu verzögerungsfrei zu verarbeiten und entsprechende Aktionen auszuführen, ist daher eine wesentliche Eigenschaft eingebetteter Systeme.

Mikrocontroller bilden die Schnittstelle zwischen digitalen Informationen und physikalischen Prozessen. Sie verarbeiten eingehende Daten und erzeugen daraus Steuersignale für Aktoren, wodurch digitale Befehle in reale Systemreaktionen umgesetzt werden können.

Auch im Rahmen der vorliegenden Arbeit übernimmt ein Mikrocontroller diese Funktion. Die durch die Gestenerkennung erzeugten Steuerbefehle werden drahtlos an das Fahrzeug übertragen und dort vom Mikrocontroller verarbeitet. Anschließend erfolgt die Ansteuerung von Lenkung und Antrieb des Modellfahrzeugs. Der Mikrocontroller stellt somit die Verbindung zwischen der softwarebasierten Gestenerkennung und der physikalischen Umsetzung der Fahrbefehle dar.

== Gestenerkennung

-> Begriff und Einordnung
-> Bedeutung für die Mensch-Maschine-Interaktion
-> Grundlegender Ablauf einer Gestenerkennung

=== Kamerabasierte Gestenerkennung

-> Aufnahme der Bilddaten durch eine RGB-Kamera
-> Bildvorverarbeitung
-> Herausforderungen
   - Beleuchtung
   - Hintergrund
   - Verdeckung der Hand
   - unterschiedliche Nutzer

=== Handerkennung und Landmark-Modelle

-> Lokalisierung der Hand im Bild
-> Hand-Landmarks
-> Beschreibung der 21 Referenzpunkte
-> Vorteile gegenüber klassischer Bildklassifikation

=== Ableitung von Gesten

-> Auswertung der Landmark-Positionen
-> Definition von Gesten
-> Zuordnung einer Handhaltung zu einem Steuerbefehl
-> Beispiel aus dem Projekt

== Künstliche Intelligenz (Nele)

-> Unterschied KI, Deep Learning und Maschinelles Lernen (Grafik von groß nach klein)

=== Tiny Maschine Learning

-> Definiton, Ausführung neuronaler Netze auf Mikrocontrollern, TensorFlow Lite, Vorteile, Einschränkungen (aktuelle Forschungslage)

=== Convolutional Neural Network

-> Grundlage neuronale Netze, Bildmerkmalsextraktion, Klassifikationen von Gesten

== OV7675-Kamera (Audrey)

=== Aufbau und Funktionsweise

- CMOS-Bildsensor
- Bildaufnahme
- Digitale Bilddaten
- Relevante technische Kenndaten

=== Einsatz im Projekt

- Handgesten erfassen
- Daten an das Erkennungssystem liefern
- Bedeutung für die Gestensteuerung

== Bluetooth Low Energy (Nele)

-> Grundlagen, Prinzip (Client-Server-Prinzip), Unterschied zum normalen Bluetooth

=== Datenübertragung zwischen zwei Ardunio Nano 33 BLE Sense

-> Vorteile, Aufbau, Funktion 

=== Reichweite und Störanfälligkeit

-> Echtezeit, Störungen, Reichweite (Werte aus Studien / Datenblatt)

== Aktorik eines Modellfahrzeugs (Nele)

-> Allgemeiner Aufbau 

=== Servo 

-> PWM-Ansteuerung, Umsetzung eines Lenkwinkels, Mittelstelung und Endanschläge

=== Elektronischer Fahrtregler 

-> Funktion (ESC), PWM-Signal zur Geschwindigkeitssteuerung, Pulsweitenwerte, Sicherheitsmechanismen (piepen bei fehlender Verbindung, etc.)

=== Gleichstrommotor

-> Grundprinzip, Umsetzung elektrischer Signale (Spannung), Genauigkeit von Geschwidgkeit (kleine Geschwindgkeit)

