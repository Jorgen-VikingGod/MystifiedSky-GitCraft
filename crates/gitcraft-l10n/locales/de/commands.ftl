commands-select-a-commit-before-creating-a = Wählen Sie einen Commit aus, bevor Sie ein Tag erstellen.
commands-git-signs-all-tags = Git signiert alle Tags
commands-git-signs-annotated-tags = Git signiert kommentierte Tags
commands-git-tag-signing-is-off = Git-Tag-Signierung ist deaktiviert
commands-gits-default-key = Gits Standardschlüssel

commands-commit-signing-on-open =
    Commit { $sha }
    { $summary }

    Signieren bei Öffnen · { $signing }

commands-the-local-branch-is-no-longer = Der lokale Branch { $name } ist nicht mehr verfügbar.
commands-has-no-upstream-branch-configured = { $name } hat keinen Upstream-Zweig konfiguriert.
commands-the-upstream-is-missing-locally-fetch = Der Upstream { $upstream } fehlt lokal. Remote Fetch oder Upstream des Branches aktualisieren.
commands-unresolved-gitlink-conflict = Ungelöster gitlink-Konflikt
commands-no-checkout = Keine Checkout-Funktion
commands-checkout-has-local-changes = Checkout hat lokale Änderungen
commands-checkout-is-clean = Checkout ist sauber
commands-checkout-status-unavailable = Status nicht verfügbar

commands-path-configured-url-recorded-in-parent =
    Pfad { $file }
    Konfigurierte URL { $url }

    In Parent HEAD { $recorded } gespeichert
    In Elternindex vorgemerkt { $staged }
    Ausgecheckt { $checked_out }
    { $status }

commands-submodule-details = Details zum Submodul
commands-leave-empty-to-inspect-only = Leer lassen, um nur zu überprüfen
commands-new-remote-url = Neue Remote-URL
commands-close = Schließen
commands-review-url-change = URL-Änderung überprüfen
commands-git-will-also-synchronize-the-remote = Git synchronisiert auch die entfernte URL für dieses registrierte Submodul.
commands-git-will-use-the-new-url = Git wird die neue URL verwenden, wenn dieses Submodul das nächste Mal initialisiert wird.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Aktuell
    { $url }

    Neu
    { $new_url }

    { $sync }
    Die gespeicherte Revision und Arbeitsdateien bleiben unverändert.

commands-review-submodule-url-change = URL-Änderung des Submoduls überprüfen
commands-update-url = URL aktualisieren
commands-copied-to-clipboard = In Zwischenablage kopiert

commands-name-already-exists =
    { $kind ->
        [branch] Die Niederlassung { $name } existiert bereits.
       *[tag] Das Tag { $name } existiert bereits.
    }

