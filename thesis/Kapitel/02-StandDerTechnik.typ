= Technischen Hintergrund

Hier folgt der technische Hintergrund und der aktuelle Stand der Forschung.

== Embededded Systems (Audrey)

Eingebettete Systeme (Embedded Systems) sind spezialisierte Rechnersysteme, die für die Ausführung bestimmter Aufgaben innerhalb eines technischen Gesamtsystems entwickelt werden @jimenezIntroductionEmbeddedSystems2014[S. 1]. Im Gegensatz zu universell einsetzbaren Computersystemen wie Personal Computern sind sie auf klar definierte Funktionen ausgelegt und häufig direkt in das jeweilige Gerät integriert @jimenezIntroductionEmbeddedSystems2014[S. 1, 6, 83]. Hard- und Software bilden dabei eine funktionale Einheit, die speziell an die Anforderungen der jeweiligen Anwendung angepasst ist @jimenezIntroductionEmbeddedSystems2014[S. 7, 22].

Ein Embedded System erfasst typischerweise Informationen aus seiner Umgebung über Sensoren, verarbeitet diese Daten und reagiert darauf durch die Ansteuerung von Aktoren @jimenezIntroductionEmbeddedSystems2014[S. 8–9]. Dadurch bilden eingebettete Systeme die Grundlage zahlreicher technischer Anwendungen, bei denen Mess-, Steuerungs- oder Regelungsaufgaben automatisiert ausgeführt werden @jimenezIntroductionEmbeddedSystems2014[S. 1, 453–455, 539].

Zu den typischen Entwurfsanforderungen eingebetteter Systeme zählen ein geringer Energieverbrauch, eine hohe Zuverlässigkeit sowie die Einhaltung vorgegebener Zeitgrenzen. Die Bedeutung dieser Anforderungen hängt von der jeweiligen Anwendung ab @jimenezIntroductionEmbeddedSystems2014[S. 14–15, 19, 22, 26–27]. Insbesondere bei zeitkritischen und bestimmten sicherheitskritischen Anwendungen spielt die Einhaltung definierter Reaktionszeiten eine wichtige Rolle @jimenezIntroductionEmbeddedSystems2014[S. 1, 6–7, 19, 323]. Solche Anforderungen treten beispielsweise in der Fahrzeugtechnik, der industriellen Automatisierungstechnik, der Medizintechnik oder der Robotik auf @jimenezIntroductionEmbeddedSystems2014[S. 6–7, 26–27, 498] @micheliHardwareSoftwareCoDesign[S. 351, 353–354] @siemersEmbeddedSystemsEngineering[S. 18].

Eingebettete Systeme kommen in zahlreichen technischen Geräten und Anlagen zum Einsatz @jimenezIntroductionEmbeddedSystems2014[S. 6–7]. Komplexe technische Anwendungen können aus mehreren miteinander vernetzten eingebetteten Systemen bestehen, die über Kommunikationsschnittstellen Informationen austauschen @jimenezIntroductionEmbeddedSystems2014[S. 6, 9, 478].

=== Mikrocontroller

Mikrocontroller stellen die zentrale Recheneinheit vieler eingebetteter Systeme dar @jimenezIntroductionEmbeddedSystems2014[S. 7, 81]. Sie werden insbesondere für Steuerungs-, Regelungs- und Überwachungsaufgaben eingesetzt und vereinen die wesentlichen Komponenten eines Rechnersystems auf einem einzigen integrierten Schaltkreis @jimenezIntroductionEmbeddedSystems2014[S. 8, 12, 83–84, 453–455].

Zu den grundlegenden Bestandteilen eines Mikrocontrollers zählen die Recheneinheit (Central Processing Unit, CPU), der Programmspeicher, der Arbeitsspeicher sowie verschiedene Ein- und Ausgabeschnittstellen @jimenezIntroductionEmbeddedSystems2014[S. 83–84, 103]. Über diese Schnittstellen können Sensorsignale erfasst und Aktoren angesteuert werden @jimenezIntroductionEmbeddedSystems2014[S. 8–9]. Abhängig vom verwendeten Mikrocontroller kann zudem eine integrierte Funkfunktionalität zur drahtlosen Datenübertragung über Technologien wie Bluetooth oder WLAN vorhanden sein @serepasLightweightEmbeddedIoT2025[S. 1, 4–5].

