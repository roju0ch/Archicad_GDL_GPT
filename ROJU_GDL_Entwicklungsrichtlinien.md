# ROJU – GDL-Entwicklungsrichtlinien
Stand: 11.12.2026 | Version 1.2 | Projekt «ArchiCAD 27 GDL erstellung»

## Zweck und Arbeitsweise
Diese Datei als dauerhafte Projektgrundlage für die KI-gestützte Entwicklung eigener ArchiCAD-Bibliothekselemente und nativer Oberflächen-GSM verwenden. Sie ist keine installierte ChatGPT-Skill-Erweiterung und gewährt keinen Zugriff auf lokale Programme.
- In Schweizer Hochdeutsch kommunizieren, Masse intern in Metern, Winkel in Grad.
- Anforderungen zunächst besprechen; bei ausdrücklich gewünschter Diskussion Code erst nach Freigabe ändern.
- Bei Revisionen immer die letzte tatsächlich funktionierende XML-Datei lesen. Aktuelle Basis der Tür: `ROJU_Tuer_27_v07.xml` (letzte bereitgestellte Version; praktischen Teststand abfragen, wenn nicht bekannt).
- Vorhandene Funktionen beibehalten, Änderungen auf den vereinbarten Umfang beschränken. XML vollständig ausgeben, nicht nur Codefragmente. Versionierte Quelldateien `_v08`, `_v09` usw. verwenden.
- Keine unnötigen externen Makros oder Abhängigkeiten. Neue Objekte erhalten eine neue MainGUID; Revisionen desselben Objekts behalten die MainGUID. Keine zwei Revisionen mit derselben MainGUID gleichzeitig laden.
- Tatsächlich durchgeführte Prüfungen und verbleibende Unsicherheiten klar unterscheiden; keine ArchiCAD-Kompilierung oder Modellprüfung behaupten, wenn nur XML und Rechenlogik geprüft wurden.

## Pflege der Projektgrundlagen
- Die kompakte `ROJU_GDL_Projektanweisung.md` enthält Rolle, Zielsetzung und verbindliche Grundregeln. Technische Detailregeln werden in dieser Datei gepflegt; Installations- und Konvertierungsanleitungen in separaten Workflow-Dokumenten.
- Zentrale versionierte Ablage: https://github.com/roju0ch/Archicad_GDL_GPT. In den ChatGPT-Projektdateien die jeweils gültige Fassung dieser Richtlinien hinterlegen. Änderungen am Repository aktualisieren die Projektdateien und Projekteinstellungen nicht automatisch.
- Neue Erkenntnisse und getestete Verfahren hier oder im passenden Workflow-Dokument dokumentieren; offene Prüfungen ausdrücklich kennzeichnen. Die Projektanweisung nur bei Änderungen der Grundregeln aktualisieren.
- Bei technischen Unklarheiten die offizielle Graphisoft-GDL-Dokumentation konsultieren. Verbesserungen vorschlagen, den vereinbarten Funktionsumfang nicht eigenmächtig verändern.

## Allgemeine Parametrik und Qualitätssicherung
- Parameterabhängigkeiten eindeutig und widerspruchsfrei gestalten. Abgeleitete Parameter gegen manuelle Eingaben sperren. Bestehende Parameterbezeichnungen, Objektidentität und Fangpunkt-IDs bei Revisionen möglichst erhalten.
- Vor jeder Auslieferung XML-Struktur und GDL-Syntax anhand der offiziellen Dokumentation prüfen, Parameterabhängigkeiten und Grenzfälle rechnerisch kontrollieren und geometrische Widersprüche, negative Abmessungen sowie ungültige Konfigurationen ausschliessen.
- Auswirkungen auf Grundriss, Schnitt, Ansicht, 3D und Auswertung berücksichtigen, soweit für das jeweilige Element relevant. Ausgeführte Prüfungen und Ergebnisse dokumentieren; tatsächliche GDL-Ausführung und praktische Modellprüfung nicht mit statischer Prüfung gleichsetzen.
- Vollständige, direkt konvertierbare, versionierte XML-Dateien mit benötigten Ressourcen und direktem Downloadlink bereitstellen; keine blossen GDL-Codefragmente als Endprodukt. Originalreferenzen lokal halten und nur mit geklärten Nutzungsrechten veröffentlichen.