commands-create-branch-2 = Branch erstellen
commands-create-branch-here = Branch hier erstellen
commands-branch-name = Branch-Name
commands-create-annotated-tag = Annotiertes Tag erstellen
commands-create-tag-2 = Tag erstellen
commands-reading-the-target-commit-and-tag = Lesen der Einstellungen für die Ziel-Commit- und Tag-Signierung…
commands-annotation-message = Annotationsnachricht
commands-annotation-message-optional = Anmerkung (optional)
commands-tag-name = Tagname
commands-enter-an-annotation-message = Eine Anmerkungsmeldung eingeben.
commands-new-branch-name = Neuer Zweigname
commands-rename = { $name } umbenennen
commands-rename-2 = Umbenennen
commands-create-branch-from-stash = Zweig aus dem Stash erstellen
commands-stash-changes-and-keep-staged = Stash erstellen und vorgemerkte Änderungen behalten
commands-stash-untracked-files-only-2 = Nur unversionierte Dateien im Stash speichern
commands-stash-changes = Änderungen im Stash
commands-stash-title-optional = Stash-Titel (optional)
commands-set-an-upstream-branch-before-pulling = Setzen Sie einen Upstream-Zweig vor dem Ziehen.
commands-choose-the-remote-branch-this-local = Wählen Sie den Remote-Branch aus, von dem dieser lokale Branch ziehen soll.
commands-choose-upstream = Wählen Sie Upstream
commands-set-an-upstream-branch = Upstream-Branch festlegen?
commands-compare-with-upstream = Vergleichen Sie mit Upstream
commands-reading-the-local-and-upstream-branch = Lesen der lokalen und upstream Branch-Tipps…
commands-fetch-a-remote-to-list-its = Remote abrufen, um Branches aufzulisten.
commands-stop-tracking = Tracking stoppen
commands-remote-branch-2 = Remote-Branch
commands-choose-an-upstream-for = Wählen Sie einen Upstream für { $branch }.
commands-authors = Autoren
commands-name-or-email-one-per-line = Name oder E-Mail, eine pro Zeile
commands-committer-date-from-utc = Committer-Datum ab (UTC)
commands-committer-date-through-utc = Committer-Datum bis (UTC)
commands-file-or-folder-path = Datei- oder Ordnerpfad
commands-changes-containing = Änderungen enthalten
commands-added-or-removed-lines-matching-a = Hinzugefügte oder entfernte Zeilen, die einem regulären Ausdruck entsprechen
commands-added-or-removed-text = Hinzugefügter oder entfernter Text
commands-content-search = Suche nach Inhalten
commands-filter-commit-history = Commit-Verlauf filtern
commands-search-the-selected-branches-across-their = Suche die ausgewählten Zweige in ihrer gesamten Geschichte, indem du einen Autor pro Zeile eingibst, um einen von ihnen zu finden.
commands-save-filter = Filter speichern…
commands-enter-at-least-one-history-filter = Geben Sie mindestens einen Verlaufsfilter ein, bevor Sie speichern.
commands-saved-filters = Gespeicherte Filter…
commands-apply-filters = Filter anwenden
commands-filter-name = Name des Filters
commands-save-and-apply = Speichern und anwenden
commands-save-history-filter = Historie speichern Filter
commands-enter-a-filter-name-of-1 = Geben Sie einen Filternamen von 1 bis 80 Zeichen ein.
commands-that-name-already-exists-choose-another = Dieser Name existiert bereits. Wählen Sie einen anderen Namen oder entfernen Sie den gespeicherten Filter.
commands-saved-filter = Gespeicherter Filter
commands-filters-are-saved-for-this-repository = Für dieses Repository werden Filter gespeichert.
commands-saved-history-filters = Gespeicherte Historiefilter
commands-delete-saved-filter = Gespeicherten Filter löschen
commands-apply-filter = Apply Filter anwenden
commands-remote-details = Remote Details· { $name }
commands-reading-remote-destinations = Lesen entfernter Ziele…
commands-fetch = Fetch
commands-tracking-branches = Zweige verfolgen
commands-no-local-branches-track-this-remote = Keine lokalen Zweige verfolgen diese Remote.
commands-current = Aktuell
commands-tracks = verfolgen
commands-missing-locally = Lokal fehlt
commands-edit-remote = Remote bearbeiten
commands-fetch-url = Fetch-URL
commands-name = Name
commands-push-url = Push-URL
commands-use-gits-configured-default = Gits konfigurierten Standard verwenden
commands-save = Speichern
commands-enter-a-fetch-url = Fetch-URL eingeben.
commands-remove = { $name } entfernen?
commands-remove-2 = Entfernen
commands-the-remote-and-its-remote-tracking = Der Remote-Server und seine remote-tracking-Zweige werden aus diesem Repository entfernt, auf dem Server ändert sich nichts.
commands-create-a-new-branch-from = Erstellen Sie einen neuen Zweig von { $start }
commands-create-this-as-a-new-branch = Erstelle diesen als neuen Branch aus dem ausgecheckten Commit
commands-folder-for-the-worktree = Ordner für das Arbeitsverzeichnis
commands-branch = Branch
commands-existing-branch-or-a-new-branch = Einen bestehenden Zweig oder einen neuen Zweignamen
commands-a-worktree-is-a-second-working = Ein Arbeitsverzeichnis ist ein zweites Arbeitsordner für dasselbe Repository mit seinem eigenen ausgecheckten Branch.
commands-create-worktree = Worktree erstellen
commands-checking-the-folder-and-branch = Ordner und Zweig überprüfen…
commands-worktree-already-exists = Worktree existiert bereits
commands-edit-details = Details bearbeiten
commands-open-worktree = Worktree öffnen
commands-lock = Sperren
commands-lock-worktree = Worktree sperren
commands-message-optional = Nachricht (optional): *
commands-checking-the-folder-and-its-git = Überprüfen des Ordners und seines Git-Status…
commands-review-worktree-removal = Überprüfen des Worktree-Entfernens
commands-could-not-check-worktree = Konnte nicht überprüfen worktree

commands-this-worktree-is-locked-unlock-it =
    Dieses Arbeitsverzeichnis ist gesperrt. Entsperren Sie es über das Menü Arbeitsverzeichnisse, bevor Sie es entfernen.

    { $path }

commands-worktree-is-locked = Worktree ist gesperrt

commands-the-worktree-folder-is-missing-only =
    Der Arbeitsverzeichnisordner fehlt. Nur seine veraltete Registrierung wird entfernt.

    { $path }

commands-the-git-link-is-missing-the =
    Der Git-Link fehlt, der Ordner und die darin enthaltenen Dateien bleiben erhalten.

    { $path }

commands-unresolved-conflicts = { " " }· Ungelöste Konflikte

commands-staged-unstaged-untracked-deleting-these-changes =
    Vorgemerkt { $staged } · Nicht vorgemerkt { $unstaged } · Unversioniert { $untracked }{ $conflicts }

    Das Löschen dieser Änderungen erfordert eine separate Bestätigung für Force Remove.

commands-no-staged-unstaged-or-untracked-changes = Keine vorgemerkten, nicht vorgemerkten oder nicht verfolgten Änderungen. Der Ordner und seine Dateien, einschließlich ignorierter Dateien, werden gelöscht.
commands-remove-registration = Registrierung entfernen
commands-remove-worktree = Worktree entfernen
commands-remove-worktree-2 = Worktree entfernen?

commands-the-branch-will-be-kept =
    { $intro }

    Der Branch wird beibehalten.

commands-also-delete-the-branch = Löschen Sie auch den Zweig { $branch }
commands-also-delete-from-the-remote = Entferne auch { $upstream } vom Remote
commands-save-or-discard-open-editor-changes = Speichere oder verwirfe offene Editoränderungen im Arbeitsverzeichnis, bevor es entfernt wird.

commands-local-branch-will-also-be-deleted =
    { "" }

    Der lokale Branch { $branch } wird ebenfalls gelöscht.

commands-remote-branch-will-also-be-deleted = { " " }Der Remote Branch { $remote_branch } wird ebenfalls gelöscht.

commands-this-worktree-has-local-changes-force =
    Dieses Arbeitsverzeichnis enthält lokale Änderungen. Die erzwungene Entfernung löscht den Ordner und alle Dateien dauerhaft unter:

    { $path }

    Vorgemerkte Änderungen, nicht vorgemerkte Änderungen, nicht verfolgte Dateien und ignorierte Dateien in diesem Ordner gehen verloren. Commit oder sichere alles, was Sie behalten möchten, bevor Sie fortfahren.{ $branches }