Die Arbeitsweise eines Mikrocontrollers basiert auf der Ausführung eines Programms, bei dem Eingangssignale erfasst, verarbeitet und entsprechende Ausgangssignale erzeugt werden. Auf diese Weise können physikalische Prozesse überwacht und gesteuert werden @jimenezIntroductionEmbeddedSystems2014[S. 8–9, 139]. Die Integration der wesentlichen Hardwarekomponenten auf einem einzigen Schaltkreis ermöglicht eine kompakte Bauweise. Je nach Ausführung und Anwendungsanforderungen können Mikrocontroller zudem energieeffiziente und kostengünstige Lösungen ermöglichen @jimenezIntroductionEmbeddedSystems2014[S. 12, 22, 83–84, 145–146].

Für die Realisierung der gestenbasierten Fahrzeugsteuerung übernimmt der Mikrocontroller die Verarbeitung der empfangenen Steuerbefehle und die Ansteuerung der Fahrzeugaktoren. Er bildet damit die Verbindung zwischen der softwarebasierten Gestenerkennung und der physischen Bewegung des Modellfahrzeugs.

=== Bedeutung für die gestenbasierte Fahrzeugsteuerung

Bei zeitkritischen Steuerungsanwendungen müssen die erforderlichen Funktionen innerhalb anwendungsspezifisch festgelegter Zeitgrenzen ausgeführt werden @micheliHardwareSoftwareCoDesign[S. 353–354]. Bei der Betrachtung der Reaktionszeit vernetzter eingebetteter Systeme sind sowohl die Verarbeitungszeiten als auch die durch die Kommunikation verursachten Verzögerungen zu berücksichtigen @siemersEmbeddedSystemsEngineering[S. 16, 47].

Für die gestenbasierte Steuerung des Modellfahrzeugs ist daher das zeitliche Zusammenspiel zwischen Gestenerkennung, drahtloser Datenübertragung und Verarbeitung der Steuerbefehle von Bedeutung. Die durch die Gestenerkennung erzeugten Steuerbefehle werden drahtlos an das Modellfahrzeug übertragen und dort durch einen Mikrocontroller verarbeitet. Dieser übernimmt die Ansteuerung von Lenkung und Antrieb und stellt somit die Verbindung zwischen der softwarebasierten Gestenerkennung und der physikalischen Umsetzung der Fahrbefehle dar.

== Gestenerkennung

Unter Gestenerkennung versteht man die automatische Erfassung und Interpretation bedeutungstragender menschlicher Gesten. Diese können durch verschiedene Körperteile wie Hände, Arme, Kopf oder Gesicht ausgeführt werden und dienen der Übermittlung von Informationen oder der Interaktion mit der Umgebung @mitraGestureRecognitionSurvey2007[S. 311]. Ziel der automatisierten Handgestenerkennung ist es, menschliche Gesten als Eingangsinformationen zu erfassen, zu verarbeiten und in entsprechende Steuerbefehle für technische Systeme umzuwandeln @rautarayVisionBasedHand2015[S. 3].

Handgesten stellen eine Form der nonverbalen Kommunikation dar und können als alternative Eingabemöglichkeit in der Mensch-Maschine-Interaktion (Human-Computer Interaction, HCI) eingesetzt werden. Gestenbasierte Schnittstellen können dabei eine natürliche und intuitive Interaktion zwischen dem Menschen und einem technischen System unterstützen @rautarayVisionBasedHand2015[S. 2]. Anwendungsbereiche der Handgestenerkennung sind beispielsweise die Robotik, die Gebäudeautomation und die Interaktion mit virtuellen Umgebungen @oudahHandGestureRecognition2020[S. 1–2].

Grundsätzlich lassen sich Handgesten in statische und dynamische Gesten unterteilen. Während statische Gesten durch eine bestimmte Handhaltung und Fingerkonfiguration charakterisiert werden, zeichnen sich dynamische Gesten durch einen zeitlichen Bewegungsverlauf aus @oudahHandGestureRecognition2020[S. 1] @rautarayVisionBasedHand2015[S. 7]. Bei der Erkennung statischer Gesten steht somit die räumliche Konfiguration der Hand im Vordergrund, während bei dynamischen Gesten zusätzlich der zeitliche Verlauf der Bewegung berücksichtigt werden muss @mitraGestureRecognitionSurvey2007[S. 311–312]. Im Rahmen der vorliegenden Arbeit liegt der Schwerpunkt auf der Erkennung statischer Handgesten zur Steuerung eines Modellfahrzeugs.

