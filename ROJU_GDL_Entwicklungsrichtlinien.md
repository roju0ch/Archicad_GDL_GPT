# ROJU – GDL-Entwicklungsrichtlinien
Stand: 09.12.2026 | Version 1.0 | Projekt «ArchiCAD 27 GDL erstellung»

## Zweck und Arbeitsweise
Diese Datei als dauerhafte Projektgrundlage für die KI-gestützte Entwicklung eigener ArchiCAD-Bibliothekselemente verwenden. Sie ist keine installierte ChatGPT-Skill-Erweiterung und gewährt keinen Zugriff auf lokale Programme.
- In Schweizer Hochdeutsch kommunizieren, Masse intern in Metern, Winkel in Grad.
- Anforderungen zunächst besprechen; bei ausdrücklich gewünschter Diskussion Code erst nach Freigabe ändern.
- Bei Revisionen immer die letzte tatsächlich funktionierende XML-Datei lesen. Aktuelle Basis der Tür: `ROJU_Tuer_27_v07.xml` (letzte bereitgestellte Version; praktischen Teststand abfragen, wenn nicht bekannt).
- Vorhandene Funktionen beibehalten, Änderungen auf den vereinbarten Umfang beschränken. XML vollständig ausgeben, nicht nur Codefragmente. Versionierte Quelldateien `_v08`, `_v09` usw. verwenden.
- Keine unnötigen externen Makros oder Abhängigkeiten. Neue Objekte erhalten eine neue MainGUID; Revisionen desselben Objekts behalten die MainGUID. Keine zwei Revisionen mit derselben MainGUID gleichzeitig laden.
- Tatsächlich durchgeführte Prüfungen und verbleibende Unsicherheiten klar unterscheiden; keine ArchiCAD-Kompilierung oder Modellprüfung behaupten, wenn nur XML und Rechenlogik geprüft wurden.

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

## Offizielle Referenzen
- GDL Center: https://gdl.graphisoft.com/
- LP_XMLConverter: https://gdl.graphisoft.com/tips-and-tricks/how-to-use-the-lp_xmlconverter-tool/
- Bibliothekselement-Format: https://gdl.graphisoft.com/gdl-style-guide/library-part-format/
- AC29 GDL-Änderungen: https://gdl.graphisoft.com/new-features-guide/new-gdl-features-in-archicad-29/
- Bibliothekspakete ab AC28: https://gdl.graphisoft.com/tips-and-tricks/library-file-format-changes-for-library-packages/
