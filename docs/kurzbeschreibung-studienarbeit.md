# Kurzbeschreibung der Studienarbeit

## Thema und Inhalt

Die Studienarbeit untersucht die Entwicklung und Bewertung einer kamerabasierten
Gestensteuerung für ein Arduino-Modellfahrzeug. Im Mittelpunkt steht die Frage,
ob Handgesten zuverlässig und mit geringer Verzögerung in Fahr- und Lenkbefehle
umgesetzt werden können.

Dazu werden zwei Forschungsschwerpunkte berücksichitgt. Die Erkennungsgenauigkeit bei wechselnden Lichtverhältnissen, Kameraabständen und Nutzenden sowie die Zuverlässigkeit,Latenz und Sicherheit der Befehlsübertragung zum Fahrzeug. Die Arbeit umfasst außerdem die Systemintegration, ein Sicherheits- und Testkonzept.

## Aktueller Stand

Im Repro ist eine Browseranwendung mit Edge-Impulse-Modell für die
Gestenerkennung umgesetzt. Steuerbefehle gehen vom Browser über USB-Serial an
einen Sender-Arduino und per Bluetooth Low Energy (BLE) an den Empfänger im
Fahrzeug. Die Weboberfläche enthält Testabläufe für Gestenerkennung und
Fahrzeugkommunikation sowie Funktionen für CSV-Export und Auswertung.

Die technische Grundlage und die Testkonzepte sind vorhanden. Systematische
Messreihen und daraus abgeleitete Ergebnisse sind ausgewertet und dokumentiert in der Studienarbeit.

## Repro und Zugriff

Projektcode und Dokumentation:
[GitHub-Repro](https://github.com/NeleGwz/Studienarbeit-Arduino-Fahrzeug-).
Vier Projektvideos sind im GitHub-Release
[„Steuerung Modellauto Studienarbeit“](https://github.com/NeleGwz/Studienarbeit-Arduino-Fahrzeug-/releases)
verfügbar.

Für den Zugriff auf das Repro und die Videos bitte folgende E-Mail-Adresse für
die Freigabe verwenden: **nganzweitz@outlook.de**.
