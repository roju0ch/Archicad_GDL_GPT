#!/bin/bash
# ROJU GDL – Finder-Schnellaktion, macOS / Bash 3.2+
# Automator: Dateien oder Ordner, Finder, /bin/bash, Eingabe als Argumente.
# Bei XML -> GSM Versionssuffix _v07 usw. entfernen (1 = ja, 0 = nein).
STRIP_VERSION_SUFFIX=1
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
umask 077

state="$HOME/Library/Application Support/ROJU GDL"
# Die Umgebungseinstellungen sind optional, z.B. für einen lokalen Test.
state="${ROJU_GDL_STATE_DIR:-$state}"
notify() {
    if [[ "${ROJU_NO_GUI:-0}" == 1 ]]; then printf '%s\n' "$1"; return; fi
    /usr/bin/osascript - "$1" <<'APPLESCRIPT' >/dev/null 2>&1
on run argv
    display dialog (item 1 of argv) with title "ROJU GDL-Konverter" buttons {"OK"} default button "OK"
end run
APPLESCRIPT
}
copy_log() {
    if [[ "${ROJU_NO_GUI:-0}" != 1 ]]; then /usr/bin/pbcopy < "$log"; fi
}
if [[ $# -eq 0 ]]; then notify 'Bitte zuerst eine XML- oder GSM-Datei im Finder auswählen.'; exit 1; fi
if ! /bin/mkdir -p "$state/Protokolle" "$state/Sicherungen"; then notify 'Protokoll- und Sicherungsordner konnten nicht erstellt werden.'; exit 1; fi
log=$(/usr/bin/mktemp "$state/Protokolle/Konvertierung-$(/bin/date +%Y%m%d-%H%M%S)-XXXXXX") || exit 1
printf 'ROJU GDL | %s\n' "$(/bin/date)" > "$log"
fail() { printf '%s\n' "$1" >> "$log"; copy_log; notify "$1
Protokoll: $log"; exit 1; }

# Find Graphisoft's official executable. Do not search inside other app bundles.
candidates=()
add_candidate() {
    local p="$1" old
    [[ -f "$p" && -x "$p" ]] || return 0
    for old in "${candidates[@]}"; do [[ "$old" == "$p" ]] && return 0; done
    candidates+=("$p")
}
if [[ -n "${ROJU_CONVERTER:-}" ]]; then
    add_candidate "$ROJU_CONVERTER"
else
    # Standardinstallation, einschliesslich des bereits bestätigten AC27-Pfads.
    for p in /Applications/GRAPHISOFT/*/*.app/Contents/MacOS/LP_XMLConverter.app/Contents/MacOS/LP_XMLConverter \
             /Applications/*.app/Contents/MacOS/LP_XMLConverter.app/Contents/MacOS/LP_XMLConverter \
             "$HOME"/Applications/GRAPHISOFT/*/*.app/Contents/MacOS/LP_XMLConverter.app/Contents/MacOS/LP_XMLConverter \
             "$HOME"/Applications/*.app/Contents/MacOS/LP_XMLConverter.app/Contents/MacOS/LP_XMLConverter; do
        add_candidate "$p"
    done
    # Fallback für abweichende Installationsordner innerhalb von /Applications.
    if [[ ${#candidates[@]} -eq 0 ]]; then
        while IFS= read -r -d '' p; do add_candidate "$p"; done < <(/usr/bin/find /Applications "$HOME/Applications" -type f -name LP_XMLConverter -path '*/LP_XMLConverter.app/Contents/MacOS/LP_XMLConverter' -print0 2>/dev/null)
    fi
fi
[[ ${#candidates[@]} -gt 0 ]] || fail 'Kein ausführbarer LP_XMLConverter gefunden. Prüfe die ArchiCAD-Installation.'
if [[ ${#candidates[@]} -eq 1 ]]; then
    converter="${candidates[0]}"
else
    # Nie stillschweigend die neueste Version verwenden.
    converter=$(/usr/bin/osascript - "${candidates[@]}" <<'APPLESCRIPT'
on run argv
    set picked to choose from list argv with title "ROJU GDL-Konverter" with prompt "Welchen ArchiCAD-Converter möchtest du verwenden?" default items {item 1 of argv} OK button name "Konvertieren" cancel button name "Abbrechen"
    if picked is false then return ""
    return item 1 of picked
end run
APPLESCRIPT
) || fail 'Die Converter-Auswahl konnte nicht geöffnet werden.'
    if [[ -z "$converter" ]]; then printf 'Abgebrochen.\n' >> "$log"; exit 0; fi
fi
# Use the same working directory as when starting the converter manually.
run_converter() { (cd "$(/usr/bin/dirname "$converter")" && "$converter" "$@"); }
printf 'Converter: %s\n' "$converter" >> "$log"
if ! run_converter -version >> "$log" 2>&1; then fail 'Der ausgewählte Converter lässt sich nicht ausführen. Prüfe die Installation.'; fi

ok=0; bad=0; skipped=0; backup_count=0; tmpdir=''
cleanup() { [[ -z "$tmpdir" ]] || /bin/rm -rf -- "$tmpdir"; }
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
for src in "$@"; do
    printf '\nQuelle: %s\n' "$src" >> "$log"
    if [[ ! -f "$src" || ! -r "$src" ]]; then printf 'Übersprungen: keine lesbare Datei.\n' >> "$log"; ((skipped++)); continue; fi
    # Finder liefert absolute Pfade; auch relative CLI-Argumente zulassen.
    [[ "$src" == /* ]] || src="$PWD/$src"
    dir=$(/usr/bin/dirname "$src")
    name=$(/usr/bin/basename "$src")
    ext="${name##*.}"; stem="${name%.*}"
    case "$ext" in
        [xX][mM][lL])
            cmd=xml2libpart; out_ext=gsm
            if [[ "$STRIP_VERSION_SUFFIX" == 1 && "$stem" =~ ^(.+)_v[0-9]+$ ]]; then stem="${BASH_REMATCH[1]}"; fi
            ;;
        [gG][sS][mM]) cmd=libpart2xml; out_ext=xml ;;
        *) printf 'Übersprungen: nur XML und GSM werden unterstützt.\n' >> "$log"; ((skipped++)); continue ;;
    esac
    target="$dir/$stem.$out_ext"
    printf 'Ziel: %s\n' "$target" >> "$log"
    if [[ -L "$target" || ( -e "$target" && ! -f "$target" ) ]]; then printf 'FEHLER: Ziel ist keine reguläre Datei oder ist ein symbolischer Link.\n' >> "$log"; ((bad++)); continue; fi
    # Staging im gleichen Dateisystem; niemals direkt die bestehende Datei konvertieren.
    tmpdir=$(/usr/bin/mktemp -d "$dir/.roju-gdl-XXXXXX") || { printf 'FEHLER: Kein Schreibzugriff auf Zielordner.\n' >> "$log"; ((bad++)); tmpdir=''; continue; }
    temp="$tmpdir/$stem.$out_ext"
    if run_converter "$cmd" "$src" "$temp" >> "$log" 2>&1 && [[ -s "$temp" ]]; then
        # Erst nach erfolgreicher Konvertierung sichern und ersetzen.
        if [[ -L "$target" || ( -e "$target" && ! -f "$target" ) ]]; then
            printf 'FEHLER: Ziel hat sich während der Konvertierung geändert.\n' >> "$log"; ((bad++)); cleanup; tmpdir=''; continue
        fi
        if [[ -e "$target" ]]; then
            bdir=$(/usr/bin/mktemp -d "$state/Sicherungen/$(/bin/date +%Y%m%d-%H%M%S)-XXXXXX")
            if [[ -z "$bdir" ]] || ! /bin/cp -p "$target" "$bdir/"; then printf 'FEHLER: Sicherung fehlgeschlagen. Original bleibt erhalten.\n' >> "$log"; ((bad++)); cleanup; tmpdir=''; continue; fi
            printf 'Sicherung: %s\n' "$bdir/$stem.$out_ext" >> "$log"; ((backup_count++))
        fi
        if /bin/mv -f "$temp" "$target"; then printf 'OK: %s\n' "$target" >> "$log"; ((ok++)); else printf 'FEHLER: Ziel konnte nicht ersetzt werden.\n' >> "$log"; ((bad++)); fi
    else
        printf 'FEHLER: Converter meldet Fehler oder liefert keine Datei. Bestehendes Ziel bleibt erhalten.\n' >> "$log"; ((bad++))
    fi
    cleanup; tmpdir=''
done
summary="Erfolgreich: $ok | Fehler: $bad | Übersprungen: $skipped
Sicherungen: $backup_count
Ausgabe: im jeweiligen Quellordner."
printf '\n%s\n' "$summary" >> "$log"
if [[ $bad -gt 0 || $skipped -gt 0 ]]; then
    copy_log
    notify "$summary
Fehlerprotokoll wurde (im Finder-Modus) in die Zwischenablage kopiert.
Protokoll: $log"
    exit 1
fi
notify "$summary
Protokoll: $log"