=== Kamerabasierte Gestenerkennung

Bei der kamerabasierten Gestenerkennung werden Handgesten berührungslos mithilfe einer Kamera erfasst. Im Gegensatz zu sensorbasierten Verfahren sind keine am Körper getragenen Sensoren erforderlich @oudahHandGestureRecognition2020[S. 2–4]. Die aufgenommenen RGB-Bilder bestehen aus einzelnen Bildpunkten (Pixeln), deren Farbinformationen durch die Farbkomponenten Rot, Grün und Blau dargestellt werden @jaehneDigitaleBildverarbeitungUnd2024[S. 60–62, 206–207].

Der grundlegende Ablauf umfasst die Bildaufnahme, Bildvorverarbeitung, Merkmalsextraktion und Klassifikation @rautarayVisionBasedHand2015[S. 9–11]. Bei der Vorverarbeitung können die Bildgröße durch Skalierung angepasst und relevante Bildbereiche durch Zuschneiden ausgewählt werden @jaehneDigitaleBildverarbeitungUnd2024[S. 266–267] @yangSmartControlHome2023[S. e2176607-632]. Anschließend werden relevante Bildmerkmale ausgewertet und die Handgeste einer Gestenklasse zugeordnet.

Die Erkennungsleistung kamerabasierter Verfahren hängt unter anderem von den Beleuchtungsverhältnissen und dem Hintergrund ab @rautarayVisionBasedHand2015[S. 6, 10–11]. Auch der Abstand zur Kamera beeinflusst die Größe der abgebildeten Hand und kann sich auf die Klassifikationsleistung auswirken @jaehneDigitaleBildverarbeitungUnd2024[S. 98–99] @zhsatybaldinaDevelopmentAlgorithmAbnormal2021[S. 5–6]. Weitere Herausforderungen ergeben sich durch die Orientierung der Hand, die Verdeckung einzelner Finger und individuelle Unterschiede in der Gestenausführung @yangSmartControlHome2023[S. e2176607-637, e2176607-642].

=== Verfahren zur Gestenerkennung

// Markerbasierte Gestenerkennung
// Regelbasierte Gestenerkennung
// Landmarkbasierte Gestenerkennung am Beispiel von MediaPipe
// Lernbasierte Gestenerkennung mittels Bildklassifikation
// Grundlegende Unterschiede sowie Vor- und Nachteile

=== Grundlagen des maschinellen Lernens

// Einordnung von künstlicher Intelligenz
// Machine Learning und Deep Learning
// Überwachtes Lernen (Supervised Learning)
// Grundlagen künstlicher neuronaler Netze
// Trainings-, Validierungs- und Testdaten
// Inferenz eines trainierten Modells

=== Lernbasierte Bildklassifikation

// Grundprinzip der Bildklassifikation
// Convolutional Neural Networks (CNN)
// Extraktion von Bildmerkmalen
// Transfer Learning
// Vortrainierte Modelle, z. B. MobileNet (noch überprüfen)
// Zuordnung von Bildern zu Gestenklassen
// Konfidenz der Klassifikation

=== Tiny Machine Learning (TinyML)

// Definition und Einordnung
// Ausführung trainierter Modelle auf Mikrocontrollern
// Ressourcenbeschränkungen: RAM, Flash und Rechenleistung
// Modelloptimierung und Quantisierung
// Vorteile und technische Einschränkungen
// Abgrenzung zur Modellausführung auf einem Laptop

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
Bluetooth Low Energy (BLE) ist eine Betriebsart des Bluetooth-Standards, die insbesondere für eine energieeffiziente drahtlose Kommunikation entwickelt wurde. Die Funkkommunikation erfolgt im 2,4-GHz-Frequenzbereich. Im Gegensatz zu der Betriebsart des Bluetooth Classic ist BLE insbesondere auf Anwendungen ausgelegt, bei denen vergleichsweise kleine Datenmengen übertragen wird und ein geringer Energieverbrauch von Bedeutung ist. Dadurch eignet sich die Technologie beispielsweise für Sensoren und eingebettete Systeme @gomezOverviewEvaluationBluetooth2012[S.11734-11753]. 

