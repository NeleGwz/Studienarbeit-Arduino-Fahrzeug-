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

## Repro und Videos

**GitHub-Repro:**  
https://github.com/NeleGwz/Studienarbeit-Arduino-Fahrzeug-

**GitHub-Release „Steuerung Modellauto Studienarbeit“:**  
https://github.com/NeleGwz/Studienarbeit-Arduino-Fahrzeug-/releases/tag/Video-Sammlung

### Direktlinks zu den vier Videos

1. Fahrt draußen – Schlangenlinien:  
   https://github.com/user-attachments/assets/ca091e8d-94e7-4a7f-9b33-f69e57dc5a30
2. Fahrt draußen – Kreis:  
   https://github.com/user-attachments/assets/3cf125c6-c912-4012-9355-7f17e542852e
3. Gestenerkennung drinnen – Audrey, Vorwärts:  
   https://github.com/user-attachments/assets/8533b554-87cd-45e3-87ab-9787b639fd9e
4. Gestenerkennung drinnen – Nele, Lenkung:  
   https://github.com/user-attachments/assets/205a94aa-0a96-4bee-83c2-18f93c232ab8
