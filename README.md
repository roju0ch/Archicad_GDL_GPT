# ROJU GDL – Bibliothekselemente und Oberflächen

## Entwicklungswege
- **macOS:** Finder-Schnellaktion für die lokale, versionsgerechte XML/GSM-Konvertierung (Anleitung unten).
- **Linux Mint:** Originaler LP_XMLConverter 29 unter Wine, ohne installiertes Archicad. [Vollständiger Linux- und Oberflächenworkflow](docs/Linux_Oberflaechen_Workflow.md).
- **Oberflächen:** Native GSM-Katalogelemente mit Cineware-Materialdefinitionen; fotografische und prozedurale Materialien gemäss [Entwicklungsrichtlinien V1.2](ROJU_GDL_Entwicklungsrichtlinien.md).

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

## ChatGPT-Projekt einrichten und aktualisieren
1. Die kompakte [ROJU_GDL_Projektanweisung.md](ROJU_GDL_Projektanweisung.md) vollständig in die Projektanweisung kopieren (deutlich unter 8'000 Zeichen).
2. Die aktuelle [ROJU_GDL_Entwicklungsrichtlinien.md](ROJU_GDL_Entwicklungsrichtlinien.md) unter exakt diesem Dateinamen in den Projektdateien hinterlegen; alte Fassungen dort ersetzen, um Widersprüche zu vermeiden.
3. Bei Bedarf den [Linux- und Oberflächenworkflow](docs/Linux_Oberflaechen_Workflow.md) zusätzlich als Projektdatei hinterlegen und rechtmässig bezogene Originalreferenzen lokal bereithalten.

Die Projektanweisung enthält nur Grundregeln. Technische Erkenntnisse werden in den Entwicklungsrichtlinien und den Workflow-Dokumenten fortgeschrieben. GitHub ist die zentrale versionierte Ablage; ChatGPT-Projektdateien und Projekteinstellungen müssen separat aktualisiert werden. Keine zusätzliche App, kein Codex, kein MCP und kein laufender Dienst für die lokale Konvertierung erforderlich.

## Teststand
Bash-Syntax und Dateiverarbeitung unter Linux mit einem simulierten Converter getestet: XML/GSM-Richtung, Versionssuffix, vorhandene Zieldatei sichern, Fehler trotz partieller Ausgabe, bestehende Zieldatei erhalten, Grossbuchstaben bei Dateiendungen, mehrere Dateien, Leerzeichen in Pfaden und Aufräumen der temporären Ordner. macOS-Automator, AppleScript-Dialoge und echter LP_XMLConverter wurden in dieser Umgebung nicht ausgeführt. Der erste Test sollte mit einer Kopie der zuletzt funktionierenden Tür erfolgen.

### Linux und Oberflächen – 11.12.2026
Der originale AC29-Converter (Build 3000 WIN64) wurde unter Wine erfolgreich gestartet. Der AC27-Oberflächenkatalog wurde aus dem originalen GER-Bibliothekenupdate mittels Dade extrahiert, mit dem Converter entpackt und in XML überführt. Der eigene Verputz-Prototyp V0.2 wurde erfolgreich XML → GSM → XML konvertiert (Exit-Code 0). Semantischer Rundlaufvergleich, GDL-Skriptprüfung und praktischer Archicad-/Rendering-Test stehen aus. AC27-GSM-Kompatibilität des AC29-Converters ist nicht bestätigt. Originale Graphisoft-Daten und Converter werden nicht mitgeliefert.

Offizielle Quellen:
- Apple: https://support.apple.com/de-de/guide/automator/aut73234890a/2.10/mac/15.0
- Graphisoft: https://gdl.graphisoft.com/tips-and-tricks/how-to-use-the-lp_xmlconverter-tool/