=== Grundprinzip von Bluetooth Low Energy 
Bluetooth Low Energy ist darauf ausgelegt, drahtlose Datenübertragungen mit geringem Energieverbrauch zu ermöglichen. Dafür muss das Funkmodul nicht durchgehend aktiv sein. Zwischen den Übertragungen kann es in einen energiesparenden Zustand wechseln. Wie häufig Daten übertragen werden und wie lange das Funkmodul aktiv bleibt, hängt von der Kommunikationsart und den gewählten Einstellungen ab @gomezOverviewEvaluationBluetooth2012[S.11734-11753] @kindtEnergyModelingBluetooth2020[S.1-32].

Die Kommunikation zwischen BLE-Geräten kann auf unterschiedliche Weise erfolgen. Eine Möglichkeit ist das sogenannte Advertising. Dabei sendet ein Gerät kurze Funkpakete aus, um seine Anwesenheit oder bestimmte Informationen bekannt zu machen. Andere Geräte können diese Pakete empfangen, ohne dass zuvor eine Verbindung aufgebaut werden muss. Für einen gezielten Datenaustausch können zwei Geräte eine Verbindung herstellen. Ein Gerät übernimmt dabei die Rolle des zentralen Geräts (Central). Es sucht nach erreichbaren Geräten und initiiert die Verbindung. Das andere Gerät übernimmt die Rolle des Peripheriegeräts (Peripheral). Es signalisiert seine Verfügbarkeit üblicherweise durch Advertising und kann eine vom zentralen Gerät initiierte Verbindungsanfrage annehmen. Bei einer BLE-Verbindung zwischen einem Smartphone und einem Sensor übernimmt das Smartphone in der Regel die zentrale Rolle, während der Sensor als Peripheriegerät fungiert @gomezOverviewEvaluationBluetooth2012[S.11734-11753].

Für den Datenaustausch über eine Verbindung verwendet BLE häufig das Generic Attribute Profile (GATT). Dabei werden Informationen in sogenannten Services und Characteristics organisiert. Ein Service beschreibt eine bestimmte Funktion eines Geräts, während eine Characteristic einen konkreten Datenwert oder eine Information enthält. Bei zwei verbundenen Arduino-Nano-Boards könnte beispielsweise ein Board einen Wert, etwa eine Zahl oder einen Steuerbefehl, über eine Characteristic bereitstellen. Das andere Board kann diesen Wert auslesen oder sich über Änderungen benachrichtigen lassen. Auf diese Weise können die beiden Mikrocontroller Informationen austauschen, ohne direkt über Kabel miteinander verbunden zu sein @gomezOverviewEvaluationBluetooth2012[S.11734-11753] @kindtEnergyModelingBluetooth2020[S.1-32].

BLE arbeitet im lizenzfreien 2,4-GHz-ISM-Frequenzband. Durch kurze Übertragungszeiten, kleine Datenpakete und individuell einstellbare Kommunikationsintervalle lässt sich der Energieverbrauch reduzieren. Wie viel Energie tatsächlich benötigt wird, hängt unter anderem von der Häufigkeit der Übertragungen, der Sendeleistung und der verwendeten Hardware ab @gomezOverviewEvaluationBluetooth2012[S.11734-11753] @kindtEnergyModelingBluetooth2020[S.1-32].

=== Reichweite und Störanfälligkeit

Bluetooth Low Energy nutzt das lizenzfreie 2,4-GHz-Frequenzband und ist dadurch grundsätzlich Einflüssen durch andere Funktechnologien sowie durch die Übertragungsumgebung ausgesetzt. Die praktisch erreichbare Reichweite hängt unter anderem von der verwendeten BLE-Version beziehungsweise dem PHY-Modus, der Sendeleistung, der Empfängerempfindlichkeit sowie den Umgebungsbedingungen ab. Experimentelle Untersuchungen zeigen insbesondere deutliche Unterschiede zwischen Übertragungen mit direkter Sichtverbindung und Indoor-Szenarien mit Hindernissen. So konnten Karvonen et al. für BLE 5 mit Coded PHY gegenüber BLE 4 einen höheren Link-Budget und eine entsprechend größere Kommunikationsreichweite feststellen @karvonenExperimentalPerformanceEvaluation2019[S.235-251]. 