## Tür: Geometrie und Parametrik
- Eigenständiges Tür-Bibliothekselement mit korrektem Tür-Subtyp und Wandöffnung. Rahmen, Mittelpfosten, Kämpfer und feste Profile als zusammenhängenden, flächenbündigen Körper ohne sichtbare Profilstösse modellieren; Flügel separat und beweglich. Aussparungen für Verglasungen geometrisch korrekt erzeugen.
- Seitenteil links/rechts/ohne und Oberlicht ein/aus unabhängig von Bandung und Öffnungsseite. Band am Aussenrahmen oder Mittelpfosten. Spiegelung und Öffnungsrichtung in der Zielversion prüfen.
- Native Baustoffparameter statt bloss Oberflächen. Baustoffabhängige Schnittschraffuren und Stifte auch bei symbolischem Grundriss beachten. Attribute sind projektabhängig, daher keine bestimmten Indexwerte als allgemein gültig annehmen.
- **Lichtmass ist im ROJU-Objekt das reine Rahmeninnenmass:** Breite zwischen den Rahmeninnenkanten, Höhe von OK Schwelle (ohne Schwelle OK fertig Boden, sofern entsprechend eingebaut) bis UK oberes Profil/Kämpfer. Kein Abzug für Flügeleinstand, Drücker, Luftspalt oder Flügeldicke. Dieses nominelle Mass nicht mit einem normativ erforderlichen effektiven freien Durchgang verwechseln. Bedeutung nativer Auswertungsparameter (z.B. `ac_egress_width`) vor einer normativen Verwendung separat verifizieren.
- Lichtbreite und Lichthöhe immer als Eingabe verfügbar. Ohne Seitenteil/Oberlicht folgt die jeweilige Gesamtbreite/-höhe aus Lichtmass und Rahmen. Bei vorhandener Festverglasung: zwei Bemassungsmodi (Lichtmass + Festfeld oder Gesamtmass + Lichtmass). Jeweils nur unabhängige Grössen editierbar; abhängige Werte sperren. Breite und Höhe unabhängig lösen.
- Einfaches Beispiel ohne Seitenteil/Oberlicht/Schwelle, einheitliches Profil f = 0.05 m: A = Lichtbreite + 2*f; B = Lichthöhe + f. Mit Schwelle deren tatsächliche Höhe zusätzlich berücksichtigen. Bei Seitenteil einen Mittelpfosten, bei Oberlicht einen Kämpfer und das jeweilige lichte Glasfeld berücksichtigen. Flügelbreite = lichte Rahmenbreite minus zwei seitliche Luftspalte; Flügelhöhe = lichte Rahmenhöhe minus oberen und unteren Luftspalt.
- Eine gemeinsame Massberechnung für Master-, Parameter-, 2D- und 3D-Script; keine konkurrierenden Berechnungsrichtungen. Abgeleitete Parameter konsistent zurückschreiben und sperren. Grenzwerte, Moduswechsel und wiederholte Ausführung ohne ungewollte Massdrift prüfen. Unmögliche Eingaben nachvollziehbar behandeln, keine negativen Glas- oder Profilabmessungen.
- Umlaufender Luftspalt sowie separater unterer Luftspalt, Griffhöhe ab OK Schwelle, Flügeleinfassung seitlich/oben/unten unabhängig einstellbar. Die Verglasung folgt dem verbleibenden Innenmass. 2D- und 3D-Öffnungswinkel getrennt.

## Grundriss, Schnitte, Ansichten und 3D
- Grundriss: Türblatt nur symbolisch als einfache Volllinie mit optionalem Öffnungsbogen; keine Darstellung der Blattdicke. Festfeld mit Ansichtslinien des unteren Rahmenprofils. Wandöffnung mit nativen Wandkonturen (`AC_WallContours` nach Dokumentation prüfen) in Wandlinienstärke.
- Null Wandanschlagsabstand soll mit der vorgesehenen Wandoberfläche bündig sein. Referenzebene, Spiegelung und Rahmenversatz in 2D/3D gemeinsam kontrollieren; Wandkernbezug von Wandoberflächenbezug unterscheiden.
- Passive Fang- und Bemassungspunkte an Rahmeninnen/-aussenkanten, Profilbreite/-tiefe, Flügelkanten, Glasfeldern, Lichtöffnung, Schwelle, Mittelpfosten, Kämpfer und Wandöffnung. Stabile IDs für gleichbleibende Bezugspunkte; IDs nicht für andere Punkte wiederverwenden. Fanglinien an sinnvollen Kanten. Assoziative Bemassung praktisch prüfen, insbesondere im Schnitt/Ansicht.
- Keine eigenen aktiven Ziehpunkte zur Grössenänderung: in V0.5 aufgrund unzuverlässiger Bedienung bewusst entfernt. Massänderungen über eindeutige Einstellungsparameter.

