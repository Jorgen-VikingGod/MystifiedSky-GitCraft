diff-unstaged = Nicht vorgemerkt
diff-staged = Vorgemerkt
diff-working-folder = Arbeitsordner
diff-copy-previous-path = Vorherigen Pfad kopieren
diff-previous-path = Vorheriger Pfad
diff-copy-current-path = Kopieren des aktuellen Pfads
diff-current-path = Aktueller Pfad
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB

diff-size-bytes =
    { $count ->
        [one] { $count } Byte
       *[other] { $count } Bytes
    }

diff-cached-locally = Lokal zwischengespeichert
diff-download-required = Download erforderlich
diff-git-lfs-status-unavailable = Git LFS Status nicht verfügbar
diff-git-lfs-object = Git LFS-Objekt
diff-object = Objekt { $oid }
diff-object-2 = Objekt { $old } → { $oid }
diff-install-or-enable-git-lfs-to = Installieren oder aktivieren Sie Git LFS, um das gespeicherte Objekt wiederherzustellen.
diff-the-working-file-contains-a-pointer = Die Arbeitsdatei enthält einen Zeiger. Laden Sie das Objekt herunter, bevor Sie es wiederherstellen.
diff-gitcraft-could-not-verify-this-pointer = GitCraft konnte diesen Pointer nicht gegen die vorgemerkten und committeten Datei überprüfen. Überprüfen Sie diese Versionen und alle Git LFS Erweiterungen.
diff-restore-the-working-file-to-replace = Stellen Sie die Arbeitsdatei wieder her, um ihren Zeiger durch den zwischengespeicherten Inhalt zu ersetzen.
diff-download-this-revisions-object-to-the = Laden Sie das Objekt dieser Revision in den lokalen Cache herunter.
diff-the-object-is-available-in-the = Das Objekt ist für diese Revision im Cache verfügbar.
diff-download-object = Objekt herunterladen
diff-restore-working-file = Arbeitsdatei wiederherstellen
diff-reveal-working-file = Arbeitsdatei anzeigen
diff-file-exceeds-the-preview-limit = Datei überschreitet die { $limit }-Vorschaugrenze
diff-binary-file = Binärdatei
diff-after = Nach
diff-before = Vor
diff-load-preview-up-to-20-mib = Vorschau laden (bis zu 20 MiB)
diff-the-file-no-longer-matches-the = Die Datei entspricht nicht mehr der Codierungsvorschau. Überprüfen Sie das Format erneut, bevor Sie speichern.
diff-encoding = Kodieren
diff-keep-current-encoding = Aktuelle Kodierung beibehalten
diff-utf-8-with-bom = UTF-8 mit BOM
diff-line-endings = Zeilenendungen
diff-keep-normal-save-behavior = Normales Speichern beibehalten
diff-convert-all-to-lf = Alle in LF konvertieren
diff-convert-all-to-crlf = Alle in CRLF konvertieren

diff-only-the-line-endings-changed =
    Nur die Zeilenenden wurden geändert. Jede Zeile wird als unverändert angezeigt.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Gemischte CRLF und LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Gemischte CRLF und LF
    }

diff-preview = Vorschau
diff-review-file-format = Dateiformat überprüfen
diff-file-format-preview-unavailable = Dateiformatvorschau nicht verfügbar

diff-file-format-summary =
    { $file }

    Repository-Decoder · { $decoder }
    Neue Editorzeilen · { $editor_endings }

    Auf der Festplatte
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } Byte
       *[other] { $original_bytes } Bytes
    }

    Nach dem Speichern
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } Byte
       *[other] { $output_bytes } Bytes
    }