In Innenräumen wird die Funkübertragung zusätzlich durch Abschattung, Reflexionen und Mehrwegeausbreitung beeinflusst. Auch die Orientierung der Geräte beziehungsweise ihrer Antennen kann die empfangene Signalstärke verändern. Strzoda et al. zeigten experimentell, dass die mittlere Empfangssignalstärke mit zunehmender Entfernung deutlich abnimmt und gleichzeitig erhebliche Schwankungen auftreten können @zotero-item-372[S.37-40]. 

Neben diesen Ausbreitungseffekten können weitere Funkteilnehmer die Zuverlässigkeit der BLE-Kommunikation beeinträchtigen. Dies ist insbesondere relevant, da im 2,4-GHz-Band beispielsweise auch WLAN und ZigBee betrieben werden.  Experimentelle Untersuchungen mit zusätzlichem BLE-Funkverkehr zeigten zudem eine Verringerung der erfolgreich empfangenen Pakete um 13 bis 40 %, während sich die gemessene RSSI-Verteilung vergleichsweise wenig veränderte. Die Empfangssignalstärke allein ist daher kein vollständiges Maß für die Zuverlässigkeit einer BLE-Verbindung @zotero-item-372[S.37-40]. 

=== Latenz und zeitliches Verhalten

Für die Übertragung von Fahrbefehlen ist neben der Zuverlässigkeit der BLE-Verbindung insbesondere eine geringe Latenz von Bedeutung. Sie beschreibt die zeitliche Verzögerung zwischen dem Auslösen beziehungsweise Senden eines Befehls und dessen Verarbeitung am Zielsystem. Für die Gestensteuerung ist dabei vor allem eine geringe und möglichst konstante Ende-zu-Ende-Latenz entscheidend. Ende-zu-Ende bedeutet, dass nicht nur die reine Funkübertragung betrachtet wird, sondern die gesamte Zeit von der Erkennung einer Geste über die Verarbeitung und BLE-Übertragung bis zur Umsetzung des Fahrbefehls am Fahrzeug. Konstant bedeutet in diesem Zusammenhang, dass diese Verzögerung möglichst wenig schwankt. Stark variierende Latenzen können dazu führen, dass das Fahrzeug auf Fahr- oder insbesondere Stoppbefehle unterschiedlich schnell reagiert und die Steuerung dadurch weniger vorhersehbar wird. BLE stellt dabei kein deterministisches Echtzeitkommunikationssystem dar, weshalb feste maximale Reaktionszeiten grundsätzlich nicht garantiert werden können @gomezOverviewEvaluationBluetooth2012[S.11734-11753].

== Aktorik eines Modellfahrzeugs (Nele)

Die Aktorik bildet den Teil eines technischen Systems, der elektrische Steuersignale in eine physikalische Bewegung umsetzt. Bei einem Modellfahrzeug umfasst sie insbesondere den Antrieb und die Lenkung. Im verwendeten Tamiya Mad Bull 2WD übernimmt ein Gleichstrommotor den Antrieb des Fahrzeugs, während ein Servomotor die Stellung der Vorderräder und damit die Fahrtrichtung beeinflusst. Zwischen der Steuerung und dem Antriebsmotor befindet sich zusätzlich ein elektronischer Fahrtregler, der die vom Steuerungssystem vorgegebene Fahrinformation in eine entsprechende Ansteuerung des Motors umsetzt.

Der Tamiya Mad Bull ist ein RC-Modell im Maßstab 1:10. Das Verhältnis beschreibt die geometrische Verkleinerung. Beispielsweise entspricht eine Länge von 10 cm am Modell 1 m beim maßstabsbezogenen Vorbild. Der Maßstab legt jedoch weder die Motordrehzahl noch die elektrische Leistung oder die Masse im Verhältnis 1:10 fest. Bei geometrisch ähnlichen Körpern würde das Volumen mit der dritten Potenz der Längenskalierung abnehmen. Reale Modellfahrzeuge weichen davon durch ihre eigenen Werkstoffe, Motoren, Akkus und Bauteile ab. Die Wahl von 1:10 ist eine Konstruktionsentscheidung, die kompakte Abmessungen mit ausreichend Platz für Antrieb, Akku und Fahrwerk verbindet. Technisch zwingend ist dieser Maßstab nicht.

=== Servo 