commands-force-remove = Erzwingen Entfernen
commands-force-remove-worktree = Arbeitsverzeichnis erzwingen entfernen?
commands-path = Pfad
commands-remote-url = Remote-URL
commands-reading-revisions-and-working-tree = Lesen von Revisionen und Arbeitsbaum…
commands-initialize-gitflow = Gitflow initialisieren
commands-update-gitflow-config = Gitflow-Konfiguration aktualisieren
commands-main-master = Main/Master
commands-develop = Develop
commands-feature-prefix = Feature-Präfix
commands-release-prefix = Release-Präfix
commands-hotfix-prefix = Hotfix-Präfix
commands-version-tag-prefix = Version Tag-Präfix
commands-changing-these-prefixes-will-cause-any = Wenn Sie diese Präfixe ändern, werden alle vorhandenen Zweige mit anderen Präfixen von Gitflow ignoriert.

commands-gitflow-name =
    { $kind ->
        [feature] Feature-name
        [release] Release-Version
       *[hotfix] Hotfix-Version
    }

commands-gitflow-start =
    { $kind ->
        [feature] Feature starten
        [release] Release starten
       *[hotfix] Hotfix starten
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] Finish Feature· { $name }
        [release] Finish Release· { $name }
       *[hotfix] Finish Hotfix· { $name }
    }

commands-delete-branch = Zweig löschen
commands-tag-message = Tag-Nachricht
commands-tag-message-2 = Tag-Nachricht
commands-review-finish = Review abgeschlossen
commands-gitflow-finish-unavailable = Gitflow-Abschluss nicht verfügbar
commands-review-gitflow-finish = Überprüfen Gitflow finish · { $name }

commands-source =
    Quelle· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    Zuvor in { $branch } zusammengeschlossen

commands-merge-into =
    { "" }

    In { $branch } mergen
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] Feature abschließen
        [release] Release abschließen
       *[hotfix] Hotfix abschließen
    }

commands-reuse-tag-at =
    { "" }
    Tag { $tag } bei { $existing } wiederverwenden

commands-create-annotated-tag-on-the-merge =
    { "" }
    Erstellen Sie das kommentierte Tag { $tag } im Zusammenführungsergebnis.

commands-delete-the-source-branch-after-the =
    { "" }

    Löschen Sie den Quellzweig, nachdem die Zusammenführungen erfolgreich waren.

commands-keep-the-source-branch =
    { "" }

    Behalte den Quellzweig.