diff-preview-file-format = Vorschau-Dateiformat
diff-save-reviewed-format = Bewertetes Format speichern
diff-the-editor-changed-review-the-file = Der Editor hat sich geändert. Überprüfen Sie das Dateiformat erneut.
diff-saved = Gespeichert { $name }
diff-save-this-file-as-utf-8 = Diese Datei als UTF-8 speichern?
diff-the-current-encoding-cannot-represent-every = Die aktuelle Kodierung kann nicht alle Zeichen darstellen. Die Originaldatei bleibt unverändert. Soll diese Datei in UTF-8 mit Byte-Order-Markierung konvertiert werden, um Ihren Text zu erhalten?
diff-save-as-utf-8 = Speichern als UTF-8
diff-some-bytes-could-not-be-decoded = Einige Bytes konnten nicht dekodiert werden. Wählen Sie vor dem Bearbeiten die korrekte Repository-Codierung.
diff-back-to-commit-details-esc = Zurück zu den Commit-Details (Esc)
diff-back-to-comparison-esc = Zurück zum Vergleich (Esc)
diff-back-to-working-changes-esc = Zurück zu den Änderungen (Esc)
diff-unstage-file = Datei abwählen
diff-stage-file = Datei vormerken
diff-binary = Binär
diff-previous-change = Vorherige Änderung
diff-next-change = Nächste Änderung
diff-previous-change-shortcut = Vorherige Änderung ({ $shortcut })
diff-next-change-shortcut = Nächste Änderung ({ $shortcut })
diff-diff-view = Diff-Ansicht
diff-file-view = Dateiansicht
diff-hunk-view = Hunk-Ansicht
diff-inline-view = Inline-Ansicht
diff-split-view = Split-Ansicht
diff-diff-display-settings = Diff-Anzeigeeinstellungen
diff-display = Anzeige
diff-word-wrap = Wortumbruch
diff-moved-to-line = Verschoben auf Zeile { $line }
diff-moved-from-line = Verschoben von Zeile { $line }
diff-collapse-unchanged-lines = Unveränderte Zeilen einklappen

diff-show-hidden-unchanged-lines =
    { $count ->
        [one] 1 unveränderte Zeile anzeigen
       *[other] Zeige { $count } unveränderte Zeilen
    }

diff-diff-options = Diff-Optionen
diff-whitespace = Leerzeichen
diff-show-all-whitespace-changes = Alle Änderungen an Leerzeichen anzeigen
diff-ignore-whitespace-at-line-ends = Leerzeichen an Zeilenenden ignorieren
diff-ignore-changes-in-indentation-and-spacing = Änderungen an Einzug und Abstand ignorieren
diff-ignore-all-whitespace = Alle Leerzeichen ignorieren
diff-line-matching = Zeilenabgleich
diff-algorithm-git-default = Git Standard
diff-algorithm-myers = Myers
diff-algorithm-minimal = Minimal
diff-algorithm-patience = Patience
diff-algorithm-histogram = Histogramm
diff-context-lines = Kontextzeilen
diff-reset-diff-options = Diff-Optionen zurücksetzen
diff-preview-the-markdown = Vorschau des Markdown
diff-show-the-markdown-code = Markdown-Code anzeigen
diff-find-in-file = In Datei suchen
diff-lfs-locked-by-you = LFS von Ihnen gesperrt
diff-another-user = Einen anderen Benutzer
diff-lfs-locked-by = LFS gesperrt von { $owner }
diff-could-not-verify-lfs-lock = LFS-Sperre konnte nicht verifiziert werden
diff-checking-lfs-lock = LFS-Sperre prüfen…
diff-lfs-read-only = LFS nur lesbar
diff-lock-file = Sperren Sie Datei
diff-edit-in-working-directory = Bearbeiten im Arbeitsverzeichnis
diff-edit-this-file = Diese Datei bearbeiten
diff-edit-the-working-folder-copy-of = Bearbeiten Sie die Arbeitsordner-Kopie dieser Datei
diff-save-changes = Änderungen speichern
diff-save-ctrl-s = Speichern (Ctrl+S)
diff-cancel = Abbrechen
diff-review-format = Review-Format…
diff-blame = Blame
diff-history = Verlauf
diff-open-the-current-file-in-your = Öffnen Sie die aktuelle Datei in Ihrem konfigurierten Editor
diff-open-working-copy = Öffnen der Arbeitskopie
diff-this-file-does-not-exist-in = Diese Datei existiert nicht im Arbeitsverzeichnis.
diff-loading = Laden…
diff-this-diff-exceeded-the-hunk-limit = Dieser Vergleich hat die Größenbeschränkung überschritten. Zeigt den vollständigen Vergleich mit Aktionen auf Dateiebene.
diff-find-in-modified = Suche in Modifiziert
diff-find-in-original = Suche in Original
diff-comparing = Vergleichen…
diff-loading-diff = Lade diff…
diff-no-text-changes-to-show = Es werden keine Textänderungen angezeigt.

diff-show-unchanged-lines-above =
    { $count ->
        [one] Zeige 1 weitere unveränderte Zeile oben
       *[other] Zeige { $count } weitere unveränderte Zeilen oben
    }

diff-show-unchanged-lines-below =
    { $count ->
        [one] Zeige 1 weitere unveränderte Zeile
       *[other] Zeige { $count } weitere unveränderte Zeilen
    }

diff-stage-hunk = Hunk vormerken