Für die Lenkung des Modellfahrzeugs wird der Servo C507 eingesetzt. Ein Servomotor dient im Gegensatz zum Antriebsmotor nicht primär der kontinuierlichen Rotation, sondern der gezielten Einstellung einer bestimmten mechanischen Position. Intern besteht ein typischer RC-Servo aus einem Gleichstrommotor, einem Getriebe, einer Positionsrückführung und einer Regelelektronik. Die tatsächliche Stellung der Abtriebsachse wird erfasst und mit der durch das Steuersignal vorgegebenen Sollposition verglichen. Bei einer Abweichung bewegt die interne Regelung den Motor so lange, bis die gewünschte Position erreicht ist.

Der im Modellfahrzeug verwendete Servo C507 ist in @fig-servo-c507 dargestellt.

#figure(
  image("../Bilder/Servo-C507.jpg", width: 40%),
  caption: [Im Demonstrator verwendeter Servo C507],
) <fig-servo-c507>

Im Modellfahrzeug ist der Servo mechanisch mit der Lenkung verbunden. Durch unterschiedliche Sollpositionen können die Vorderräder nach links, in Mittelstellung oder nach rechts bewegt werden. Im entwickelten Demonstrator wird die Sollposition durch den fahrzeugseitigen Arduino vorgegeben. Dadurch können die erkannten Gesten für „Links“ und „Rechts“ unmittelbar in entsprechende Lenkbewegungen umgesetzt werden. 

Die Sollposition des Servos wird über ein pulsweitenmoduliertes Steuersignal (PWM) vorgegeben. Dabei bestimmt die Dauer des Steuerimpulses die angeforderte Position. Im Programm wird die Arduino-Servo-Bibliothek verwendet, die einen Positionswert in Winkelgraden entgegennimmt und das entsprechende Steuersignal ausgibt. Der angegebene Winkel beschreibt die Stellung der Servoabtriebsachse. Der tatsächliche Lenkwinkel der Räder hängt zusätzlich von der mechanischen Verbindung zwischen Servo und Lenkung ab.

Bei der Erprobung des Servos wurden 90° als Mittelstellung sowie 45° und 135° als linker und rechter Lenkanschlag verwendet. In der Fahrzeugsteuerung sind für die Lenkbefehle 60° für links, 90° für die Mittelstellung und 120° für rechts hinterlegt. Die im Fahrbetrieb verwendeten Sollpositionen liegen damit innerhalb der im Funktionstest geprüften Anschlagspositionen. Diese Werte gelten für den konkreten Aufbau und lassen sich nicht ohne erneute Prüfung auf andere Servos oder Lenkmechanismen übertragen.

=== Elektronischer Fahrtregler 
Der elektronische Fahrtregler, kurz ESC (Electronic Speed Controller), bildet die Schnittstelle zwischen der Steuerelektronik und dem leistungsstärkeren Antriebsmotor. Ein Mikrocontroller kann den Fahrmotor nicht direkt ansteuern, da dessen benötigte Ströme deutlich über den Ausgangsströmen eines Mikrocontrollers liegen. Der Fahrtregler übernimmt deshalb die eigentliche Leistungsansteuerung des Motors. 

Der im Modellfahrzeug verwendete Fahrtregler Tamyia TEU-101BK ist in @fig-ESC-TEU-101BK dargestellt.

#figure(
  image("../Bilder/Fahrtregler.jpg", width: 40%),
  caption: [Im Demonstrator verwendeter Fahrtregler Tamyia TEU-101BK],
) <fig-ESC-TEU-101BK>

Im Modellfahrzeug verarbeitet der ESC ein Steuersignal, das den gewünschten Betriebszustand des Motors vorgibt. Bei Modellbau-Fahrtreglern wird diese Vorgabe häufig über ein periodisches Impulssignal übertragen. Die Impulsdauer codiert dabei den Sollwert für den Antrieb. Die genaue Zuordnung zwischen Impulsdauer und Betriebszustand ist vom jeweiligen Fahrtregler abhängig.