commands-optimize-local-git-data-rebuild-the = Optimieren Sie lokale Git-Daten, erstellen Sie den Commit-Graphen neu oder bereinigen Sie veraltete Remote-Tracking-Zweige.
commands-run-garbage-collection = Müllsammlung durchführen
commands-run-git-garbage-collection = Git Garbage Collection ausführen?
commands-git-may-remove-unreachable-objects-according = Git kann nicht erreichbare Objekte gemäß seiner konfigurierten Ablaufzeit entfernen. Benannte Branches, Tags und Stash-Einträge bleiben verfügbar.
commands-run-maintenance = Wartung ausführen
commands-write-commit-graph = Commit-Grafik schreiben
commands-fetch-and-prune-remotes = Remotes abrufen und bereinigen
commands-add-a-remote-before-fetching-history = Fügen Sie eine Remote vor dem Abrufen der Historie hinzu.
commands-fetch-500-more-commits = 500 weitere Commits abrufen
commands-fetch-all-history = Ganze Historie abrufen
commands-download-filtered-objects = Gefilterte Objekte herunterladen
commands-this-repository-already-has-complete-history = Dieses Repository hat bereits eine vollständige Historie.
commands-choose-how-much-to-download-full = Wählen Sie aus, wie viel Sie herunterladen möchten. Der gesamte Verlauf oder gefilterte Objekte können groß sein.
commands-no-discarded-changes-to-recover = Keine verworfenen Änderungen zum Wiederherstellen.
commands-backup = Backup
commands-recover-discarded-changes = Verworfene Änderungen wiederherstellen
commands-restores-the-files-and-staging-from = Stellt Dateien und Vorgemerkte Dateien aus diesem Backup wieder her. Wenn Ihre aktuellen Änderungen sich überschneiden, kann Git die Wiederherstellung verweigern oder Konflikte melden.
commands-restore = Wiederherstellen
commands-after = Nach
commands-before = Vor
commands-compare = Vergleichen
commands-compare-two-versions-of-a-series = Vergleichen Sie zwei Versionen einer Reihe von Commits, z. B. vor und nach einer Rebase.
commands-no-commits-to-compare = Keine Commits zum Vergleichen.
commands-compare-commit-ranges-2 = Vergleich der Commit-Bereiche: { $before } → { $after }
commands-search-the-last-200-entries = Durchsuchen Sie die letzten 200 Einträge
commands-pattern-for-example-psd-or-assets = Muster (z.B. *.psd oder assets/**)
commands-track = Verfolgen
commands-track-with-git-lfs = Track mit Git LFS
commands-checking-the-local-cache = Überprüfen des lokalen Caches…
commands-git-lfs-cache = Git LFS-Cache
commands-git-lfs-found-no-cached-objects = Git LFS fand keine gecachten Objekte zum Bereinigen.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
        [one] Git LFS fand { $count } gecachter Objekt mit einer Gesamtgröße von { $size }.
       *[other] Git LFS fand { $count } gecachte Objekte mit einer Gesamtgröße von { $size }.
    }
    Ältere Revisionen müssen diese Dateien möglicherweise erneut herunterladen.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } hat keinen Git LFS Batch-Endpunkt zur Überprüfung dieser Backups. Der Cache kann hier überprüft werden.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    Bevor der Cache geleert wird, prüft Git LFS, ob jeder Kandidat auf { $remote } gesichert ist. Bei fehlgeschlagener Überprüfung wird die Bereinigung gestoppt.

commands-review-git-lfs-cache-cleanup-2 = Überprüfen Sie Git LFS Cache-Bereinigung
commands-verify-and-prune = Überprüfen und bereinigen
commands-more-actions = Weitere Aktionen
commands-reset-to-this-commit = { $branch } auf diesen Commit zurücksetzen
commands-soft-keep-all-changes = Soft - alle Änderungen behalten
commands-mixed-keep-working-copy-but-reset = Gemischt - Arbeitskopie behalten, Index zurücksetzen
commands-hard-discard-all-changes = Hard - alle Änderungen verwerfen
commands-reset-to-this-commit-2 = { $branch } auf diesen Commit zurücksetzen?
commands-hard-reset-throws-away-all-uncommitted = Ein Hard Reset verwirft alle nicht committeten Änderungen. „Rückgängig“ kann den Branch zurücksetzen, aber die verworfenen Änderungen nicht wiederherstellen.
commands-reset-hard = Hard zurücksetzen
commands-fast-forward-to = Schnellvorlauf { $branch } bis { $to }
commands-merge-into-2 = { $branch } in { $into } zusammenführen
commands-rebase-onto = Rebase { $branch } auf { $onto }
commands-push-2 = Push { $branch }
commands-move-to-without-a-merge-commit = Verschieben Sie { $branch } nach { $to } ohne einen Merge-Commit.
commands-merge-into-git-fast-forwards-when = { $branch } in { $into } zusammenführen. Git schnell vorwärts schalten, wenn möglich.
commands-replay-s-commits-on-top-of = Wiederholen Sie die Commits von { $branch } auf { $onto }.
commands-send-to-its-configured-push-destination = Senden Sie { $branch } an das konfigurierte Push-Ziel.
commands-runs-in = { " " }Läuft in { $worktree }.
commands-checks-out-in-this-worktree = { " " }Wechselt zu { $branch } in diesem Arbeitsverzeichnis.
commands-updates-the-current-worktree = { " " }Aktualisiert das aktuelle Arbeitsverzeichnis.
commands-one-of-the-selected-refs-is = Eines der ausgewählten Referenzen ist nicht mehr verfügbar.
commands-one-of-the-selected-branches-changed = Einer der ausgewählten Zweige wurde geändert. Überprüfen Sie die aktuellen Zweige und versuchen Sie es erneut.
commands-check-out-or-first-to-merge = Checken Sie zuerst { $target } oder { $source } aus, um sie zusammenzuführen oder neu zu basieren.
commands-start-a-pull-request-from-into = Starten Sie einen Pull-Request von { $source } in { $into }
commands-open-the-pull-request-form-with = Öffnen Sie das Pull-Request-Formular mit diesen ausgewählten Zweigen.
commands-branch-actions-2 = Branch-Aktionen…
commands-checkout-2 = { $name } auschecken
commands-open-worktree-for = Arbeitsverzeichnis für { $name } öffnen
commands-squash-merge-into = Squash { $branch } in { $into } zusammenführen
commands-interactive-rebase-onto = Interaktive Rebase { $branch } auf { $onto }
commands-push-3 = Push { $name }
commands-compare-with-upstream-2 = Vergleichen Sie mit Upstream · { $upstream }
commands-pull-fast-forward-only = Ziehen { $name } (nur Vorlauf)
commands-start-a-pull-request-from = Starten Sie eine Pull-Anfrage von { $name }
commands-the-hosting-service = Der Hosting-Service
commands-view-pull-request-on = Pull-Anfrage #{ $number } auf { $host } anzeigen
commands-copy-link-for-pull-request = Link für Pull-Anfrage #{ $number } kopieren
commands-explain-branch-changes-preview = Branch-Änderungen durch KI erklären lassen (Vorschau)
commands-set-upstream-now-deleted = Upstream einstellen (jetzt { $upstream }, gelöscht)
commands-set-upstream-now = Upstream einstellen (jetzt { $upstream })
commands-create-worktree-from = Arbeitsverzeichnis aus { $name } erstellen
commands-rename-commit = Umbenennen eines Commit
commands-create-tag-here = Tag hier erstellen
commands-remove-worktree-and-delete = Arbeitsverzeichnis entfernen und { $name } löschen…
commands-delete = { $name } löschen
commands-delete-2 = { $n } löschen?
commands-delete-3 = Löschen
commands-the-branch-label-is-removed-you = Das Zweiglabel wird entfernt. Sie können dies mit Rückgängig rückgängig machen.
commands-delete-and = Streichung der Ziffern { $branch } und { $upstream }…
commands-delete-and-2 = { $branch } und { $upstream }? löschen?
commands-the-local-branch-is-removed-undo = Der lokale Zweig wird entfernt (Rückgängig stellt ihn wieder her) und { $upstream } wird auf dem Remote-Server für alle gelöscht.
commands-delete-both = Beide löschen
commands-delete-from-the-remote = { $branch } vom Remote löschen?
commands-this-removes-the-branch-on-the = Dadurch wird der Zweig auf dem Remote-Server für alle entfernt.
commands-hide-in-the-graph = Im Graphen ausblenden
commands-show-in-the-graph = Im Graphen anzeigen
commands-solo = Solo
commands-stop-soloing-this-branch = Stoppen Sie das Soloing dieses Zweiges
commands-pin-to-left = Nach links anheften
commands-unpin-from-left = Von Links entpinnen
commands-stop-soloing-all-branches = Stoppen Sie das Soloing aller Zweige
commands-copy-branch-name = Zweigname kopieren
commands-copy-commit-sha = Kopieren von Commit sha
commands-copy-link-to-branch = Link zum Branch kopieren
commands-checkout-the-commit-at = Commit an { $name } wechseln
commands-stop-solo = Solo stoppen
commands-show-annotation = Annotation anzeigen
commands-this-tag-has-no-annotation = Dieser Tag hat keine Anmerkung.
commands-push-to-remote = { $name } zum Remote pushen
commands-delete-from-remote = Löschen { $name } von Remote
commands-delete-from = { $tag } aus { $remote } löschen?
commands-delete-remote-tag = Remote-Tag löschen
commands-this-deletes-the-tag-on-the = Löscht den Tag auf dem Remote für alle. Ihr lokaler Tag wird beibehalten.
commands-delete-locally = { $name } lokal löschen
commands-copy-tag-name = Tag-Namen kopieren
commands-copy-link-to-this-tag = Link zu diesem Tag kopieren
commands-cherry-pick-commit = Commit per Cherry-Pick übernehmen
commands-revert-commit = Commit rückgängig machen
commands-relative-to-parent = Relativ zum Elternteil { $number }: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } in Bezug auf das Elterntier { $number }?
commands-cherry-pick-merge-against-parent = Übernehmen Sie die Änderungen des Zusammenführens im Vergleich zum Eltern { $number } ({ $parent }).
commands-revert-merge-against-parent = Rückgängig machen Sie die Änderungen des Merges im Vergleich zum Eltern { $number } ({ $parent }).
commands-cherry-pick = Cherry Pick
commands-revert = Zurücksetzen
commands-bisect = Bisect
commands-mark-this-commit-good = Markieren Sie diesen Commit als gut
commands-mark-this-commit-bad = Markieren Sie diesen Commit als falsch
commands-skip-this-commit = Überspringen Sie diesen Commit
commands-start-bisect-here-bad = Start bisect here (schlecht)
commands-known-good-commit-branch-or-tag = Known-good Commit, Branch oder Tag
commands-start-bisect = Bisect starten

commands-squash-commits =
    { $count ->
        [one] { $count } Commit zusammenfassen
       *[other] { $count } Commits zusammenfassen
    }

commands-cherry-pick-commits =
    { $count ->
        [one] { $count } Commit cherry-picken
       *[other] { $count } Commits cherry-picken
    }

commands-checkout-branch = Branch wechseln
commands-checkout-this-commit-detached-head = Checkout dieses Commit (detached HEAD)
commands-this-commit = diesem Commit
commands-create-worktree-from-2 = Worktree erstellen aus
commands-create-annotated-tag-here = Annotiertes Tag hier erstellen
commands-copy-commit-message = Commit-Nachricht kopieren
commands-copy-link-to-this-commit = Link zu diesem Commit kopieren
commands-create-fixup-commit-for-this-commit = Erstelle einen Fixup-Commit für diesen Commit
commands-commit-the-currently-staged-changes-as = Commit die aktuell vorgemerkten Änderungen als Fixup für „{ $summary }?
commands-create-fixup = Fixup erstellen
commands-create-fixup-commit = Fixup-Commit erstellen
commands-rebase-onto-this-commit = Rebase { $branch } auf diesen Commit
commands-edit-commit-history = Commit-Verlauf bearbeiten
commands-create-patch-from-commit = Patch aus Commit erstellen
commands-share-a-private-patch = Einen privaten Patch teilen
commands-push-and-start-a-pull-request = Push { $branch } und starte eine Pull-Anfrage
commands-compare-commit-against-working-directory = Vergleichen Sie Commit mit Arbeitsverzeichnis
commands-copy-branch-name-2 = Zweigname kopieren: { $name }
commands-pin-to-left-2 = Nach links anheften: { $name }
commands-unpin-from-left-2 = { $name } von Links entfernen
commands-solo-2 = Solo: { $name }
commands-select-a-commit-on-the-checked = Wählen Sie einen Commit auf dem ausgecheckten Zweig aus

commands-interactive-rebase-children-of =
    { $count ->
        [one] Interaktiv Rebase { $count } Kind von { $sha }
       *[other] Interaktiv Rebase { $count } Kinder von { $sha }
    }

commands-interactive-rebase-from-here = Interactive Rebase { $branch } von hier

commands-recompose-commits-with-ai =
    { $count ->
        [one] { $count } Commit von hier aus mit AI neu zusammenstellen
       *[other] { $count } Commits von hier aus mit AI neu zusammenstellen
    }

commands-squash-into-the-commit-below = Squash in den Commit unten
commands-drop-commit = Commit entfernen
commands-move-commit-up = Verschieben Sie den Commit nach oben
commands-move-commit-down = Verschieben Sie Commit nach unten
commands-apply-stash = Stash anwenden
commands-create-branch-from-stash-2 = Zweig aus dem Stash erstellen…
commands-edit-stash-message = Stash-Nachricht bearbeiten
commands-stash-message = Stash-Nachricht
commands-delete-stash = Stash löschen
commands-delete-this-stash = Diesen Stash löschen?
commands-copy-stash-sha = Kopieren Sie Stash Sha
commands-apply-stashed-file = Stashed-Datei anwenden
commands-restore-file-from-this-commit = Datei aus diesem Commit wiederherstellen
commands-replace-in-the-working-folder-with = { $file } im Arbeitsordner durch die Version von { $sha } ersetzen?Seine aktuellen Änderungen werden als Backup gespeichert, das Sie über Aktionen wiederherstellen können.
commands-restore-this-file = Diese Datei wiederherstellen?
commands-unstage = Vormerkung aufheben
commands-stage = Vormerken
commands-stash-file = Stash-Datei
commands-discard-changes = Änderungen verwerfen
commands-discard-unstaged-changes-to-the-rename = Verwirft nicht vorgemerkte Änderungen in { $file }? Die Umbenennung bleibt vorgemerkt. Sie können dies rückgängig machen.
commands-discard-all-changes-to-you-can = Alle Änderungen an { $file } verwerfen? Sie können dies rückgängig machen.
commands-discard = Verwerfen
commands-discard-changes-2 = Änderungen verwerfen?
commands-ignore-this-file = Diese Datei ignorieren
commands-ignore-all-files-in = Alle Dateien in "{ $folder }" ignorieren
commands-ignore-all-files-with-extension = Alle Dateien mit der Erweiterung { $extension } ignorieren
commands-ignore = Ignorieren
commands-ignore-and-stop-tracking = Ignorieren und Stoppen von Tracking
commands-track-files-with-git-lfs = Verfolgen Sie { $extension } Dateien mit Git LFS
commands-create-patch-from-file-changes = Patch aus Dateiänderungen erstellen
commands-delete-file = Datei löschen
commands-delete-file-2 = Datei löschen
commands-delete-this-file = Diese Datei löschen?
commands-permanently-delete-from-the-working-directory = { $file } endgültig aus dem Arbeitsverzeichnis löschen? Nicht vorgemerkte oder unversionierte Inhalte gehen verloren. Vorgemerkte Änderungen bleiben erhalten.
commands-lock-file = Sperren Sie Datei
commands-unlock-file = Datei entsperren
commands-track-this-extension-and-require-a = Diese Erweiterung verfolgen und ein Lock erfordern
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Öffnen in externem Diff-Tool
commands-open-in-external-merge-tool = In externem Zusammenführungswerkzeug öffnen
commands-copy-file-path = Dateipfad kopieren

commands-stage-files =
    { $count ->
        [one] { $count } Datei zu Stage
       *[other] { $count } Dateien zu Stage
    }

commands-unstage-files =
    { $count ->
        [one] { $count } Datei zu Unstage
       *[other] { $count } Dateien zu Unstage
    }

commands-stash-files =
    { $count ->
        [one] { $count } Datei zu Stash
       *[other] { $count } Dateien zu Stash
    }

commands-discard-changes-to-files =
    { $count ->
        [one] Änderungen an { $count } Datei verwerfen
       *[other] Änderungen an { $count } Dateien verwerfen
    }

commands-discard-all-changes-to-files =
    { $count ->
        [one] Verwirft alle Änderungen an { $count } Datei? Sie können dies rückgängig machen.
       *[other] Verwirft alle Änderungen an { $count } Dateien? Sie können dies rückgängig machen.
    }

commands-delete-files =
    { $count ->
        [one] { $count } Datei löschen
       *[other] { $count } Dateien löschen
    }

commands-delete-these-files = Diese Dateien löschen?

commands-permanently-delete-files =
    { $count ->
        [one] Löscht { $count } Datei dauerhaft aus dem Arbeitsverzeichnis?
       *[other] Löscht { $count } Dateien dauerhaft aus dem Arbeitsverzeichnis?
    }

commands-delete-files-2 = Dateien löschen
commands-copy-file-paths = Dateipfade kopieren
commands-copy-file-contents-to-clipboard = Kopieren von Dateiinhalten in die Zwischenablage
commands-open-in = In { $editor } öffnen
commands-open-file-in-default-program = Datei im Standardprogramm öffnen
commands-file-history-2 = Datei-Verlauf
commands-containing-folder-history = Enthält Ordnerverlauf
commands-repo-actions = Repository-Aktionen
commands-navigation = Navigation
commands-command-palette = Befehlspalette
commands-ui = UI
commands-fetch-all = Alles abrufen
commands-pull = Pull
commands-push = Push
commands-create-branch = Branch erstellen
commands-checkout = Auschecken
commands-switch-branch = Schaltzweig
commands-branch-actions = Branch-Aktionen
commands-merge-rebase-fast-forward-compare-branches = Merge Rebase schnell vorwärts vergleichen Zweige ziehen und ablegen
commands-create-tag = Tag erstellen
commands-stash = Stash
commands-stash-and-keep-staged-changes = Stash erstellen und vorgemerkte Änderungen behalten
commands-stash-untracked-files-only = Nur unversionierte Dateien im Stash speichern
commands-pop-stash = Stash pop
commands-stage-all-changes = Alle vormerken
commands-unstage-all-changes = Alle abwählen
commands-discard-all-changes = Alle Änderungen verwerfen
commands-reset-hard-all = Hard-Reset aller
commands-undo = Rückgängig
commands-redo = Wiederholen
commands-focus-commit-message = Focus-Commit-Nachricht
commands-view-working-directory-changes-wip = Arbeitsverzeichnisänderungen anzeigen wip
commands-search-commits = Commits suchen
commands-review-commit-ai-context = Commit KI-Kontext überprüfen
commands-file-history = Dateihistorie
commands-history = Verlauf
commands-blame = Blame
commands-open-repo-in-vs-code = Repository in VS Code öffnen
commands-command-line-console = Kommandozeilenkonsole
commands-open-external-terminal = Öffnen Sie das externe Terminal
commands-folder-explorer-finder = Ordner-Explorer-Finder
commands-open-in-file-manager = Im Dateimanager öffnen
commands-open-in-external-diff-merge-tool = In externem Diff/Merge-Tool öffnen
commands-configure-gitflow = Gitflow konfigurieren
commands-configure-lfs = lfs konfigurieren
commands-initialize-lfs-on-this-repo = Initialisieren Sie LFS auf diesem Repository
commands-prune-lfs-storage = Prune lfs Lagerung
commands-review-git-lfs-cache-cleanup = Überprüfen Sie Git LFS Cache Cleanup
commands-configure-commit-signing = Konfigurieren der Commit-Signierung
commands-gpg-ssh-accounts-identity = Identität von gpg ssh-Konten
commands-add-remote = Remote hinzufügen
commands-set-upstream = Upstream einstellen
commands-add-a-new-worktree = Neues Worktree hinzufügen
commands-add-submodule = Submodul hinzufügen
commands-compare-commit-ranges = Commit-Bereiche vergleichen
commands-repository-maintenance = Wartung des Repositories
commands-go-to-head = Gehe zu HEAD
commands-go-to-line = Gehe zu Line
commands-next-change = Nächste Änderung
commands-previous-change = Vorherige Änderung
commands-fetch-more-repository-history = Mehr Repository-Historie fetchen
commands-recover-commits-from-reflog = Commits aus dem Reflog wiederherstellen
commands-clean-up-local-branches = Lokale Zweige aufräumen
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello verbinden
commands-integrations = Integrationen
commands-sparse-checkout = Sparse Checkout
commands-new-tab = Neuer Tab
commands-close-tab = Tab schließen
commands-reopen-closed-tab = Geschlossenen Tab erneut öffnen
commands-open-tabs-list = Liste der geöffneten Tabs
commands-jump-to-the-next-open-tab = Zum nächsten geöffneten Tab wechseln
commands-jump-to-the-previous-open-tab = Zum vorherigen geöffneten Tab wechseln
commands-move-tab-left = Tab nach links verschieben
commands-reorder-rearrange = Neuordnen
commands-move-tab-right = Tab nach rechts verschieben
commands-select-tab-1 = Reiter 1 auswählen
commands-select-tab-2 = Reiter 2 auswählen
commands-select-tab-3 = Reiter 3 auswählen
commands-select-tab-4 = Reiter 4 auswählen
commands-select-tab-5 = Reiter 5 auswählen
commands-select-tab-6 = Reiter 6 auswählen
commands-select-tab-7 = Reiter 7 auswählen
commands-select-tab-8 = Reiter 8 auswählen
commands-select-tab-9 = Reiter 9 auswählen
commands-open-repo = Repository öffnen
commands-search-for-a-repository-to-open = Suchen Sie nach einem Repository zum Öffnen
commands-clone-repo = Repository klonen
commands-init-repo = Repository erstellen
commands-initialize-create = Initialisieren erstellen
commands-open-workspaces = Arbeitsverzeichnisse öffnen
commands-manage-workspaces = Arbeitsverzeichnisse verwalten
commands-workspace-group-repositories-create-delete-expor = Arbeitsbereichsgruppen-Repositories erstellen Löschen Exportieren
commands-open-repo-management = Repository-Verwaltung öffnen
commands-repositories-favorites-recent-fetch-all-pull = Repositories Favoriten kürzlich Fetch alle Pull alle
commands-open-favorite-repo-1 = Öffnen des Lieblings-Repositories 1
commands-open-favorite-repo-2 = Favorite Repository 2 öffnen
commands-open-favorite-repo-3 = Favorite Repository 3 öffnen
commands-open-favorite-repo-4 = Öffnen des Favoriten-Repositories 4
commands-open-favorite-repo-5 = Öffnen des Favoriten-Repositories 5
commands-open-favorite-repo-6 = Öffnen des Favoriten-Repositories 6
commands-open-favorite-repo-7 = Öffnen des Favoriten-Repositories 7
commands-open-favorite-repo-8 = Öffnen des Favoriten-Repositories 8
commands-open-favorite-repo-9 = Öffnen des Favoriten-Repositories 9
commands-toggle-command-palette = Befehlspalette ein-/ausschalten
commands-toggle-left-panel = Linkes Bedienfeld ein-/ausschalten
commands-toggle-commit-details-panel = Commit-Details-Panel ein-/ausschalten
commands-in-app-terminal-command-line-console = In-App-Terminal-Befehlszeilenkonsole
commands-toggle-terminal-panel = Terminal-Panel ein-/ausschalten
commands-new-terminal-tab = Neue Terminal-Registerkarte
commands-close-terminal-tab = Terminal Tab schließen
commands-next-terminal-tab = Nächste Terminal-Registerkarte
commands-previous-terminal-tab = Vorherige Terminal-Registerkarte
commands-select-terminal-tab-1 = Terminal Tab 1 auswählen
commands-select-terminal-tab-2 = Terminal Tab 2 auswählen
commands-select-terminal-tab-3 = Terminal Tab 3 auswählen
commands-select-terminal-tab-4 = Terminal Tab 4 auswählen
commands-select-terminal-tab-5 = Terminal Tab 5 auswählen
commands-select-terminal-tab-6 = Terminal Tab 6 auswählen
commands-select-terminal-tab-7 = Terminal Tab 7 auswählen
commands-select-terminal-tab-8 = Terminal Tab 8 auswählen
commands-select-terminal-tab-9 = Terminal Tab 9 auswählen
commands-increase-zoom = Zoom erhöhen
commands-decrease-zoom = Zoom verringern
commands-reset-zoom = Zoom zurücksetzen
commands-toggle-toolbar-labels = Symbolleistenbeschriftungen ein-/ausschalten
commands-toggle-menus-in-title-bar = Menüs in der Titelleiste umschalten
commands-switch-theme = Thema wechseln
commands-switch-to-profile = Profil wechseln
commands-keyboard-shortcuts = Tastenkürzel
commands-preferences-options = Optionen für Einstellungen
commands-settings = Einstellungen
commands-activity-log = Aktivitätsprotokoll
commands-logs = Protokolle
commands-filter-the-left-panel = Filtern Sie das linke Panel
commands-toggle-full-screen = Vollbildmodus ein-/ausschalten
commands-global = Global
commands-repository = Repository
commands-terminal = Terminal
commands-open-a-repository-first = Öffnen Sie zuerst ein Repository
commands-open-a-files-changes-first = Änderungen einer Datei zuerst öffnen
commands-external-comparison-of-saved-commits-ranges = Der externe Vergleich von gespeicherten Commits, Bereichen und Stashes ist nicht verfügbar, verwenden Sie dafür den In-App-Diff.
commands-there-is-no-favorite-repository = Es gibt kein Favoriten-Repository { $number }.
commands-editor-ide = { $group } editor idee
commands-open-repo-in = Repository in { $name } öffnen
commands-local-branch = lokaler Branch
commands-remote-branch = entfernter Branch
commands-tag = Tag
commands-current-choice = aktuell
commands-workspace = Arbeitsbereich

commands-workspace-repositories =
    { $count ->
        [one] { $count } Repository
       *[other] { $count } Repositories
    }

commands-local = Lokal
commands-remote = Remote
commands-branches = Branches
commands-tags = Tags
commands-files = Dateien
commands-search-for-commands-and-actions-e = Suche nach Befehlen und Aktionen (z.B. Repository öffnen)
commands-search-for-a-branch-to-checkout = Branch zum Checkout suchen
commands-choose-the-source-branch = Wählen Sie den Quellzweig
commands-choose-the-target-branch-or-tag = Wählen Sie den Zielzweig oder Tag
commands-search-for-a-file-to-view = Suche nach einer Datei, um ihre Historie / blame anzuzeigen
commands-search-for-a-file-to-view-2 = Datei suchen, um zu sehen, wer was gemacht hat (d.h. Blame)
commands-search-for-a-theme-to-switch = Nach einem Thema suchen, um zu wechseln
commands-search-for-a-profile-to-switch = Suchen Sie nach einem Profil, zu dem Sie wechseln möchten
commands-search-for-a-workspace-to-open = Suchen Sie nach einem Workspace zum Öffnen
commands-loading-files = Dateien laden…
commands-no-matches = Keine Übereinstimmung
commands-filter-shortcuts-f = Filter-Tastaturbefehle ({ $menu } + F)
commands-preview-default-for = Vorschau-Standard für { $command }
commands-reset = Zurücksetzen
commands-press-keys = Tasten drücken…
commands-click-then-press-the-new-keys = Klicken Sie und drücken Sie dann die neuen Tasten (Esc bricht ab, Rückschritt entfernt)
commands-same-scope-conflict = Same-scope-Konflikt
commands-context-overlap = Kontextüberlappung
commands-available-throughout-gitcraft-including-its-text = Verfügbar in GitCraft, einschließlich der Textfelder.
commands-available-throughout-gitcraft-when-a-text = Verfügbar in GitCraft, wenn ein Textfeld keinen Fokus hat.
commands-requires-an-open-repository-editor-shortcuts = Erfordert ein geöffnetes Repository. Editor-Shortcuts haben Vorrang, wenn ihr Panel die Taste behandelt.
commands-controls-the-built-in-terminal-for = Steuert das integrierte Terminal für das aktive Repository.

commands-also-assigned-to =
    { $scope }
    { $hint }

    Auch zugeordnet an
    { $others }

commands-no-shortcut = Keine Abkürzung
commands-default = Standard · { $shortcut }
commands-restore-default = Standard wiederherstellen
commands-cancel = Abbrechen
commands-default-also-assigned-to = Dieses Objekt wurde auch { $overlaps } zugeordnet
commands-built-in = Eingebaut
commands-select-a-graph-row = Eine Graphenzeile auswählen
commands-stage-or-unstage-the-file-in = Datei im Diff zu Stage oder Unstage
commands-save-file-edits = Dateibearbeitungen speichern
commands-custom-shortcuts-need-ctrl-alt-or = Benutzerdefinierte Shortcuts benötigen Ctrl, Alt oder den Plattform-Modifikator (oder eine F-Taste).
commands-arrow-keys-or-j-k = ↑ / ↓ oder J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = Die erste oder letzte geladene Diagrammzeile auswählen
commands-clear-the-graph-selection-or-close = Löschen der Diagrammauswahl oder Schließen der aktiven Ansicht
commands-commit-from-the-summary-or-description = Commit aus der Zusammenfassung oder Beschreibung

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    Änderungen, die auf { $file } angewendet werden (+ stellt eine Zeile wieder her, - entfernt eine Zeile)

    { $changes }

commands-discard-preview-limited = Die Vorschau wird verkürzt. Die Aktion beinhaltet die gesamte Auswahl.
commands-select-the-line-in-the-file-editor = Wählen Sie die Zeile im Datei-Editor aus, dann die nächste
commands-insert-a-line-below-or-above-in-the = Eine Zeile darunter oder darüber im Datei-Editor einfügen
commands-indent-or-outdent-lines-in-the-file = Zeilen im Datei-Editor ein- oder ausrücken
commands-expand-or-shrink-the-selection-in-the = Erweitern oder Verkleinern der Auswahl im Datei-Editor

commands-discard-inverse-with-mode =
    Das Verwerfen dieser Zeilen in { $file } setzt auch die folgende Dateimodusänderung rückgängig.
    { $mode }

    Wiederherzustellende Zeilen (+) oder zu entfernende Zeilen (-)
    { $changes }
