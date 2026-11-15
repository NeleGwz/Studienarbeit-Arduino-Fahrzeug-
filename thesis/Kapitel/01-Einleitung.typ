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
// Ergänzung wirtschaftlichkeit 
Neben der technischen Umsetzbarkeit ist für eine mögliche spätere Anwendung auch relevant, ob sich der Demonstrator mit vertretbarem Aufwand zu einem wirtschaftlich tragfähigen Produkt weiterentwickeln ließe.


== Zielsetzung
// Neue Version -> 
Ziel dieser Projektarbeit ist die Entwicklung, Umsetzung und Bewertung eines Demonstrators zur kamerabasierten Gestensteuerung eines RC-Modellfahrzeugs. Als Versuchsplattform dient ein Tamiya Mad Bull 2WD Buggy. Die Gesten sollen mit einer OV7675-Kamera erfasst und von einem Arduino Nano 33 BLE ausgewertet werden. Die erkannten Gesten werden festgelegten Fahr- und Lenkbefehlen zugeordnet und über Bluetooth Low Energy (BLE) an den im Fahrzeug verbauten Arduino übertragen, der den Fahrtregler und das Lenkservo ansteuert.

Die Leistungsfähigkeit des Demonstrators wird anhand der Erkennungsgenauigkeit unter unterschiedlichen Lichtverhältnissen, Kameraabständen und Nutzern sowie anhand der Ende-zu-Ende-Latenz und Zuverlässigkeit der Befehlsübertragung untersucht. Zusätzlich wird bewertet, ob das System bei fehlender oder uneindeutiger Gestenerkennung sowie bei einem Verbindungsverlust zuverlässig in einen definierten Stoppzustand übergeht. Eine Geschwindigkeitsbegrenzung und eine manuelle Fernabschaltung ergänzen das Sicherheitskonzept.

Auf Grundlage der Versuchsergebnisse werden die Leistungsfähigkeit und die Grenzen des Demonstrators beurteilt. Dabei sollen insbesondere die Bedingungen aufgezeigt werden, unter denen eine zuverlässige Gestensteuerung möglich ist, sowie mögliche Einsatzgrenzen des gewählten Ansatzes.

Ergänzend wird eine überschlägige Wirtschaftlichkeits- und Kommerzialisierungsbetrachtung durchgeführt, um einzuschätzen, welche technischen, regulatorischen und wirtschaftlichen Voraussetzungen für eine mögliche Vermarktung des Prototyps erforderlich wären und ob diese grundsätzlich wirtschaftlich sinnvoll erscheint.

//Alte Version -> 
Ziel dieser Projektarbeit ist die Entwicklung und Bewertung eines Demonstrators zur kamerabasierten Gestensteuerung eines RC-Modellfahrzeugs. Als Versuchsplattform dient ein Tamiya Mad Bull 2WD Buggy, dessen Fahr- und Lenkbewegungen durch zuvor definierte Handgesten gesteuert werden sollen.

Die Erkennung der Gesten erfolgt mithilfe von der Kamera OV7675 und einem Ardunio Nano 33 BLE aus dem Tiny Machine Lerning Kit von Ardunio. Eine erkannte Gesten wird dabei in die festgelegten Steuerbefehle wie Vorwärts, Links, Rechts und Stopp zugeordnet und über Bluetooth Low Energy (BLE) an einen Arduino Nano 33 BLE im Fahrzeug übertragen. Der Arduino verarbeitet die empfangenen Steuerbefehle und steuert damit den Fahrtregler des Motors sowie das Lenkservo an. Dadurch werden die entsprechenden Fahr- und Lenkbewegungen ausgeführt.

Neben der technischen Umsetzung steht insbesondere die systematische Untersuchung der Zuverlässigkeit und des Echtzeitverhaltens des Gesamtsystems im Mittelpunkt. Hierzu wird die Gestenerkennung unter unterschiedlichen Umgebungsbedingungen untersucht. 
(Insbesondere werden der Einfluss von Lichtverhältnissen, Abstand zur Kamera und unterschiedlichen Nutzern auf die Erkennungsgenauigkeit betrachtet. Ergänzend werden die Ende-zu-Ende-Latenz zwischen Geste und Fahrzeugreaktion sowie die zuverlässige Übertragung und Umsetzung der Steuerbefehle analysiert.)

