# ROJU GDL – Parametrische Archicad-Bibliothekselemente und Oberflächen

Dieses Projekt ermöglicht die KI-gestützte Entwicklung eigener, in Archicad ladbarer Bibliothekselemente mit GDL (Geometric Description Language). Im Mittelpunkt stehen frei konfigurierbare Fenster, Türen, Möbel, Bauteile und andere Architekturobjekte. Hinzu kommt die Entwicklung nativer Oberflächenmaterialien mit detailliert parametrierten Material- und Rendering-Einstellungen. Beide Entwicklungsbereiche gehören zum regulären ROJU-Workflow.

## Was lässt sich entwickeln?

| Parametrische GDL-Objekte | Native Oberflächenmaterialien |
| --- | --- |
| Fenster, Türen, Möbel, Einrichtungsobjekte, Sonderbauteile und weitere Bibliothekselemente | Beton, Holz, Naturstein, Verputz, Metall und andere Materialien |
| Einstellbare Abmessungen, Varianten, Baustoffe, Öffnungsrichtungen und weitere objektspezifische Parameter | Einstellbare Farbe, Texturmassstab, Relief, Reflexion, Rauigkeit und weitere materialspezifische Einstellungen |
| Parametrische 2D-Symbole, 3D-Geometrie, Fangpunkte, Schnitte, Ansichten und BIM-Auswertungen je nach Objekttyp | Fotografische oder prozedurale Texturen, vektorielle Oberflächenschraffuren und Cineware-Rendering; Redshift gesondert prüfen |
| Verwendung als ladbares, platzierbares GDL-Element mit passendem Subtyp und Einstellungsdialog | Verwendung als natives Oberflächen-Katalogelement, aus dem Archicad ein Oberflächenattribut anlegt |

Die Möglichkeiten hängen vom konkreten GDL-Subtyp, der Zielversion und dem praktischen Test ab. Oberflächenparameter sind Material-/Rendering-Einstellungen, nicht notwendigerweise dieselben frei editierbaren GDL-Objektparameter wie bei Fenstern oder Türen.

## Gemeinsamer Entwicklungsworkflow

1. Anforderungen an das parametrische Objekt oder die Oberfläche im ChatGPT-Projekt beschreiben und abstimmen.
2. ChatGPT erstellt vollständige, versionierte Bibliothekselement-XML mit GDL-Skripten, Parametern und erforderlichen Ressourcen. Bei Revisionen die letzte funktionierende Quelle verwenden.
3. Lokal mit dem offiziellen LP_XMLConverter von Graphisoft XML in GSM konvertieren. GSM ist das native Bibliothekselement-Dateiformat für beide Entwicklungsbereiche, nicht bloss für Oberflächen. XML bleibt das bearbeitbare Quellformat.
4. GSM und zugehörige Ressourcen in Archicad laden. GDL-Objekte über das passende Werkzeug platzieren; Oberflächen über den Oberflächenkatalog als Attribute übernehmen.
5. Parameter, Geometrie, Darstellung und Auswertung bzw. Material und Rendering in der Zielversion praktisch prüfen. Bei Anpassungen XML überarbeiten und erneut konvertieren.

Primäre Zielversion ist Archicad 27; Archicad 29 und nachfolgende Versionen werden nach Möglichkeit berücksichtigt. Die Konvertierung allein garantiert weder die praktische Funktion noch die Abwärtskompatibilität.

## Schnellstart: Was wird benötigt?

ROJU ist keine separate Archicad-Erweiterung, sondern ein Arbeitsablauf für beide Entwicklungsbereiche. ChatGPT entwickelt die GDL/XML-Quelldateien; der offizielle LP_XMLConverter erzeugt native GSM-Bibliothekselemente. Archicad dient anschliessend zur Verwendung und praktischen Kontrolle.

| Bestandteil | Aufgabe | Erforderlich? |
| --- | --- | --- |
| ChatGPT-Projekt | Entwicklung und technische Arbeitsgrundlage | Ja, für diesen KI-Workflow |
| LP_XMLConverter | XML ↔ GSM umwandeln | Ja, für die Konvertierung |
| Archicad | Parametrische GDL-Objekte und Oberflächen laden, verwenden und praktisch prüfen | Erst für den Praxistest bzw. die Nutzung |
| GitHub / dieses Repository | Anleitungen und aktuelle ROJU-Grundlagen beziehen | Kein GitHub-Konto nötig zum Lesen/Herunterladen |
| Wine | Windows-Converter unter Linux ausführen | Nur für den hier beschriebenen Linux-Weg |

