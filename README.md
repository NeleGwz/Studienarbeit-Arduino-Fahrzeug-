# Studienarbeit

## Thema

Entwicklung einer kamerabasierten Gestensteuerung für ein Arduino-basiertes
Modellfahrzeug unter Einsatz von TinyML.

## Autoren

- Audrey Mas
- Nele Ganzweitz

## Projektbeschreibung

Eine Kamera erfasst Handgesten. Ein Klassifikationsmodell erkennt die Gesten
und leitet daraus Steuerbefehle ab. Diese werden vom Browser über USB-Serial an
einen Sender-Arduino und von dort per Bluetooth Low Energy (BLE) an den
Empfänger-Arduino im Modellfahrzeug übertragen. Der Empfänger steuert Motor und
Lenkung; bei ausbleibenden oder unsicheren Befehlen stoppt das Fahrzeug.

## Projektstruktur

- `Arduino IDE/` – Informationen zu den verwendeten Arduino-Versionen
- `data/` – Daten
- `docs/` – Projekt- und Testdokumentation
- `results/` – Ergebnisse
- `skripts/` – Hilfsskripte
- `test/` – Tests
- `thesis/` – Quellen und Dateien der Studienarbeit
- `Web/` – Browseroberfläche, Gestenerkennung, Testabläufe und Arduino-Sketches

Die Webanwendung umfasst Gestenerkennung und BLE-Fahrzeugtests. Voraussetzungen,
Startanleitung, Testmodi und Auswertung sind in der
[README des Web-Ordners](Web/README.md) beschrieben.

## Verwendung

Für den Einstieg in das Projekt zunächst die Dokumentation unter `docs/`
konsultieren. Zum Starten der Webanwendung und Durchführen der Tests der Anleitung
in [Web/README.md](Web/README.md) folgen.

## Projektvideos

Im GitHub-Release [„Steuerung Modellauto Studienarbeit“](https://github.com/NeleGwz/Studienarbeit-Arduino-Fahrzeug-/releases)
können vier Videos zum Projekt angesehen werden.