(Ein weiterer Schwerpunkt liegt auf der sicheren Reaktion des Demonstrators auf ungültige oder ausbleibende Steuerinformationen. Bei fehlender Hand, einer nicht eindeutig erkannten Geste oder einem Verbindungsverlust soll das Fahrzeug in einen definierten Stoppzustand übergehen. Ergänzend werden eine softwareseitige Geschwindigkeitsbegrenzung sowie eine Möglichkeit zur manuellen Fernabschaltung vorgesehen.)

Abschließend wird das entwickelte Gesamtsystem unter realitätsnahen Bedingungen getestet, validiert und bewertet. Dafür wird ein umfangreiches Testkonzept verwendet, um alle Aspekte zu betrachten. Auf Grundlage der Ergebnisse sollen die Leistungsfähigkeit und Grenzen der KI-basierten Gestensteuerung aufgezeigt und mögliche Einsatzgrenzen des gewählten Ansatzes abgeleitet werden.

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

== Aufgabenaufteilung
Die inhaltliche Aufteilung der Arbeit orientiert sich an den beiden Teilforschungsfragen. Audrey bearbeitet die Gestenerkennung und Bildverarbeitung (Teilforschungsfrage A), Nele die Fahrzeugsteuerung und das Echtzeitverhalten (Teilforschungsfrage B). Die praktische Umsetzung wird dagegen nicht aufgeteilt. Programmierung, Aufbau und Verkabelung, Integration, Tests sowie die dazugehörige Dokumentation erfolgen bei gemeinsamen Arbeitstreffen. Gemeinsame Abschnitte werden einzeln geschrieben und dann abgesprochen, als auch diskutiert, sowie geändert. 

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (auto, 1fr, auto),
      align: (left, left, left),
      inset: 5pt,
      stroke: 0.5pt,
      table.header([*Kapitel/Bereich*], [*Aufgaben und Inhalte*], [*Verantwortung*]),

      [1], [Einleitung, Problemstellung, Zielsetzung, Forschungsfrage, Arbeitsaufteilung], [gemeinsam],

      table.cell(colspan: 3, fill: luma(240))[*2 Stand der Technik*],
      [2.1 - 2.3], [Embedded System, Kamerabasierte Gestenerkennung, OV7675-Kamera], [Audrey],
      [2.4 - 2.5], [Bluetooth Low Energy, Aktorik des Modellfahrzeugs], [Nele],
    
      table.cell(colspan: 3, fill: luma(240))[*3 Konzeption und Methode*],
      [3.1, 3.3,3.5], [Systemarichtektur, Sicherheitskonzept, Testkonzept Forschungsfrage 2], [Nele],
      [3.2, 3.4, 3.6], [Konzept Gestensteuerung, Testkonzept Forschungsfrage 2, Methodisches Vorgehen], [Audrey],

      table.cell(colspan: 3, fill: luma(240))[*Praktische Umsetzung – gemeinsame Arbeit*],
      [Umsetzung], [Programmierung, Aufbau und Verkabelung der Komponenten, BLE-Integration und Inbetriebnahme], [gemeinsam],
      [Umsetzung], [Systemintegration, Fehlersuche und technische Anpassungen], [gemeinsam],
      [Umsetzung], [Durchführung und Protokollierung der Versuche sowie Dokumentation der praktischen Arbeit], [gemeinsam],

      table.cell(colspan: 3, fill: luma(240))[*Ergebnisse und Bewertung*],
      [5.1, 5.2], [Messungen und Analyse, Diskussion], [gemeinsam],
      [5.2.1], [Ergebnis Bewertung der Gestensteuerung], [Audrey],
      [5.2.2], [Ergebnis Bewertung der Fahrtzeugsteuerung], [Nele],
      [5.2.3], [Diskussion beider Ergebnisse im Hinblick auf die Zielsetzung], [gemeinsam],
      
      table.cell(colspan: 3, fill: luma(240))[*Fazit*],
      [6.1], [Fazit Bewertung der Gestensteuerung], [Audrey],
      [6.2], [Fazit Bewertung der Fahrtzeugsteuerung], [Nele],
      [6.3, 6.4, 6.5], [Fazit, Kritische Reflexion, Ausblick], [gemeinsam],
      
    )
  },
  caption: [Aufgabenaufteilung nach Forschungsfragen und gemeinsame praktische Umsetzung],
) <tab-aufgabenteilung>