Keine zusätzliche KI-Schnittstelle, kein Codex, kein MCP und kein eigener Server erforderlich. ChatGPT kann die lokalen Programme nicht allein durch diese Einrichtung fernsteuern.

### ROJU-Dateien herunterladen

Oben auf der [Repository-Startseite](https://github.com/roju0ch/Archicad_GDL_GPT) auf **Code → Download ZIP** klicken oder [das ZIP des Hauptbranches direkt herunterladen](https://github.com/roju0ch/Archicad_GDL_GPT/archive/refs/heads/main.zip). Das ZIP im Downloadordner entpacken. Es enthält die Projektgrundlagen und das macOS-Skript, aber weder Archicad noch den proprietären Graphisoft-Converter.

Alternativ lassen sich die benötigten Markdown-Dateien einzeln über die Dateiansicht auf GitHub und deren Raw-/Download-Funktion herunterladen.

## Lokale Konvertierungswege für GDL-Objekte und Oberflächen
- **macOS:** Finder-Schnellaktion für die lokale, versionsgerechte XML/GSM-Konvertierung (Anleitung unten).
- **Linux Mint:** Originaler LP_XMLConverter 29 unter Wine, ohne installiertes Archicad. [Vollständiger Linux- und Oberflächenworkflow](docs/Linux_Oberflaechen_Workflow.md).
- **Gemeinsame Entwicklungsgrundlage:** [Entwicklungsrichtlinien V1.2](ROJU_GDL_Entwicklungsrichtlinien.md) für parametrische Objekte (Fenster, Türen usw.) und native Oberflächen.

## macOS: Finder-Schnellaktion einmalig einrichten
1. ZIP entpacken. `ROJU_GDL_Konverter.sh` mit TextEdit im Nur-Text-Modus öffnen und den gesamten Inhalt kopieren (Cmd+A, Cmd+C).
2. Automator (Programme oder Spotlight) öffnen. Ablage > Neu > Schnellaktion.
3. Oben: Arbeitsablauf empfängt aktuelle(n) **Dateien oder Ordner**; in **Finder**. Rest auf Standard belassen.
4. Links nach **Shell-Skript ausführen** suchen und die Aktion in den Arbeitsablauf ziehen.
5. Shell `/bin/bash`, Eingabe übergeben **als Argumente**. Den gesamten vorgegebenen Beispielcode durch das kopierte Skript ersetzen.
6. Cmd+S, Name `ROJU – GDL konvertieren`. Fertig. Falls nicht im Finder sichtbar: Rechtsklick > Schnellaktionen > Anpassen bzw. Finder-Erweiterungen in den Systemeinstellungen aktivieren.

## macOS: im Alltag verwenden
Die Schnellaktion konvertiert die XML/GSM-Dateien beider Entwicklungsbereiche. Die folgenden Beispiele verwenden eine parametrische Tür.

- Rechtsklick auf `ROJU_Tuer_27_v07.xml` > Schnellaktionen > ROJU – GDL konvertieren. Ausgabe: `ROJU_Tuer_27.gsm` im selben Ordner. Bei XML -> GSM wird ein abschliessendes `_v` mit Ziffern entfernt, damit der Bibliothekselementname stabil bleibt. Bei Bedarf im Skript `STRIP_VERSION_SUFFIX=0` einstellen.
- Bei GSM-Dateien erfolgt die umgekehrte Konvertierung in eine XML-Datei mit gleichem Basisnamen. Eingebettete Bilder bleiben standardmässig im XML; separat ausgelagerte Bildressourcen (`-img`) werden von dieser Schnellaktion nicht speziell verwaltet. Sie ist für einzelne, selbständige Bibliothekselemente gedacht.
- Bei mehreren installierten Convertern Zielversion auswählen. Für AC27 den AC27-Converter verwenden. Die Standardinstallation im Ordner `/Applications/GRAPHISOFT/Archicad 27` wird erkannt. Kein Converter wird mitgeliefert.
- Am besten jeweils nur eine Quellversion desselben Objekts auswählen. Mehrere unabhängige Dateien können nacheinander konvertiert werden. Keine XML- und GSM-Gegenstücke desselben Objekts gleichzeitig auswählen, weil ein Resultat zur nächsten Quelle werden könnte.
- Bei Erfolg wird die neue Datei im Quellordner abgelegt. Ein vorhandenes Ziel wird erst nach erfolgreicher Konvertierung gesichert und ersetzt; bei Converter-Fehler bleibt die bestehende Zieldatei unverändert. Die Quellversionen bleiben bei der normalen Einzelkonvertierung unverändert.
- Sicherungen und Protokolle liegen unter `~/Library/Application Support/ROJU GDL/`. Ordner öffnen: Finder > Gehe zu > Gehe zum Ordner (Cmd+Shift+G), Pfad einfügen. Sicherungen sind je Konvertierung in einem eindeutigen Unterordner abgelegt, nicht in der Bibliothek.
- Bei Fehler: Cmd+V in den Chat, um das automatisch kopierte Protokoll zu senden. macOS kann beim ersten Start Zugriffsrechte für Dateien/Ordner abfragen.
- GSM im Bibliothekenmanager ersetzen und neu laden. Bei einer bereits eingebetteten Bibliothek wird die eingebettete Kopie NICHT durch die Konvertierung im Downloadordner aktualisiert. Keine doppelte GUID in derselben Bibliothek laden.

## Linux Mint: einmalig einrichten

Die Installation gilt für parametrische GDL-Objekte und native Oberflächen gleichermassen. Dieser Weg wurde unter Linux Mint auf einem x86-64-Rechner mit Wine und LP_XMLConverter 29.0.0 Build 3000 WIN64 erprobt. Eine installierte Archicad-Version ist dafür nicht notwendig. Auf anderen Distributionen können Paketnamen und Wine-Einrichtung abweichen; ARM-Systeme sind nicht getestet.

**Wichtig zur Zielversion:** Für produktive AC27-GSM ist der AC27-Converter erforderlich. Der nachfolgend öffentlich erhältliche AC29-Converter eignet sich für Analyse, Rundlaufprüfung und AC29-Konvertierung. Seine GSM-Ausgaben sind nicht als AC27-kompatibel bestätigt. Wer unter Linux für AC27 arbeitet, kann die XML vorbereiten und prüfen und die definitive GSM mit dem AC27-Converter auf einem geeigneten Rechner erzeugen. Linux/Wine ist hier ein erprobter technischer Weg, keine bestätigte offizielle Graphisoft-Zielplattform.

### 1. Wine und Hilfsprogramme installieren

Im Linux-Mint-Menü **Terminal** öffnen (oder Strg+Alt+T). Befehle zeilenweise bzw. blockweise hineinkopieren, mit Enter ausführen. Bei `sudo` das Linux-Benutzerpasswort eingeben; während der Eingabe werden keine Zeichen angezeigt. Bei der Paketinstallation ggf. mit J bzw. Y bestätigen.

```bash
sudo apt update
sudo apt install wine unzip wget
```

### 2. Offiziellen LP_XMLConverter herunterladen

[LP_XMLConverter 29.3000 WIN64 (Graphisoft, ZIP)](https://github.com/GRAPHISOFT/archicad-api-devkit/releases/download/29.3000/LP_XMLConverter.WIN.29.3000.zip)

Der folgende Block lädt die Datei direkt in einen eigenen Werkzeugordner und entpackt alle mitgelieferten DLLs. Der Ordner darf anschliessend nicht in Einzeldateien zerlegt werden.

```bash
mkdir -p "$HOME/ROJU-GDL"
cd "$HOME/ROJU-GDL"
wget -c https://github.com/GRAPHISOFT/archicad-api-devkit/releases/download/29.3000/LP_XMLConverter.WIN.29.3000.zip
unzip -n LP_XMLConverter.WIN.29.3000.zip -d LP_XMLConverter29
```

### 3. Installation überprüfen

```bash
CONVERTER="$(find "$HOME/ROJU-GDL/LP_XMLConverter29" -type f -iname LP_XMLConverter.exe -print -quit)"
if [ -f "$CONVERTER" ]; then
    wine "$CONVERTER" -version
else
    echo "Converter nicht gefunden. Bitte Download und Entpacken prüfen."
fi
```

Beim ersten Start richtet Wine seine Windows-Umgebung ein. Falls Dialoge erscheinen, diese abschliessen. Erwartet wird die Versionsausgabe `LP_XMLConverter 29.0.0, build 3000, WIN64`. Einzelne Wine-Diagnosen können trotz erfolgreicher Ausführung auftreten. Wenn die Versionsausgabe fehlt, die vollständige Terminalmeldung zur Fehleranalyse sichern.

Damit ist die normale Linux-Konvertierungsumgebung eingerichtet. Die grosse Archicad-Bibliotheks-EXE und Dade werden hierfür **nicht** benötigt.

## Linux Mint: im Alltag verwenden

### XML → GSM (parametrisches GDL-Objekt oder Oberflächen-Bibliothekselement erzeugen)

1. Die von ChatGPT gelieferte XML-Datei in `Downloads` speichern. Bei einer ZIP-Lieferung zuerst über den Dateimanager entpacken und die XML samt benötigten Ressourcen beisammen lassen.
2. Im Terminal den folgenden Block ausführen. Auf die Frage nach der Quelldatei den tatsächlichen Dateinamen **inklusive .xml** eingeben (z.B. `ROJU_Tuer_27_v07.xml`).
3. Die GSM wird neben der XML erzeugt. Anders als die macOS-Schnellaktion entfernt dieser manuelle Linux-Ablauf kein Versionssuffix.

```bash
(
    cd "$HOME/Downloads" || exit 1
    CONVERTER="$(find "$HOME/ROJU-GDL/LP_XMLConverter29" -type f -iname LP_XMLConverter.exe -print -quit)"
    read -r -p "XML-Dateiname in Downloads: " name
    case "$name" in *.xml) ;; *) echo "Bitte einen .xml-Dateinamen eingeben."; exit 1 ;; esac
    src="$PWD/$name"
    dst="${src%.xml}.gsm"
    [ -f "$CONVERTER" ] && [ -s "$src" ] || { echo "Converter oder XML-Datei fehlt."; exit 1; }
    [ ! -e "$dst" ] && [ ! -L "$dst" ] || { echo "Ziel existiert bereits. Bitte zuerst sichern oder umbenennen."; exit 1; }
    wine "$CONVERTER" xml2libpart -l UTF8 "$(winepath -w "$src")" "$(winepath -w "$dst")" &&
    test -s "$dst" && ls -lh "$dst"
    rc=$?
    echo "Exit-Code: $rc"
    exit "$rc"
)
```

Exit-Code 0 und eine angezeigte, nicht leere GSM bestätigen die Dateikonvertierung, noch nicht die praktische Funktion in Archicad. Bei Fehlern die gesamte Terminalausgabe in den Projektchat kopieren. Eine eventuell teilweise erzeugte Zieldatei vor erneutem Versuch prüfen und sichern bzw. umbenennen.

### GSM → XML (bestehendes Element analysieren)

Die GSM in `Downloads` ablegen und diesen Block ausführen. Der Dateiname muss auf .gsm enden. Die separate Ausgabe mit dem Suffix `_Export.xml` schützt eine bereits vorhandene XML-Quelle.

```bash
(
    cd "$HOME/Downloads" || exit 1
    CONVERTER="$(find "$HOME/ROJU-GDL/LP_XMLConverter29" -type f -iname LP_XMLConverter.exe -print -quit)"
    read -r -p "GSM-Dateiname in Downloads: " name
    case "$name" in *.gsm) ;; *) echo "Bitte einen .gsm-Dateinamen eingeben."; exit 1 ;; esac
    src="$PWD/$name"
    dst="${src%.gsm}_Export.xml"
    [ -f "$CONVERTER" ] && [ -s "$src" ] || { echo "Converter oder GSM-Datei fehlt."; exit 1; }
    [ ! -e "$dst" ] && [ ! -L "$dst" ] || { echo "Ziel existiert bereits. Bitte zuerst sichern oder umbenennen."; exit 1; }
    wine "$CONVERTER" libpart2xml -l UTF8 -compatibility 27 "$(winepath -w "$src")" "$(winepath -w "$dst")" &&
    test -s "$dst" && ls -lh "$dst"
    rc=$?
    echo "Exit-Code: $rc"
    exit "$rc"
)
```

`-compatibility 27` betrifft nur den XML-Export. Für eine Rundlaufprüfung die exportierte XML zusammen mit der ursprünglichen XML an ChatGPT übergeben. Für Elemente mit externen Bildern sind zusätzlich die Ressourcen und gegebenenfalls die `-img`-Option zu berücksichtigen.

### Parametrische GDL-Bibliothekselemente und native Oberflächen (GSM) in Archicad laden (beide Betriebssysteme)

GDL (Geometric Description Language) bezeichnet die Programmiersprache; `.gsm` ist das übliche native Dateiformat sowohl für vollständige parametrische GDL-Objekte als auch für Oberflächen-Bibliothekselemente. `.xml` dient hier als bearbeitbare Quelle. Separate `.gdl`-Skriptdateien (z.B. `MASTER_GDL` für Attributdefinitionen) sind kein gleichwertiger Ersatz für ein vollständiges parametrisches Objekt. Sie werden bei Bedarf als spezielle Bibliotheksressourcen verwendet. Siehe [Graphisoft – Library part format](https://gdl.graphisoft.com/gdl-style-guide/library-part-format/).

Für Archicad 27 die mit dem passenden Converter erzeugten GSM-Dateien samt benötigten Ressourcen über den Bibliothekenmanager laden (z.B. eine eigene verknüpfte Bibliothek oder eingebettete Bibliothek). Bei neuen Versionen bestehende Kopien mit derselben MainGUID ersetzen, nicht doppelt laden. Bei Archicad 28/29 die jeweilige Bibliotheksumgebung und Kompatibilität berücksichtigen.

- **Fenster/Türen:** Im passenden Archicad-Werkzeug das eigene Bibliothekselement auswählen, in den Einstellungen die vorgesehenen Parameter bearbeiten und in einer Wand platzieren. Öffnungsgeometrie, Grundriss, Schnitt, Ansicht und 3D prüfen.
- **Objekte:** Im Objekt-Werkzeug das eigene Bibliothekselement auswählen und platzieren. Abmessungen, Varianten, Fangpunkte und BIM-Auswertung entsprechend dem konkreten Element kontrollieren.
- **Oberflächen:** Unter Optionen → Element-Attribute → Oberflächenmaterialien eine Oberfläche aus dem geladenen Katalog hinzufügen (Bezeichnungen variieren je nach Version). Texturressourcen, Schraffur, Materialmassstab und Rendering kontrollieren. Eine Oberflächen-GSM ist kein gewöhnliches platzierbares Objekt.

Die genaue Bedienung hängt von Subtyp und Archicad-Version ab. Die Oberflächen- und Objektfunktionen müssen nach der Konvertierung jeweils in Archicad getestet werden.

### Optional: Originalen Oberflächenkatalog beschaffen

Nur wenn Originaloberflächen als Entwicklungsreferenz benötigt werden, zusätzlich die Anleitung [Linux-Konvertierung und Oberflächenentwicklung](docs/Linux_Oberflaechen_Workflow.md) befolgen. Sie erklärt die Beschaffung des AC27-GER-Bibliotheksupdates, die Extraktion mittels 7-Zip und Dade, LCF-Entpackung und die Konvertierung des Referenzkatalogs. Für die tägliche Einzelkonvertierung ist das nicht erforderlich.

## ChatGPT-Projekt einrichten (macOS und Linux)

Diese Einrichtung ist einmalig und unabhängig vom Betriebssystem. Sie stellt sicher, dass ChatGPT bei neuen Chats innerhalb des Projekts auf die ROJU-Grundlagen zurückgreifen kann.

### 1. Neues Projekt erstellen

1. [ChatGPT im Browser öffnen](https://chatgpt.com/) und anmelden.
2. In der Seitenleiste bei **Projekte** ein neues Projekt über das Plus-Symbol erstellen.
3. Als Name z.B. **ROJU – ArchiCAD GDL- und Oberflächenentwicklung** eingeben und das Projekt öffnen.

### 2. Projektanweisung hinterlegen

1. Die heruntergeladene Datei [ROJU_GDL_Projektanweisung.md](ROJU_GDL_Projektanweisung.md) in einem Texteditor öffnen (macOS: TextEdit, Linux Mint: Texteditor).
2. Den gesamten Dateiinhalt einschliesslich der Markdown-Überschriften kopieren (Cmd+A/C unter macOS bzw. Strg+A/C unter Linux).
3. Im geöffneten ChatGPT-Projekt oben rechts das Drei-Punkte-Menü öffnen und **Projekteinstellungen** auswählen.
4. Den kopierten Text in das Feld für Projekthinweise/Anweisungen einfügen. Bestehende, nicht zu diesem Projekt gehörende Anweisungen ersetzen. Speichern.

Die Projektanweisung gehört in dieses Einstellungsfeld, nicht bloss als Dateianhang in einen einzelnen Chat. Sie bleibt bewusst kurz.

### 3. Entwicklungsrichtlinien als Projektdatei hinterlegen

Im geöffneten Projekt den Bereich für Dateien/Quellen öffnen, **Dateien hinzufügen** bzw. **Quellen hinzufügen** wählen und die Datei `ROJU_GDL_Entwicklungsrichtlinien.md` aus dem entpackten Repository hochladen. Den Namen unverändert lassen. Sie ist die verbindliche technische Grundlage.

| Datei | Wohin? | Notwendigkeit |
| --- | --- | --- |
| [ROJU_GDL_Projektanweisung.md](ROJU_GDL_Projektanweisung.md) | Text in Projekteinstellungen → Hinweise/Anweisungen kopieren | Verbindlich |
| [ROJU_GDL_Entwicklungsrichtlinien.md](ROJU_GDL_Entwicklungsrichtlinien.md) | Projektdateien / Quellen (als Markdown-Datei) | Verbindlich |
| [Linux_Oberflaechen_Workflow.md](docs/Linux_Oberflaechen_Workflow.md) | Projektdateien / Quellen | Empfohlen für Linux-Konvertierung und Oberflächenreferenzen |
| Letzte praktisch funktionierende ROJU-XML und zugehörige Ressourcen | Projektdateien oder aktueller Entwicklungs-Chat | Bei Revisionen erforderlich |
| Rechtmässig bezogene Originalreferenzen (GDL-Objekte, Fenster, Türen, Oberflächen-XML und ggf. Texturen) | Bei Bedarf im Entwicklungs-Chat bzw. Projekt | Optional für neue Entwicklungen |
| [ROJU_GDL_Konverter.sh](ROJU_GDL_Konverter.sh) | Lokal in Automator (macOS), nicht in die ChatGPT-Projektanweisung | Nur macOS-Schnellaktion |
| LP_XMLConverter, Wine, LCF- und Installationsarchive | Lokal auf dem Rechner | Nicht als ChatGPT-Projektdateien nötig |

Originaldaten und Texturen nur hochladen, wenn die Nutzungsrechte dies erlauben. Grosse Referenzarchive bei Bedarf lokal entpacken und gezielt benötigte XML-Dateien auswählen. Ein ZIP-Upload allein garantiert nicht, dass alle enthaltenen Dateien in jedem Chat automatisch lesbar sind.

### 4. Einrichtung kontrollieren

Einen neuen Chat **innerhalb des Projekts** starten und beispielsweise schreiben:

> Lies die ROJU_GDL_Entwicklungsrichtlinien.md aus den Projektdateien. Nenne mir deren Versionsnummer, die primäre Archicad-Zielversion, die beiden Entwicklungsbereiche, das gemeinsame Quell- und Zielformat sowie die erforderlichen Qualitätssicherungsstufen.

Erwartet werden die aktuelle Richtlinienversion (derzeit V1.2), Archicad 27, parametrische GDL-Objekte und native Oberflächenmaterialien, XML als Quelle und GSM als natives Zielformat für beide Bereiche sowie getrennte Angaben zu XML-/Logikprüfung, Konvertierung, GDL-Ausführung und praktischer Archicad-Prüfung. Falls die Datei nicht gelesen werden kann, ihren Namen und den Upload im Projekt kontrollieren. Diese Kontrolle ersetzt keinen Konvertierungs- oder Archicad-Test.

### 5. Mit der Entwicklung beginnen

Im Projektchat mit einem der beiden Entwicklungsbereiche beginnen:

**Beispiel GDL-Objekt:** «Entwickle eine parametrische Tür für Archicad 27 mit einstellbarer Lichtbreite, Lichthöhe, Seitenteil und optionalem Oberlicht. Verwende einen nativen Tür-Subtyp, getrennte 2D-/3D-Öffnungswinkel und geeignete Fangpunkte.» Alternativ ein Fenster, Möbel oder Sonderbauteil mit dessen Anforderungen beschreiben.

**Beispiel Oberfläche:** «Entwickle aus diesem Materialfoto eine native Oberflächen-GSM für Archicad 27. Das fotografierte Muster misst 40 × 40 cm. Berücksichtige nahtlose Texturen, Massstab, Relief und passende Cineware-Einstellungen.»

Bei Revisionen die letzte funktionierende XML beifügen. Nach Abstimmung liefert ChatGPT die vollständige versionierte XML mit GDL-Skripten und Parametern bzw. Materialdefinitionen sowie gegebenenfalls Ressourcen als Download. Lokal konvertieren, bei Fehlern Protokoll zurückmelden, anschliessend in der passenden Archicad-Version laden und praktisch prüfen.

### 6. Projektgrundlagen aktuell halten

GitHub ist die zentrale versionierte Ablage. Nach einer Aktualisierung die neuen Markdown-Dateien herunterladen. Falls die Projektanweisung geändert wurde, deren Text in den Projekteinstellungen ersetzen. Alte Richtlinien im Projekt entfernen und die neue Version unter demselben Dateinamen hochladen, damit keine widersprüchlichen Fassungen vorliegen. GitHub aktualisiert diese Projektdateien und Einstellungen nicht automatisch.

Die Anordnung der Menüs kann je nach ChatGPT-Oberfläche variieren. Offizielle Hilfe: [Projekte in ChatGPT](https://help.openai.com/de-de/articles/10169521-projects-in-chatgpt).

## Teststand

### Parametrische GDL-Objekte und macOS-Konverter
Die parametrische ROJU-Tür ist die bisherige Entwicklungsreferenz (siehe Richtlinien). Der praktische Teststand der konkreten Revision ist vor weiteren Änderungen zu klären. Der Linux-Konvertierungsweg ist prinzipiell für GDL-Objekte vorgesehen; ein vollständiger Linux-Rundlauf eines eigenen parametrischen Fenster-/Tür-/Objekt-GSM ist hier noch nicht dokumentiert.

Bash-Syntax und Dateiverarbeitung unter Linux mit einem simulierten Converter getestet: XML/GSM-Richtung, Versionssuffix, vorhandene Zieldatei sichern, Fehler trotz partieller Ausgabe, bestehende Zieldatei erhalten, Grossbuchstaben bei Dateiendungen, mehrere Dateien, Leerzeichen in Pfaden und Aufräumen der temporären Ordner. macOS-Automator, AppleScript-Dialoge und echter LP_XMLConverter wurden in dieser Umgebung nicht ausgeführt. Der erste Test sollte mit einer Kopie der zuletzt funktionierenden Tür erfolgen.

### Linux-Konverter und Oberflächen-Prototyp – 11.12.2026
Der originale AC29-Converter (Build 3000 WIN64) wurde unter Wine erfolgreich gestartet. Der AC27-Oberflächenkatalog wurde aus dem originalen GER-Bibliothekenupdate mittels Dade extrahiert, mit dem Converter entpackt und in XML überführt. Der eigene Verputz-Prototyp V0.2 wurde erfolgreich XML → GSM → XML konvertiert (Exit-Code 0). Semantischer Rundlaufvergleich, GDL-Skriptprüfung und praktischer Archicad-/Rendering-Test stehen aus. AC27-GSM-Kompatibilität des AC29-Converters ist nicht bestätigt. Originale Graphisoft-Daten und Converter werden nicht mitgeliefert. Die neuen Einsteiger-Befehlsblöcke verwenden die erprobten Converter-Aufrufe, wurden aber in dieser Fassung noch nicht als Ganzes auf einem frisch installierten Linux Mint mit Wine ausgeführt.

Offizielle Quellen:
- Apple: https://support.apple.com/de-de/guide/automator/aut73234890a/2.10/mac/15.0
- Graphisoft: https://gdl.graphisoft.com/tips-and-tricks/how-to-use-the-lp_xmlconverter-tool/