diff-stage-lines =
    { $count ->
        [one] { $count } Zeile vormerken
       *[other] { $count } Zeilen vormerken
    }

diff-discard-hunk = Hunk verwerfen

diff-discard-lines =
    { $count ->
        [one] { $count } Zeile verwerfen
       *[other] { $count } Zeilen verwerfen
    }

diff-stash-hunk = Hunk stashen
diff-stash-selected-lines = Ausgewählte Zeilen stashen
diff-unstage-hunk = Hunk nicht vormerken

diff-unstage-lines =
    { $count ->
        [one] { $count } Zeile nicht vormerken
       *[other] { $count } Zeilen nicht vormerken
    }

diff-stash-lines =
    { $count ->
        [one] Stash { $count } Zeile
       *[other] Stash { $count } Zeilen
    }

diff-select-all-changes-in-hunk = Alle Änderungen in Hunk auswählen
diff-clear-line-selection = Linienauswahl löschen

diff-copy-lines =
    { $count ->
        [one] { $count } Zeile kopieren
       *[other] Kopieren { $count } Zeilen
    }

diff-copy-hunk = Hunk kopieren
diff-revert-hunk-in-working-tree = Hunk im Arbeitsverzeichnis rückgängig machen

diff-revert-lines-in-working-tree =
    { $count ->
        [one] { $count } Zeile im Arbeitsverzeichnis rückgängig machen
       *[other] { $count } Zeilen im Arbeitsverzeichnis rückgängig machen
    }

diff-apply-the-inverse-of-this-hunk = Wenden Sie das Inverse dieses Stücks auf Ihr Arbeitsverzeichnis an

diff-discard-lines-confirm =
    { $count ->
        [one] { $count } Zeile verwerfen?
       *[other] { $count } Zeilen verwerfen?
    }

diff-discard-this-hunk = Dieser Hunk verwerfen?
diff-discard = Verwerfen
diff-these-changes-are-removed-from-the = Diese Änderungen werden aus dem Arbeitsordner entfernt und können mit Rückgängig wieder rückgängig gemacht werden.

diff-fold-line =
    { $action ->
        [unfold] Linie { $line } ausklappen
       *[fold] Faltenlinie { $line }
    }

diff-go-to-sticky-line = Weiter zur Linie { $line }
diff-fold-all = Alles zusammenfalten
diff-unfold-all = Alles entfalten
diff-side-by-side = Seite an Seite
diff-swipe = Schieberegler
diff-onion-skin = Zwiebelschicht
diff-difference = Differenz
diff-image-view = Bild
diff-swipe-position = Position des Schiebereglers
diff-swipe-how-to = Ziehen Sie den Schieberegler, um ihn zu bewegen, halten Sie Shift gedrückt und ziehen Sie, um zu verschieben, oder fokussieren Sie ihn und verwenden Sie die Pfeiltasten.
diff-needs-both-versions = Benötigt beide Versionen
diff-fit = Anpassen
diff-actual-size = Die tatsächliche Größe
diff-show-one-image-pixel-per-screen = Zeigen Sie ein Bildpixel pro Bildschirmpixel an
diff-linked-zoom = Verknüpftes Zoomen
diff-after-opacity = Nach Opazität
diff-drag-to-pan-both-images = Ziehen Sie, um beide Bilder zu verschieben
diff-drag-to-pan = Ziehen Sie, um zu verschieben
diff-image-sensitivity = Empfindlichkeit
diff-image-sensitivity-tip = Wie stark ein Pixel abweichen muss, um als geändert zu gelten. Niedrigere Werte sind strenger.
diff-comparing-images = Bilder werden verglichen…
diff-image-pixels-changed =
    { $count ->
        [one] { $count } Pixel geändert ({ $percent } %)
       *[other] { $count } Pixel geändert ({ $percent } %)
    }
