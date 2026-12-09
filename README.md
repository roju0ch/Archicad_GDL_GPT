# ROJU GDL-Konverter – Finder-Schnellaktion

## Einmalig einrichten
1. ZIP entpacken. `ROJU_GDL_Konverter.sh` mit TextEdit im Nur-Text-Modus öffnen und den gesamten Inhalt kopieren (Cmd+A, Cmd+C).
2. Automator (Programme oder Spotlight) öffnen. Ablage > Neu > Schnellaktion.
3. Oben: Arbeitsablauf empfängt aktuelle(n) **Dateien oder Ordner**; in **Finder**. Rest auf Standard belassen.
4. Links nach **Shell-Skript ausführen** suchen und die Aktion in den Arbeitsablauf ziehen.
5. Shell `/bin/bash`, Eingabe übergeben **als Argumente**. Den gesamten vorgegebenen Beispielcode durch das kopierte Skript ersetzen.
6. Cmd+S, Name `ROJU – GDL konvertieren`. Fertig. Falls nicht im Finder sichtbar: Rechtsklick > Schnellaktionen > Anpassen bzw. Finder-Erweiterungen in den Systemeinstellungen aktivieren.

## Verwenden
- Rechtsklick auf `ROJU_Tuer_27_v07.xml` > Schnellaktionen > ROJU – GDL konvertieren. Ausgabe: `ROJU_Tuer_27.gsm` im selben Ordner. Bei XML -> GSM wird ein abschliessendes `_v` mit Ziffern entfernt, damit der Bibliothekselementname stabil bleibt. Bei Bedarf im Skript `STRIP_VERSION_SUFFIX=0` einstellen.
- Bei GSM-Dateien erfolgt die umgekehrte Konvertierung in eine XML-Datei mit gleichem Basisnamen. Eingebettete Bilder bleiben standardmässig im XML; separat ausgelagerte Bildressourcen (`-img`) werden von dieser Schnellaktion nicht speziell verwaltet. Sie ist für einzelne, selbständige Bibliothekselemente gedacht.
- Bei mehreren installierten Convertern Zielversion auswählen. Für AC27 den AC27-Converter verwenden. Die Standardinstallation im Ordner `/Applications/GRAPHISOFT/Archicad 27` wird erkannt. Kein Converter wird mitgeliefert.
- Am besten jeweils nur eine Quellversion desselben Objekts auswählen. Mehrere unabhängige Dateien können nacheinander konvertiert werden. Keine XML- und GSM-Gegenstücke desselben Objekts gleichzeitig auswählen, weil ein Resultat zur nächsten Quelle werden könnte.
- Bei Erfolg wird die neue Datei im Quellordner abgelegt. Ein vorhandenes Ziel wird erst nach erfolgreicher Konvertierung gesichert und ersetzt; bei Converter-Fehler bleibt die bestehende Zieldatei unverändert. Die Quellversionen bleiben bei der normalen Einzelkonvertierung unverändert.
- Sicherungen und Protokolle liegen unter `~/Library/Application Support/ROJU GDL/`. Ordner öffnen: Finder > Gehe zu > Gehe zum Ordner (Cmd+Shift+G), Pfad einfügen. Sicherungen sind je Konvertierung in einem eindeutigen Unterordner abgelegt, nicht in der Bibliothek.
- Bei Fehler: Cmd+V in den Chat, um das automatisch kopierte Protokoll zu senden. macOS kann beim ersten Start Zugriffsrechte für Dateien/Ordner abfragen.
- GSM im Bibliothekenmanager ersetzen und neu laden. Bei einer bereits eingebetteten Bibliothek wird die eingebettete Kopie NICHT durch die Konvertierung im Downloadordner aktualisiert. Keine doppelte GUID in derselben Bibliothek laden.

## Projektgrundlage
`ROJU_GDL_Entwicklungsrichtlinien.md` in den ChatGPT-Projektdateien hinterlegen und als Arbeitsgrundlage verwenden. Keine zusätzliche App, kein Codex, kein MCP, kein laufender Dienst erforderlich.

## Projektanweisung
In erstelltest Projekt bei Anweisung rein kopieren 

## Teststand
Bash-Syntax und Dateiverarbeitung unter Linux mit einem simulierten Converter getestet: XML/GSM-Richtung, Versionssuffix, vorhandene Zieldatei sichern, Fehler trotz partieller Ausgabe, bestehende Zieldatei erhalten, Grossbuchstaben bei Dateiendungen, mehrere Dateien, Leerzeichen in Pfaden und Aufräumen der temporären Ordner. macOS-Automator, AppleScript-Dialoge und echter LP_XMLConverter wurden in dieser Umgebung nicht ausgeführt. Der erste Test sollte mit einer Kopie der zuletzt funktionierenden Tür erfolgen.

Offizielle Quellen:
- Apple: https://support.apple.com/de-de/guide/automator/aut73234890a/2.10/mac/15.0
- Graphisoft: https://gdl.graphisoft.com/tips-and-tricks/how-to-use-the-lp_xmlconverter-tool/
