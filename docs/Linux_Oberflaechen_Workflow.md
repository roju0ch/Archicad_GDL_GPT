# ROJU – Linux-Konvertierung und Oberflächenentwicklung

Stand: 11.12.2026 | Erprobter technischer Ablauf unter Linux Mint

## Ziel und Teststand

Native Oberflächen-GSM und GDL-Bibliothekselemente sollen auch ohne laufendes Archicad vorbereitet und konvertiert werden können. Die macOS-Finder-Schnellaktion bleibt der reguläre Weg für die versionsgerechte Auslieferung.

Am 11.12.2026 auf Linux Mint mit Wine und dem offiziellen LP_XMLConverter 29.0.0 Build 3000 WIN64 erfolgreich ausgeführt (Nutzerprotokolle):
- CookFS-Archiv des AC27-GER-Bibliothekenupdates geöffnet und Oberflächen-LCF (491'585'208 Bytes) extrahiert.
- LCF mit `extractcontainer` entpackt; Bibliothek mit `l2x -l UTF8 -compatibility 27` in XML konvertiert.
- Referenz-ZIP mit 851 XML-Dateien (27'787'931 Bytes) erstellt. Erneute XML-Analyse: 851 parsebar, 594 mit DEFINE MATERIAL und ADDITIONAL_DATA im Master-Script.
- Eigene prozedurale Testoberfläche `ROJU_Verputz_Test_v02.xml` mit `xml2libpart` in GSM und anschliessend mit `libpart2xml -compatibility 27` zurück in XML konvertiert: Exit-Code 0, GSM ca. 2.0 KiB, Rundlauf-XML ca. 3.3 KiB.

Noch offen: semantischer Vergleich der Rundlauf-XML mit der Quelle, GDL-Ausführungs-/Syntaxprüfung mit entsprechenden Prüfoptionen, echter Katalogimport in AC27/29, Cineware-/Redshift-Rendering, eigene fotografische Texturen und deren Paketierung. Die GSM-Erzeugung ist kein Nachweis einer fehlerfreien Materialauswertung. Wine ist keine hier offiziell bestätigte Graphisoft-Zielplattform.

## 1. Werkzeuge und originale Referenzdaten beschaffen

Nur rechtmässig bezogene Bibliotheken lokal analysieren; originale Graphisoft-Bibliotheken, Konverter, Texturen und Referenz-XML nicht ungeprüft weiterverteilen. Dieses Repository enthält keine solchen Originaldaten.