diff-images-identical = Die Bilder sind identisch.
diff-image-different-sizes = Die Bilder haben unterschiedliche Größen; Bereiche außerhalb der Überlappung gelten als geändert.
diff-image-compared-reduced = Bei reduzierter Größe verglichen.
diff-could-not-compare-images = Diese Bilder konnten nicht verglichen werden: { $error }
diff-image-too-large = { $width } × { $height } Pixel sind zu groß, um sie darzustellen
diff-no-image = Kein Bild gefunden
diff-loading-image = Bild wird geladen…
diff-could-not-preview-this-image = Dieses Bild konnte nicht angezeigt werden
diff-json-syntax-error = JSON-Syntaxfehler. { $error }
diff-synchronize-scrolling = Scrollen synchronisieren
diff-resize-comparison-panes = Größe von Vergleichsfenstern ändern
diff-original = Original
diff-modified = Modifiziert
diff-cursor-undo = Cursor Zurück
diff-cursor-redo = Cursor Vorwärts
diff-copy-with-syntax-highlighting = Kopieren mit Syntaxhervorhebung
diff-previous = Vorherige
diff-previous-match-shift-enter = Vorheriger Treffer (Shift+Enter)
diff-next = Nächster
diff-next-match-enter = Nächstes Spiel (Enter)
diff-match-case = Übereinstimmung berücksichtigen
diff-word = Wort
diff-match-whole-word = Ganzes Wort übereinstimmen
diff-use-regular-expression = Reguläre Ausdrücke verwenden
diff-invalid-regular-expression = Ungültiger regulärer Ausdruck
diff-no-matches = Keine Übereinstimmung
diff-close-find = Schließen Finden
diff-go-to-line-hint = Zeile (1–{ $lines }) oder Zeile:Spalte
diff-enter-a-line-from-1-to = Geben Sie eine Zeile von 1 bis { $lines } ein
diff-close-go-to-line = Schließen Gehe zu Line
diff-open-a-text-file-to-go-to = Öffnen einer Textdatei, um zu einer Zeile zu wechseln
diff-replace = Ersetzen
diff-show-replacement-controls = Ersatzsteuerelemente anzeigen
diff-replace-with = Ersetzen Sie mit
diff-replace-match = Match ersetzen
diff-replace-all = Alle ersetzen
diff-the-result-would-be-larger-than = Das Ergebnis wäre größer als 8 MiB, daher wurde nichts ersetzt.
diff-copy = Kopieren
diff-select-all = Alle auswählen
diff-diff-overview = Diff Übersicht
diff-minimap = Minimap
diff-minimap-status = Links zeigen grüne Markierungen Ergänzungen, blaue Markierungen Änderungen und rote Markierungen Löschungen. Die beiden Spuren rechts zeigen zuerst vorgemerkte Änderungen und dann nicht vorgemerkte Änderungen.
diff-gutter-staged = Vorgemerkte Änderung. Rechtsklick, um den Hunk zu entstagen.
diff-gutter-unstaged = Nicht vorgemerkte Änderung. Rechtsklick für Hunk-Aktionen.
diff-gutter-hunk = Abschnitt { $number }
diff-more-unicode-characters-in-this-file = Weitere Unicode-Zeichen in dieser Datei. Zeigt die ersten 1.000 Treffer.
diff-invisible-unicode-character-u = Unsichtbares Unicode-Zeichen U+{ $code }
diff-unicode-character-u-resembles = Unicode-Zeichen U+{ $code } ähnelt { $other }
diff-unicode-character-u-resembles-u = Unicode-Zeichen U+{ $code } ähnelt U+{ $other }
diff-outline = Umriss
diff-filter-symbols = Filterdeklarationen und -überschriften
diff-outline-empty = Keine übereinstimmenden Deklarationen oder Überschriften.
diff-outline-limit = Zeige Ergebnisse von den ersten { $count } Einträgen.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = Alle Linien
diff-search-deletions = Entfernte Zeilen
diff-search-additions = Zugefügte Zeilen
diff-search-context = Unveränderte Zeilen
diff-inline-blame = Blame direkt im Code
diff-inline-blame-paused = Inline-Blame wird pausiert, solange diese Datei ungespeicherte Änderungen hat.
diff-inline-blame-stale = Blame stimmt nicht mehr mit dieser Datei überein. Aktualisieren Sie den Vergleich, um es erneut zu versuchen.
diff-json-compare = JSON-Werte vergleichen
diff-json-invalid = Beide Versionen müssen gültiges JSON enthalten. Verwenden Sie den Textdiff, um diese Änderungen zu überprüfen.
diff-json-same = Die geparsten JSON-Werte stimmen überein. Überprüfen Sie den Text-Diff auf doppelte Schlüssel und Unterschiede in der Zahlenpräzision.
diff-json-shortened = ... Öffnen Sie den Text-Diff, um die verbleibenden Änderungen zu überprüfen.

diff-json-result =
    Jeder Pfad zeigt den vorherigen Wert (-) und den neuen Wert (+).Array-Dateien verwenden Position, Duplicate-Schlüssel verwenden den letzten Wert.

    { $changes }