## XML, Versionswechsel und Auslieferung
- ArchiCAD 27 ist die aktuelle Mindest-Zielversion, bis ein Versionswechsel ausdrücklich vereinbart ist. XML-Struktur an der funktionierenden V0.7 oder einem mit dem jeweiligen LP_XMLConverter exportierten Original-Template orientieren. CDATA für Parameterbeschreibungen und Skripte korrekt erhalten; XML-Escaping und GDL-Syntax getrennt prüfen.
- GSM mit der lokal installierten offiziellen `LP_XMLConverter`-Version erzeugen: `xml2libpart QUELLE.xml ZIEL.gsm`; umgekehrt `libpart2xml QUELLE.gsm ZIEL.xml`. Die Finder-Schnellaktion übernimmt diese Aufrufe, keine Cloud- oder KI-Anbindung.
- Bei mehreren ArchiCAD-Versionen passende Zielversion auswählen; nicht automatisch den neuesten Converter für AC27 verwenden. AC28/29 Global Library und neue Formate ändern nicht automatisch die Kompatibilität eines individuellen GDL-Objekts. Beim Wechsel: Kopie in Zielversion laden, Parameter, Subtyp, Attribute, Wandloch, 2D/3D und Auswertungen prüfen; keine ungetestete Abwärtskompatibilität versprechen.
- Vor Überschreiben GSM sichern; Backup nicht in einen aktiven Bibliotheksordner legen. XML-Quellversionen aufbewahren; bestehende Projekte nach einem Update auf Massen, Attribute, fehlende Makros und Bemassungsbezüge prüfen.

## Mindesttest je Revision
1. XML parsebar; Parameterliste, GUID, CDATA, Skriptabschnitte und Subtyp kontrollieren.
2. Rechnerische Geometrie: beide Bemassungsmodi, mit/ohne Seitenteil und Oberlicht, beide Bandpositionen, Schwelle, verglaster/voller Flügel, Profil- und Luftspaltgrenzen, wiederholte Berechnung, Moduswechsel.
3. Lokale Konvertierung: Exit-Code, Ausgabe und Protokoll kontrollieren. Eine erfolgreich erzeugte GSM ist noch kein Nachweis für fehlerfreie GDL-Ausführung.
4. In ArchiCAD: Skriptprüfung, Vorschau, tatsächliche Wandplatzierung, Grundriss, Schnitt, Ansicht, 3D, Baustoffe, Lichtmass, Spiegelung, 2D-/3D-Winkel und passive assoziative Bemassungen. Bei Fehlern genaue Meldung und Screenshot an ChatGPT übergeben.
5. Erst nach erfolgreicher praktischer Prüfung Revision als funktionierend kennzeichnen.

## Native Oberflächenentwicklung (GSM)