Offizielle Downloads:
- [AC27 Bibliotheken-Update 1 GER (Windows EXE)](https://dl.graphisoft.com/ftp/techsupport/downloads/library_updates/Archicad-27.0.0-Library-Update-1-GER.exe)
- [LP_XMLConverter 29.3000 WIN64 (ZIP)](https://github.com/GRAPHISOFT/archicad-api-devkit/releases/download/29.3000/LP_XMLConverter.WIN.29.3000.zip)

```bash
sudo apt update
sudo apt install p7zip-full python3-venv wine unzip zip wget
cd ~/Downloads
wget -c https://dl.graphisoft.com/ftp/techsupport/downloads/library_updates/Archicad-27.0.0-Library-Update-1-GER.exe
7z x Archicad-27.0.0-Library-Update-1-GER.exe -oArchicad27
python3 -m venv ~/bitrock-env
source ~/bitrock-env/bin/activate
pip install dade
```

7-Zip entpackt nur die PE-Struktur; die grosse Datei `Archicad27/[0]` enthält die Nutzdaten. Der zuvor getestete Python-BitRock-Unpacker 0.1.2 scheiterte mit `manifest recovery failed`. Innoextract wurde nicht benötigt. Dade liest das CookFS-Dateisystem direkt.

## 2. CookFS und LCF extrahieren

Für genau die oben genannte EXE (906'301'048 Bytes) liegt die CookFS-Kennung `CFS0002` bei Offset 883587376 in der extrahierten Datei [0]. Das Archivende ist Offset 883587383 (Kennung plus 7 Bytes). Diese Position ist dateispezifisch, keine allgemeine Konstante. Bei anderen Ausgaben Signatur und Archivstruktur neu ermitteln.

```bash
LC_ALL=C grep -aob 'CFS0002' 'Archicad27/[0]' | head
python - <<'PY'
from dade.bitrock.archive import InstallBuilderFile
from pathlib import Path

src = Path("Archicad27/[0]")
offset = 883587376
with src.open("rb") as f:
    f.seek(offset)
    assert f.read(7) == b"CFS0002", "CookFS-Offset passt nicht"
target = Path("Oberflaechenkatalog27.lcf")
if target.exists():
    raise SystemExit("Ziel existiert bereits; nicht überschreiben.")
with InstallBuilderFile(str(src), end_offset=offset + 7) as archive:
    names = archive.namelist
    if callable(names):
        names = names()
    print("Dateien:", len(names))
    member = "Replace/Folder6/Oberflächenmaterialienkatalog 27.lcf"
    assert member in names, "Oberflächenkatalog nicht gefunden"
    data = archive.read(member)
    assert len(data) == 491585208, "Unerwartete LCF-Grösse"
    target.write_bytes(data)
print(target, target.stat().st_size)
PY
```

Hinweis: Die Extraktion hält die LCF-Daten im Arbeitsspeicher; ausreichend RAM und freien Speicherplatz vorsehen.

## 3. Converter unter Wine starten

```bash
cd ~/Downloads
wget -c https://github.com/GRAPHISOFT/archicad-api-devkit/releases/download/29.3000/LP_XMLConverter.WIN.29.3000.zip
unzip -o LP_XMLConverter.WIN.29.3000.zip -d LP_XMLConverter29
CONVERTER="$(find "$PWD/LP_XMLConverter29" -type f -iname LP_XMLConverter.exe -print -quit)"
wine "$CONVERTER" help
wine "$CONVERTER" -version
```

Beim ersten Start kann Wine OLE-/RPC-/NTLM-Diagnosen ausgeben. Im Versuch verhinderten diese die Ausführung nicht. Bei Fehlern zunächst ohne WINEDEBUG-Unterdrückung diagnostizieren. Die DLLs im ursprünglichen Converter-Ordner belassen.

## 4. LCF entpacken und Referenz-XML erzeugen

```bash
mkdir -p Oberflaechen27 Oberflaechen27_XML
WINEDEBUG=-all wine "$CONVERTER" extractcontainer \
  "$(winepath -w "$PWD/Oberflaechenkatalog27.lcf")" \
  "$(winepath -w "$PWD/Oberflaechen27")" &&
WINEDEBUG=-all wine "$CONVERTER" l2x -l UTF8 -compatibility 27 \
  "$(winepath -w "$PWD/Oberflaechen27")" \
  "$(winepath -w "$PWD/Oberflaechen27_XML")"
echo "Exit-Code: $?"
find Oberflaechen27 -type f -iname "*.gsm" | wc -l
find Oberflaechen27_XML -type f -iname "*.xml" | wc -l
```

Für eine lokale Analyse können die XML-Dateien ohne externe Texturen separat archiviert werden:
```bash
find Oberflaechen27_XML -type f -iname "*.xml" -print |
  zip ROJU_Oberflaechen_Referenz.zip -@
```

Das XML-Archiv enthält ggf. eingebettete Vorschau-Bilder. Es ist kein vollständiges Oberflächenpaket.

## 5. Eigene Oberfläche konvertieren und Rundlauf prüfen

Die eigene vollständige XML-Datei zuerst tatsächlich lokal speichern, hier beispielhaft `ROJU_Verputz_Test_v02.xml`. Neue Testversionen nicht in einer aktiven Bibliothek neben derselben MainGUID laden.

```bash
cd ~/Downloads
CONVERTER="$(find "$PWD/LP_XMLConverter29" -type f -iname LP_XMLConverter.exe -print -quit)"
src="$PWD/ROJU_Verputz_Test_v02.xml"
gsm="$PWD/ROJU_Verputz_Test_v02.gsm"
roundtrip="$PWD/ROJU_Verputz_Test_v02_Rundlauf.xml"

if [ -f "$CONVERTER" ] && [ -s "$src" ] && [ ! -e "$gsm" ] && [ ! -e "$roundtrip" ]; then
    WINEDEBUG=-all wine "$CONVERTER" xml2libpart -l UTF8 \
      "$(winepath -w "$src")" "$(winepath -w "$gsm")" &&
    test -s "$gsm" &&
    WINEDEBUG=-all wine "$CONVERTER" libpart2xml -l UTF8 -compatibility 27 \
      "$(winepath -w "$gsm")" "$(winepath -w "$roundtrip")" &&
    test -s "$roundtrip"
    echo "Exit-Code: $?"
else
    echo "Quelle/Converter fehlt oder Ziel existiert bereits."
fi
ls -lh ROJU_Verputz_Test_v02*
```

Fehler, die im Versuch tatsächlich auftraten:
- `unable to open primary document entity`: XML fehlte im Downloads-Ordner. Erst mit `ls -lh` prüfen. ZIP-Auslieferung ist als Downloadalternative sinnvoll.
- `Error in binary section 'Picture'; Missing CData section in tag 'Picture'`: V0.1 enthielt hexadezimale Bilddaten ohne CDATA. V0.2 korrigierte Picture und Keywords anhand der Referenzstruktur. Binärsektionen mit korrektem CDATA und passenden Längenangaben ausgeben; nicht nur allgemeine XML-Wohlgeformtheit prüfen.

Rundlauf semantisch vergleichen: MainGUID, Ancestry, Materialname, Master-Script, ADDITIONAL_DATA, Shader-Verweise, Bilddaten und Ressourcenabhängigkeiten. Normalisierung von XML-Formatierung, Sektionsversionen und Metadaten ist möglich. Nicht blind einen bytegleichen Vergleich verlangen.

## 6. Versionen und weitere Prüfungen

`-compatibility 27` ist eine Option für die XML-Ausgabe von libpart2xml/l2x. Sie garantiert keine AC27-Kompatibilität einer mit AC29 geschriebenen GSM. Für definitive AC27-Auslieferung den AC27-Converter verwenden.

Die Hilfe des AC29-Converters nennt ausserdem `convchecklibrary`, `-reportlevel`, `-interpret`, `-checkall` und weitere Prüfoptionen. Diese wurden hier noch nicht praktisch ausgeführt; passende Subtyp-/Makrobibliotheken und Protokollauswertung sind erforderlich. Die macOS-Schnellaktion ist von diesem Linux-CLI-Workflow unabhängig.

## Quellen

- [Graphisoft – LP_XMLConverter](https://gdl.graphisoft.com/tips-and-tricks/how-to-use-the-lp_xmlconverter-tool/)
- [Graphisoft – eigene Oberflächenkataloge](https://gdl.graphisoft.com/tips-and-tricks/how-to-create-a-custom-surface-catalog/)
- [Graphisoft – Materialdefinitionen](https://gdl.graphisoft.com/reference-guide/inline-attribute-definition/)
- [Graphisoft – Surfaces / Cineware-Parameter](https://gdl.graphisoft.com/gdl_other_docs/surfaces/)
- [Dade auf PyPI](https://pypi.org/project/dade/)
- [BitRock-Unpacker (im konkreten Versuch nicht erfolgreich)](https://github.com/vpetrigo/bitrock-unpacker)