diff-external-update = Die Datei wurde außerhalb von GitCraft geändert oder konnte nicht überprüft werden. Prüfen Sie die Diskversion, bevor Sie speichern.
diff-copy-unsaved = Nicht gespeicherten Text kopieren
diff-reload-working = Vom Disk neu laden
diff-format-buffer = Formatieren mit externem Tool
diff-formatter-error = Formatierung fehlgeschlagen
diff-formatter-unchanged = Der Formatierer gab den gleichen Text zurück.
diff-formatter-title = Vorschau formatierter Texte
diff-formatter-review = Überprüfen Sie den formatierten Text. Die Anwendung ändert den Entwurf. Speichern Sie separat, um die Datei zu schreiben.
diff-formatter-apply = Auf Entwurf anwenden
diff-formatter-final-newline = Endgültige Zeilenumbruch vorhanden
diff-formatter-no-final-newline = Kein endgültiger Zeilenumbruch
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = Aktuelle Zeilenenden: { $details }
diff-formatter-endings-after = Formatierte Zeilenenden: { $details }
diff-ignore-blank-lines = Änderungen an leeren Zeilen ignorieren
diff-character-marks = Markieren von geänderten Zeichen innerhalb von Wörtern
diff-recovery-found = GitCraft hat einen nicht gespeicherten Entwurf für diese Datei gefunden, der durch Wiederherstellen unverändert auf der Festplatte bleibt.
diff-recovery-restore = Entwurf wiederherstellen
diff-recovery-remove = Gespeicherten Entwurf löschen
diff-recovery-unavailable = Entwurfs-Backup nicht verfügbar. Ein anderes Fenster bearbeitet diese Datei, oder das Backup konnte nicht geschrieben werden.
diff-recovery-conflict = Die Datei auf der Festplatte wurde geändert. Kopieren Sie den untenstehenden Text, bevor Sie diesen Entwurf schließen. GitCraft behält die Festplattenversion.
diff-recovery-loading = Nach einem nicht gespeicherten Entwurf suchen…
diff-recovery-cleanup = GitCraft konnte das Backup nicht entfernen. Öffnen Sie die Datei, um den gespeicherten Entwurf zu überprüfen, oder versuchen Sie, sie erneut zu löschen.
diff-recovery-retry = Entwurf-Backup erneut versuchen
diff-structure-title = Strukturänderungen im Jahr { $file }
diff-structure-limit = Vergleichen Sie Dateien bis zu 1 MiB pro Version.
diff-compare-toml = TOML-Werte vergleichen
diff-compare-json-lines = JSON-Zeilen vergleichen
diff-compare-blocks = Deklarationen vergleichen
diff-json-lines-invalid = Jede Zeile in beiden Dateien muss einen JSON-Wert enthalten.

diff-json-lines-result =
    Die erste Pfadnummer ist der Datensatzindex, beginnend bei Null. Vorherige Werte verwenden - und neue Werte verwendungen +. Duplikate Schlüssel verwenden den letzten Wert.

    { $changes }

diff-toml-limit = Es gibt zu viele TOML-Einträge oder deren Pfade sind zu lang, verwenden Sie stattdessen den Text-Diff.
diff-toml-invalid = Beide Versionen müssen gültiges TOML enthalten.
diff-toml-same = Die analysierten TOML-Werte stimmen überein. Kommentare und Schlüsselreihenfolge werden ignoriert.

diff-toml-result =
    Jeder Pfad zeigt den vorherigen Wert (-) und den neuen Wert (+) an, wobei die Array-Indizes bei Null beginnen.

    { $changes }

diff-structure-source-limit = Vergleichen Sie bis zu 20000 Zeilen pro Version mit maximal 2000 Bytes pro Zeile.
diff-structure-no-blocks = Es wurden keine benannten Blöcke erkannt. Überprüfen Sie den Textdiff.
diff-structure-order = Die Reihenfolge der Erklärungen wurde geändert.
diff-structure-other = Text oder Layout außerhalb der erkannten Blöcke geändert.
diff-structure-same-blocks = Die erkannten Deklarationen stimmen überein. Überprüfen Sie den Textdiff für Details.

diff-structure-blocks =
    Vorherige (-) und neue (+) Zeilenbereiche für geänderte Deklarationen. Diese Zusammenfassung erkennt benannte Blöcke mit einer öffnenden Klammer in der Deklarationszeile und vergleicht ihren Text einschließlich Formatierung.

    { $changes }

diff-hunk-only-line-endings =
    Nur die Zeilenenden wurden geändert.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Gemischte CRLF und LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Gemischte CRLF und LF
    }