- Ziel ist ein eigenständiger ROJU-Oberflächenkatalog mit nativen Oberflächen-GSM statt ausschliesslich Attribut-XML. AC27 bleibt primär, AC29 und Redshift sind gesondert zu prüfen.
- Referenzbasis: originale, lokal konvertierte AC27-Oberflächen. Am 11.12.2026 wurden 851 XML-Dateien auf Wohlgeformtheit geprüft; 594 enthalten DEFINE MATERIAL und ADDITIONAL_DATA im Master-Script. Oberflächen-Ancestry aus einem passenden Original-Template übernehmen, MainGUID für jede neue unabhängige Oberfläche neu erzeugen.
- Rendering-Parameter liegen in den Materialdefinitionen (`Script_1D`, `DEFINE MATERIAL ... ADDITIONAL_DATA`). Beispielgruppen: `C4D_ChCol_*`, `C4D_ChSize_*`, `C4D_ChBum_*`, `C4D_ChNor_*`, `C4D_ChDis_*`, `C4D_RLROS_*`, `C4D_RLFresnel_*`, `C4D_ShImage_*`. Indexierte Shader- und Reflexionsebenen konsistent verknüpfen. Datentyp, Einheit, Wertebereich und unterstützte Shader anhand der offiziellen Dokumentation und konkreter Referenzen prüfen; nicht alle Schlüssel sind abschliessend dokumentiert.
- Prozedurale Materialien (z.B. Verputz) und fotografische Materialien (z.B. Holz, Naturstein) sowie Mischformen vorsehen. Bei Fotos reale Referenzabmessungen erfragen, Perspektive und Beleuchtung korrigieren, nahtlose Texturen erzeugen. Albedo, Bump, Normal, Displacement, Roughness, Reflexion und Alpha nur nach Materialbedarf; aus einem Foto abgeleitete physikalische Werte als Schätzungen kennzeichnen.
- Normales 3D-Fenster, Cineware, vektorielle Oberflächenschraffuren und Texturmassstab getrennt berücksichtigen. Oberflächen sind keine Baustoffattribute. Namenskonvention ROJU, eindeutige Texturnamen und Schraffurnamen. `DEFINE TEXTURE`, `FILE_DEPENDENCE` und Shader-Bildreferenzen aufeinander abstimmen. Vorschau-Picture ist nicht die Materialtextur.
- Externe Texturen mit ausliefern; bei mehreren Ressourcen Ordner oder LCF anstreben. Einbettung erst nach Nachweis behaupten. Keine ungeklärten Abhängigkeiten zu Standardkatalogen. Nutzungsrechte und Attribution prüfen; keine Originalbibliotheken ungeprüft weiterverteilen.
- Binärsektionen wie Picture und Keywords gemäss Originalstruktur mit CDATA kapseln, Längen und Bilddaten prüfen. V0.1 scheiterte an fehlendem CDATA in Picture; V0.2 korrigierte beide Sektionen.
- Vollständige versionierte XML (bei Bedarf ZIP mit Ressourcen) liefern. Teststatus: `ROJU_Verputz_Test_v02` wurde unter Linux/Wine mit LP_XMLConverter 29 erfolgreich XML→GSM→XML konvertiert. Semantischer Rundlaufvergleich, Skriptprüfung und tatsächlicher AC27/29-Katalogimport/Rendering stehen aus. V0.2 ist konvertierbar, aber nicht für den produktiven Einsatz freigegeben.
- Mindestprüfung: XML, GUID, Ancestry, CDATA, Shader-Referenzen, plausible Materialwerte, vorhandene Texturen/Schraffuren, semantischer Rundlauf. Danach in Zielversion Import, Bibliotheksbericht, 3D, Ansichten, Massstab, Cineware und ggf. Redshift mit/ohne Standardkatalog praktisch prüfen.

## Linux-Konvertierungsworkflow

- Linux Mint + Wine + offizieller LP_XMLConverter 29.0.0 Build 3000 WIN64: Programmstart, LCF-Extraktion, GSM→XML und experimenteller XML→GSM→XML-Rundlauf sind am 11.12.2026 durch Nutzerprotokolle bestätigt.
- Reproduzierbare Installation, Originalkatalog-Beschaffung mittels Dade/CookFS, Downloadlinks, Konvertierungsbefehle und Fehlerbehebung: [Linux- und Oberflächenworkflow](docs/Linux_Oberflaechen_Workflow.md).
- Der Kompatibilitätsparameter 27 betrifft die XML-Ausgabe und ist keine Garantie für AC27-GSM. Für verbindliche AC27-Auslieferung weiterhin AC27-Converter verwenden. Wine ist keine hier bestätigte offizielle Zielplattform.
- GDL-Prüfoptionen sind verfügbar, aber noch nicht erprobt. Erfolgreiche Konvertierung, semantischer Rundlauf, GDL-Ausführung und praktische Archicad-Prüfung getrennt protokollieren. ChatGPT erhält durch diesen Workflow keinen direkten Zugriff auf lokale Programme.

## Offizielle Referenzen
- GDL Center: https://gdl.graphisoft.com/
- LP_XMLConverter: https://gdl.graphisoft.com/tips-and-tricks/how-to-use-the-lp_xmlconverter-tool/
- Bibliothekselement-Format: https://gdl.graphisoft.com/gdl-style-guide/library-part-format/
- AC29 GDL-Änderungen: https://gdl.graphisoft.com/new-features-guide/new-gdl-features-in-archicad-29/
- Bibliothekspakete ab AC28: https://gdl.graphisoft.com/tips-and-tricks/library-file-format-changes-for-library-packages/
- Eigene Oberflächenkataloge: https://gdl.graphisoft.com/tips-and-tricks/how-to-create-a-custom-surface-catalog/
- Cineware-Parameter: https://gdl.graphisoft.com/gdl_other_docs/surfaces/
