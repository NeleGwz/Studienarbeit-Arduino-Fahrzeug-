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

=== Künstliche Intelligenz

-> Unterschied KI, Deep Learning und Maschinelles Lernen -> Zusammenhang

=== Tiny Maschine Learning

-> Definiton, Ausführung neuronaler Netze auf Mikrocontrollern, TensorFlow Lite, Vorteile, Einschränkungen (aktuelle Forschungslage)

=== Convolutional Neural Network

-> Grundlage neuronale Netze, Bildmerkmalsextraktion, Klassifikationen von Gesten

== OV7675-Kamera (Audrey)

=== Aufbau und Funktionsweise

Die OV7675 ist ein CMOS-Bildsensor zur digitalen Bildaufnahme. Sie erfasst das von der Umgebung einfallende Licht und wandelt dieses in digitale Bilddaten um. Die Kamera unterstützt eine maximale Auflösung von VGA (640 × 480 Pixel) und kann Bilder mit einer Bildrate von bis zu 30 Bildern pro Sekunde erfassen. Die aufgenommenen Bilddaten werden über eine digitale Schnittstelle zur weiteren Verarbeitung bereitgestellt. 

Neben der eigentlichen Bilderfassung verfügt die OV7675 über integrierte Funktionen zur Bildaufbereitung. Dazu gehören unter anderem eine automatische Belichtungsregelung, ein automatischer Weißabgleich sowie Verfahren zur Rauschreduzierung. Dadurch können auch bei unterschiedlichen Umgebungsbedingungen verwertbare Bilddaten erzeugt werden.

Aufgrund ihrer kompakten Bauweise, ihres geringen Energiebedarfs und der Unterstützung verschiedener Bildformate wird die OV7675 in Anwendungen wie Webcams, Notebooks und mobilen Geräten eingesetzt. 

=== Einsatz im Projekt

Im Rahmen dieser Arbeit dient die OV7675 als Bildsensor zur Erfassung der vom Nutzer ausgeführten Handgesten. Die Kamera bildet damit den ersten Schritt der Steuerungskette und stellt die für die Gestenerkennung benötigten Bilddaten bereit.

Da die verwendeten Gesten auf visuellen Informationen basieren, hat die Qualität der aufgenommenen Bilder einen direkten Einfluss auf die nachfolgende Hand- und Gestenerkennung. Faktoren wie Beleuchtung, Abstand zur Kamera oder die Position der Hand wirken sich daher unmittelbar auf die Qualität der erfassten Daten aus und können die Erkennungsleistung beeinflussen.

Die Kamera wurde im Rahmen des Projekts nicht gesondert entwickelt oder modifiziert, sondern als Bestandteil der eingesetzten Hardwareplattform verwendet. Ihr Zweck besteht ausschließlich darin, die Bilddaten für die anschließende Verarbeitung durch das Gestenerkennungssystem bereitzustellen.


== Bluetooth Low Energy (Nele)
Bluetooth Low Energy (BLE) ist eine Betriebsart des Bluetooth-Standards, die insbesondere für eine energieeffiziente drahtlose Kommunikation entwickelt wurde. Die Funkkommunikation erfolgt im 2,4-GHz-Frequenzbereich. Im Gegensatz zu der Betriebsart des Bluetooth Classic ist BLE insbesondere auf Anwendungen ausgelegt, bei denen vergleichsweise kleine Datenmengen übertragen wird und ein geringer Energieverbrauch von Bedeutung ist. Dadurch eignet sich die Technologie beispielsweise für Sensoren und eingebettete Systeme. 

=== Grundprinzip von Bluetooth Low Energy 
Das grundlegende Prinzip von BLE besteht darin, Daten nur dann über Funk zu übertragen, wenn es notwendig ist. Im Gegensatz zu Kommunikationssystemen, die dauerhaft aktiv sind, kann ein BLE-Gerät den Großteil seiner Zeit in einem energiesparenden Ruhezustand verbringen. Wenn Daten übertragen werden müssen, aktiviert es kurzzeitig seinen Funkteil, sendet oder empfängt die benötigten Informationen und wechselt anschließend wieder in den Energiesparmodus.

Die Kommunikation zwischen BLE-Geräten kann auf unterschiedliche Weise erfolgen. Eine Möglichkeit ist das sogenannte Advertising. Dabei sendet ein Gerät kurze Funkpakete aus, um seine Anwesenheit oder bestimmte Informationen bekannt zu machen. Andere Geräte können diese Pakete empfangen, ohne dass zuvor eine Verbindung aufgebaut werden muss. Soll ein umfangreicherer oder gezielter Datenaustausch stattfinden, können die Geräte eine Verbindung herstellen. Häufig übernimmt dabei ein zentrales Gerät, beispielsweise ein Smartphone, die Rolle des Central, während ein Sensor als Peripheral fungiert.

Für den Datenaustausch über eine Verbindung verwendet BLE häufig das Generic Attribute Profile (GATT). Dabei werden Informationen in sogenannten Services und Characteristics organisiert. Ein Service beschreibt eine bestimmte Funktion eines Geräts, während eine Characteristic einen konkreten Datenwert oder eine Information enthält. Bei zwei verbundenen Arduino-Nano-Boards könnte beispielsweise ein Board einen Wert, etwa eine Zahl oder einen Steuerbefehl, über eine Characteristic bereitstellen. Das andere Board kann diesen Wert auslesen oder sich über Änderungen benachrichtigen lassen. Auf diese Weise können die beiden Mikrocontroller Informationen austauschen, ohne direkt über Kabel miteinander verbunden zu sein.

BLE arbeitet im lizenzfreien 2,4-GHz-ISM-Frequenzband. Durch kurze Übertragungszeiten, kleine Datenpakete und individuell einstellbare Kommunikationsintervalle lässt sich der Energieverbrauch reduzieren. Wie viel Energie tatsächlich benötigt wird, hängt unter anderem von der Häufigkeit der Übertragungen, der Sendeleistung und der verwendeten Hardware ab.

=== Kommunikationsmodell von BLE
=== GATT, Services und Characteristics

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