Auf der Leistungsseite schaltet der ESC die Energieversorgung des Motors über elektronische Leistungsschalter. Bei einem Gleichstrommotor kann die mittlere Motorspannung durch Pulsweitenmodulation geregelt werden. Dabei wird die Versorgungsspannung in kurzen Zeitabständen ein- und ausgeschaltet. Das Tastverhältnis beschreibt den Anteil der Einschaltzeit an einer Periode und beeinflusst die mittlere dem Motor zugeführte Spannung. Eine Änderung der mittleren Motorspannung wirkt sich auf die Drehzahl aus. Die tatsächliche Drehzahl hängt zusätzlich von der Motorcharakteristik, der Versorgungsspannung und der mechanischen Belastung ab. Bei einem reversierbaren Fahrtregler kann außerdem die Polarität der Motorspannung umgekehrt werden, sodass sich die Drehrichtung des Motors ändert.

Je nach Bauart und Konfiguration kann ein Fahrtregler weitere Funktionen wie eine Motorbremse, Rückwärtsfahrt oder Schutzmechanismen gegen Überstrom und Unterspannung bereitstellen. Auch die Reaktion auf ein ausbleibendes Steuersignal ist vom Reglermodell abhängig. Ein Fahrtregler kann beispielsweise in einen Neutralzustand wechseln oder den Motor abbremsen. Akustische Signale können Betriebszustände oder Fehler anzeigen, ihre Bedeutung muss jedoch anhand der Angaben des Herstellers beurteilt werden.

=== Gleichstrommotor
Der Gleichstrommotor bildet das zentrale Element des Antriebs. Sein grundlegendes Funktionsprinzip beruht auf der Kraftwirkung auf stromdurchflossene Leiter innerhalb eines Magnetfeldes. Durch die Wechselwirkung zwischen dem Magnetfeld des Stators und dem stromdurchflossenen Rotor entsteht ein Drehmoment, das den Rotor in Bewegung versetzt. Über die mechanische Kraftübertragung des Modellfahrzeugs wird diese Drehbewegung schließlich auf die angetriebenen Räder übertragen.

Der Gleichstrommotor ist beim Mad Bull im Bereich der Hinterachse eingebaut und treibt über den Antriebsstrang die beiden Hinterräder an. Die Einbaulage ist in @fig-madbull-motor gezeigt.

#figure(
  image("../Bilder/Madbull Buggy.jpg", width: 70%),
  caption: [Unterseite des Tamiya Mad Bull mit dem Gleichstrommotor an der Hinterachse],
) <fig-madbull-motor>

Da es sich beim Mad Bull um ein 2WD-Fahrzeug handelt, erfolgt der Antrieb über zwei Räder. Die Drehzahl des Motors beeinflusst dabei die Fahrgeschwindigkeit. Die erforderliche elektrische Leistung wird nicht direkt vom Arduino bereitgestellt, sondern über den elektronischen Fahrtregler aus der Energieversorgung des Fahrzeugs gesteuert. Dadurch bleibt die eigentliche Steuerung elektrisch von der Leistungsansteuerung des Motors getrennt.

Der Motor selbst dekodiert kein digitales Steuersignal. Der ESC setzt den empfangenen Sollwert in eine geschaltete Motorspannung um. Während der Einschaltphasen fließt Strom durch die Motorwicklung. Im Magnetfeld entsteht dadurch ein Drehmoment. Mit steigender Drehzahl nimmt die im Motor induzierte Gegenspannung zu, sodass sich zusammen mit der Belastung ein Arbeitspunkt aus Drehzahl und Strom einstellt. Die Drehzahl folgt dem Tastverhältnis deshalb nicht exakt proportional. Bei kleinen Stellwerten kann das Drehmoment zunächst zu gering sein, um Reibung und die Last des Fahrzeugs zu überwinden. Der Motor startet dann erst ab einem Mindestwert. Ohne eine Messung der Raddrehzahl oder Motordrehzahl kann die Steuerung diese Abweichung nicht rückkoppeln.

Servo, Fahrtregler und Gleichstrommotor erfüllen innerhalb der Aktorik unterschiedliche Aufgaben. Während der Servo die Fahrtrichtung über die Lenkung vorgibt, steuert der elektronische Fahrtregler die Leistungszufuhr des Antriebsmotors. Der Gleichstrommotor wandelt die elektrische Energie schließlich in die mechanische Bewegung des Fahrzeugs um. Der fahrzeugseitige Mikrocontroller bildet dabei die Verbindung zwischen der über BLE übertragenen Gesteninformation und den Aktoren. Auf diese Weise können die durch die Gestenerkennung erzeugten Fahrbefehle in eine reale Lenk- beziehungsweise Fahrbewegung umgesetzt werden. 

