panels-ai-notes = AI notities ({ $count })
panels-local-branches = Lokale branches
panels-remotes = Remotes
panels-worktrees = Werkbomen
panels-stashes = Stashes
panels-patches = Patches
panels-pull-requests = Pull requests
panels-issues = Issues
panels-teams-and-conflict-prevention = Teams en conflictpreventie
panels-tags = Tags
panels-submodules = Submodules
panels-sidebar-sections = Secties van de zijbalk
panels-choose-which-sections-appear-and-set = Kies welke secties er verschijnen en stel de volgorde in. Actieve waarschuwingen kunnen een sectie terugbrengen.

panels-move-section =
    { $direction ->
        [up] Verplaats { $section } omhoog
       *[down] Verplaats { $section } naar beneden
    }

panels-reset-to-default = Reset naar standaard
panels-done = Klaar
panels-collapse-panel-ctrl-j = Paneel samenvouwen (Ctrl+J)
panels-agents = Agenten
panels-list = Lijst
panels-loading = Aan het laden…
panels-viewing = Bekijken
panels-customize-sidebar-sections = Zijbalksecties aanpassen
panels-filter-ctrl-alt-f = Filteren (Ctrl + Alt + f)
panels-clean-up-local-branches = Lokale vestigingen opruimen
panels-local-heading = Lokaal
panels-add-a-remote = Een remote toevoegen
panels-remote-heading = Remote
panels-fetch = Fetch { $remote }
panels-remote-details-for = Remote details voor { $remote }
panels-open-remote = Open afstandsbediening: { $remote }
panels-hide-all-remote-branches = Verberg alle { $remote } branches
panels-show-all-remote-branches = Toon alle { $remote } branches
panels-remove = Verwijder { $remote }
panels-add-a-new-worktree = Nieuwe werkboom toevoegen
panels-worktrees-heading = Werkbomen
panels-main-worktree = hoofd werkboom
panels-open-worktree = Werkboom openen
panels-lock-worktree = Werkboom vergrendelen
panels-unlock-worktree = Werkboom ontgrendelen
panels-remove-worktree = Werkboom verwijderen
panels-remove-worktree-and-delete-branch = Werkboom verwijderen en branch verwijderen…
panels-gitflow-settings = Gitflow instellingen bekijken
panels-start-feature = Feature starten
panels-start-hotfix = Hotfix starten
panels-start-release = Release starten

panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] Rechtsklik om deze feature af te ronden
        [release] Rechtsklik om deze release af te ronden
       *[hotfix] Rechtsklik om deze hotfix af te ronden
    }

panels-finish = { $branch } afronden
panels-stop-tracking = Tracking van { $pattern } stoppen
panels-another-user = Een andere gebruiker
panels-you = Jij
panels-locked-by = Vergrendeld door { $owner }
panels-unlock = Ontgrendel { $file }
panels-force-unlock = Forceer ontgrendelen
panels-force-unlock-2 = Forceer ontgrendelen
panels-force-unlock-this-file = Dit bestand forceren?
panels-remove-the-git-lfs-lock-on = Verwijder de Git LFS lock op { $file }?
panels-could-not-verify-git-lfs-locks = Kon Git LFS locks niet verifiëren.
panels-no-patterns-tracked-yet-right-click = Er zijn nog geen patronen gevolgd. Rechtsklik een bestand om het type met LFS te volgen.
panels-stashes-heading = Stashes
panels-patches-heading = PATCHES
panels-save-uncommitted-changes-as-a-patch = Niet-vastgelegde wijzigingen opslaan als patch…
panels-apply-a-patch-file = Een patchbestand toepassen…
panels-share-a-private-patch = Een privépatch delen…
panels-teams-heading = TEAMS
panels-checking-for-conflicts = Conflictcontrole…
panels-conflict-prevention-is-off-for-this = Conflictpreventie is uitgeschakeld voor deze repository.
panels-merge-target = Samenvoegen doel  { $target }
panels-last-checked = Laatst gecontroleerd  { $time }
panels-no-conflicts-in-the-committed-changes = Geen conflicten in de vastgelegde wijzigingen.
panels-potential-conflicts-in-committed-changes-pick = Potentiële conflicten in vastgelegde wijzigingen. Kies een bestand om beide tips te vergelijken.
panels-compare = Vergelijken
panels-compare-with = Vergelijk { $file } met { $target }
panels-compare-2 = Vergelijk { $file } met andere
panels-tags-heading = Tags
panels-add-submodule = Submodule toevoegen
panels-submodules-heading = SUBMODULES
panels-this-submodule-is-in-sync-with = Deze submodule is in-sync met uw repository.
panels-this-submodule-is-out-of-sync = Deze submodule is niet gesynchroniseerd met uw Repository.
panels-your-submodule-directory-has-not-been = Uw submodule directory is niet geïnitialiseerd.
panels-this-submodule-has-a-conflict = Deze submodule heeft een conflict.
panels-inspect-submodule = Submodule inspecteren
panels-open-submodule = Submodule openen: { $path }
panels-initialize = Initialise { $path }
panels-update = { $path } bijgewerkt
panels-delete-this-submodule = Verwijder deze submodule
panels-remove-2 = Verwijderen
panels-remove-local-changes-must-be-committed = Verwijder { $path }? Lokale wijzigingen moeten eerst worden gecommitteerd, gestashed of opgeslagen.
panels-remove-this-submodule = Deze submodule verwijderen?
panels-upstream-gone = Upstream verdwenen
panels-hide-in-the-graph = Verberg in de grafiek
panels-show-in-the-graph = Toon in de grafiek
panels-the-upstream-branch-no-longer-exists = De upstream branch { $upstream } bestaat niet langer lokaal. Fetch met pruning of stel een nieuwe upstream in.
panels-checked-out = Uitgecheckt
panels-double-click-to-open-its-worktree = Dubbelklik om werkboom te openen
panels-double-click-to-check-out-and = Dubbelklik om de lokale tak uit te checken en snel vooruit te gaan als deze achterloopt
panels-double-click-to-checkout = Dubbelklik om uit te checken

panels-hide-all =
    { $what ->
        [local] Verberg alle lokale branches
        [remote] Verberg alle remotes
       *[tag] Alle tags verbergen
    }

panels-show-all =
    { $what ->
        [local] Toon alle lokale branches
        [remote] Toon alle remotes
       *[tag] Alle tags tonen
    }

panels-local = Lokaal
panels-remote = Remote
panels-pull-requests-2 = Pull requests
panels-teams = Teams
panels-expand-panel-ctrl-j = Paneel uitvouwen (Ctrl+J)
panels-focus-section = Focus { $section } sectie
panels-restore-sidebar-sections = Zijbalksecties herstellen
panels-no-matching-files = Geen overeenkomende bestanden.
panels-this-folder-is-empty = Deze map is leeg.
panels-loading-files = Bestanden worden geladen…
panels-all-changes = Alle wijzigingen bekijken
panels-tracked-changes-only = Alleen bijgehouden wijzigingen
panels-keep-staged-changes = Klaargezette wijzigingen behouden
panels-untracked-files-only = Alleen niet-gevolgde bestanden
panels-include-staged-unstaged-and-untracked-files = Neem gestagede, niet-klaargezette en niet-getraceerde bestanden op.
panels-new-untracked-files-stay-in-the = Nieuwe niet-getraceerde bestanden blijven in de werkmap.
panels-stash-changes-and-new-files-while = Stash wijzigingen en nieuwe bestanden terwijl de klaargezette wijzigingen behouden blijven.
panels-leave-tracked-edits-and-the-index = Laat de gevolgde wijzigingen en de index intact.

panels-a-file-with-staged-and-unstaged =
    { "" }
    Een bestand met klaargezette en niet-klaargezette wijzigingen verschijnt in beide tellers.

panels-discard-summary =
    { $count ->
        [one] { $count } bestand beïnvloed
       *[other] { $count } bestanden beïnvloed
    }

    Klaargezet  { $staged }
    Niet klaargezet  { $unstaged }
    Niet gevolgd  { $untracked }{ $overlap }

    Gebruik Undo of de discard backup in Actions om de bestanden te herstellen.

panels-resolve-the-files-to-keep-the = Los de bestanden op om de opnieuw toegepaste wijzigingen te behouden.
panels-stash-pop-stopped-on-conflicts = Stash pop gestopt op conflicten
panels-stash-apply-stopped-on-conflicts = Stash toepassen gestopt op conflicten
panels-resolve-the-files-on-the-new = Los de bestanden op de nieuwe branch op.
panels-stash-branch-stopped-on-conflicts = Stash-tak gestopt op conflicten
panels-pull-completed-with-autostash-conflicts = Pull voltooid met autostash conflicten
panels-the-upstream-changes-are-on-the = De upstream wijzigingen zijn op de branch. Los de lokale wijzigingen op die Git opnieuw heeft toegepast.
panels-other-conflicts-remain = Andere conflicten blijven bestaan
panels-stash-conflicts-resolved = Stash conflicten opgelost

panels-recovery-summary =
    { $scope ->
        [stash] Stash paden · { $unresolved } onopgelost · { $staged } klaargezet · { $unstaged } niet-klaargezet
       *[conflict] Conflict paden · { $unresolved } onopgelost · { $staged } klaargezet · { $unstaged } niet-klaargezet
    }

panels-retained-stash = Behoud stash · { $sha }· { $message }
panels-check-stashes-for-the-copy-git = Controleer Stashes voor de kopie Git die na het conflict is opgeslagen.
panels-the-original-stash-is-absent-from = De originele stash ontbreekt uit de huidige stashlijst.

panels-review-resolved-stash-paths =
    { $count ->
        [one] Bekijk { $count } opgelost pad en eventuele andere opnieuw toegepaste wijzigingen voordat u de stash vastlegt of verwijdert.
       *[other] Bekijk { $count } opgeloste paden en eventuele andere opnieuw toegepaste wijzigingen voordat u de stash vastlegt of verwijdert.
    }

panels-review-stash = Beoordeel Stash nu
panels-dismiss = Wegnemen
panels-partially-staged = Gedeeltelijk klaargezet
panels-partially-staged-2 = { $path } (Gedeeltelijk klaargezet)

panels-partially-staged-this-file-has-staged =
    { "" }
    Deels klaargezet · Dit bestand heeft klaargezette en niet-klaargezette wijzigingen.

panels-collapse-all = Alles samenvouwen
panels-expand-all = Alles uitvouwen

panels-file-changes-in-working-directory =
    { $count ->
        [one] { $count } bestandswijziging in werkmap
       *[other] { $count } bestandswijzigingen in de werkmap
    }

panels-view-changes = Wijzigingen bekijken
panels-back-to-history = Terug naar Geschiedenis
panels-move-to-bottom = Naar onderkant verplaatsen
panels-move-to-right = Naar rechts verplaatsen
panels-recompose-with-ai = Herstellen met AI
panels-sorted-by-path-click-to-sort = Gesorteerd op pad (klik om te sorteren op status)
panels-sorted-by-status-click-to-sort = Gesorteerd op status (klik om te sorteren op pad)
panels-path = Pad
panels-tree = Boom
panels-resolve-the-conflicts-or-abort-the = Los de conflicten op of annuleer de bewerking voordat u de wijzigingen verwijdert.
panels-checking-discard = De wijzigingen controleren om te verwijderen…
panels-review-discard = Review verwijderen
panels-discard-all = Alles verwijderen
panels-discard-all-changes = Alle wijzigingen verwijderen?
panels-cannot-preview-discard = Kan niet bekijken, verwerp
panels-check-again = Controleer opnieuw
panels-close = Sluiten
panels-pulled-branch = Gepulde branch
panels-stashed-local-changes = Lokale wijzigingen gestashed
panels-current-changes = De huidige wijzigingen
panels-stashed-changes = Wijzigingen in de stash
panels-discard-all-changes-2 = Alle wijzigingen verwerpen

panels-file-changes-on-branch =
    { $count ->
        [one] { $count } file wijziging op
       *[other] { $count } bestandswijzigingen op
    }

panels-compose-commits-with-ai = Compose commits met AI
panels-conflicts-in-progress = Conflicten in uitvoering

panels-file-conflicts-were-found =
    { $count ->
        [one] Er is een bestandsconflict gevonden
       *[other] { $count } bestandsconflicten zijn gevonden
    }

panels-conflicted-files = Conflicterende bestanden ({ $count })
panels-mark-all-resolved = Markeer alles als opgelost
panels-current = Huidige
panels-incoming = Inkomend
panels-take-current = Huidige versie gebruiken ({ $branch })
panels-take-incoming = Inkomende versie gebruiken ({ $branch })
panels-open-in-the-merge-tool = Openen in het samenvoeggereedschap
panels-mark-resolved = Opgelost markeren
panels-filter-changed-files = Filter gewijzigde bestanden
panels-clear = Duidelijk
panels-files-shown-of-total = { $label } ({ $shown } van { $total })
panels-unstaged-files = Niet-klaargezette bestanden
panels-stage-all-including-hidden = Klaarzetten alle wijzigingen, inclusief bestanden die verborgen zijn door de filter
panels-stage-all = Alles klaarzetten
panels-stage-all-changes = Alles klaarzetten
panels-no-unstaged-changes = Geen niet-klaargezette wijzigingen
panels-no-unstaged-files-match-the-filter = Geen niet-klaargezette bestanden matchen met de filter
panels-working-directory-clean = Werkdirectory schoon
panels-stage-file = Bestand klaarzetten
panels-staged-files = Klaargezette bestanden
panels-unstage-all-including-hidden = Niet-klaargezet alle wijzigingen, inclusief bestanden die verborgen zijn door de filter
panels-unstage-all = Alles uit de index halen
panels-unstage-all-changes = Alles uit de index halen
panels-unstage-file = Bestand uit de index halen
panels-no-staged-files-match-the-filter = Geen staged bestanden komen overeen met het filter
panels-commit = Commit
panels-patch = Patch
panels-stash = Stash
panels-amend-previous-commit-option = Vorige commit wijzigen
panels-generate-a-commit-message-with-ai = Genereer een commit bericht met AI
panels-review-ai-context = Beoordeel AI Context…
panels-could-not-generate-a-commit-message = Kon een commitboodschap niet genereren. { $error }
panels-copy-error = Kopieer fout
panels-ai-settings = AI-instellingen
panels-share-your-uncommitted-changes-as-a = Deel je niet-gecommitteerde wijzigingen als een .patch bestand, zonder een branch te pushen. Niet-getrackte bestanden moeten eerst worden gestaged, maar iedereen kan ze toepassen met GitCraft of git apply.
panels-stash-title = Stash titel
panels-name-the-stash-with-ai = Noem de stash met AI
panels-commit-options = Commit opties
panels-compose-with-ai = Compose met AI
panels-split-your-changes-into-focused-commits = Splits je wijzigingen in gerichte commits met AI
panels-explain-the-working-changes-with-ai = Leg de veranderingen in het werk uit met AI
panels-unavailable = Niet beschikbaar
panels-git-default-key = Git standaardsleutel
panels-off = Uit
panels-author = Auteur · { $author }
panels-this-amend-keeps-as-the-author = Dit amendement houdt { $author } als auteur.
panels-signing = Ondertekenen · { $signing }

panels-effective-git-signing-configuration-for-this =
    Effectieve Git-ondertekeningsconfiguratie voor deze werkboom
    { $signing }

panels-reading-git-identity = Git identiteit lezen…
panels-push-after-committing = Push na committen
panels-co-authors = Co-auteurs:
panels-adds-a-co-authored-by-line = Voegt per persoon een Co-authored-by-regel toe (scheid meerdere personen met komma’s)
panels-name-email = Naam <email>, …
panels-skip-git-hooks = Git hooks overslaan
panels-add-a-signed-off-by-trailer = Een Signed-off-by trailer toevoegen met je Git identiteit
panels-sign-off-dco = Verklaring toevoegen (DCO, Signed-off-by)
panels-amend-message-only = Alleen bericht wijzigen
panels-staged-unstaged-stay = { $staged } klaargezet · { $unstaged } niet-klaargezet blijven
panels-commit-includes-the-staged-changes-unstaged = Commit bevat de klaargezette wijzigingen. Niet-klaargezette bewerkingen en niet-getrackte bestanden blijven in de werkmap.
panels-scope = Werkingssfeer
panels-waiting-for-git = Wachten op Git
panels-no-tracked-changes-for-a-patch = Geen bijgehouden wijzigingen voor een patch
panels-save-patch = Patch opslaan
panels-no-changes-in-this-scope = Geen wijzigingen in dit bereik

panels-stash-changes-to-files =
    { $count ->
        [one] Stash Wijzigingen naar { $count } Bestand
       *[other] Stash Wijzigingen naar { $count } Bestanden
    }

panels-resolve-conflicts-to-commit =
    { $count ->
        [one] Los { $count } conflict op om te committen
       *[other] Los { $count } conflicten op om te committen
    }

panels-commit-and-merge = Commit en Merge
panels-no-changes-to-commit = Geen Wijzigingen voor Commit
panels-stage-files-to-commit = Klaarzetten Bestanden voor Commit
panels-type-a-message-to-commit = Typ een bericht om te committen
panels-amend-previous-commit = Vorige commit wijzigen
panels-amend-previous-commit-and-push = Vorige commit en push wijzigen

panels-commit-changes-to-files =
    { $count ->
        [one] Commit Wijzigingen naar { $count } Bestand
       *[other] Commit Wijzigingen naar { $count } Bestanden
    }

panels-commit-changes-to-files-and-push =
    { $count ->
        [one] Wijzigingen vastleggen in { $count } bestand en pushen
       *[other] Wijzigingen vastleggen in { $count } bestanden en pushen
    }

panels-wait-for-the-running-commit-to = Wacht tot de lopende commit is afgerond voordat u opnieuw committeert.
panels-resolve-and-stage-every-conflicted-file = Los en stageer elk geconflicteerd bestand voordat je committeert.
panels-amend-a-published-commit = Een gepubliceerde commit wijzigen?
panels-this-commit-is-already-on-its = Deze commit is al op zijn upstream branch, het aanpassen ervan verandert zijn ID en kan een force push vereisen.
panels-amend-commit = Commit wijzigen
panels-filter-visible-files = Zichtbare bestanden filteren
panels-retry-folder-load = Herlaad map
panels-submodule-at = Submodule op { $commit }
panels-this-path-contains-bytes-outside-utf = Dit pad bevat bytes buiten UTF-8 en kan niet worden geopend.
panels-loading-commit = Commit wordt geladen…
panels-commit-label = Commit:
panels-copy-commit-sha = Kopieer commit sha
panels-close-esc = Sluiten (Esc)
panels-explain-this-commit-with-ai = Leg deze commit uit met AI
panels-verified-signature = Geverifieerde handtekening
panels-bad-signature = Slechte handtekening
panels-valid-signature-unknown-trust = Geldige handtekening, onbekende vertrouwensrelatie
panels-expired-signature = Verlopen handtekening
panels-signature-key-expired = Handtekeningsleutel verlopen
panels-signature-key-revoked = Handtekeningsleutel ingetrokken
panels-signature-could-not-be-checked = Handtekening kon niet worden gecontroleerd
panels-authored-date = Geschreven { $date }
panels-based-on = Gebaseerd op
panels-parent = Ouder
panels-more-parents = +{ $count } meer
panels-compare-with-2 = Vergelijk met
panels-parent-2 = Ouder { $number } · { $sha }
panels-delete-reviewed-stash = Verwijder Gereviseerde Stash
panels-delete-the-saved-copy-after-reviewing = Verwijder de opgeslagen kopie na het bekijken van de bestanden
panels-resolve-the-conflicts-first = Los eerst de conflicten op
panels-modified-count = { $count } gewijzigd
panels-added-count = + { $count } toegevoegd
panels-deleted-count = − { $count } geschrapt
panels-files = Bestanden
panels-include-unchanged-files = Onveranderde bestanden opnemen
panels-browse-every-file-in-this-commit = Blader door elk bestand in deze commit, inclusief bestanden die niet zijn gewijzigd
panels-loading-files-2 = Bestanden worden geladen…
panels-no-file-changes-to-show = Geen bestandswijzigingen te tonen.
panels-the-stash-or-conflict-state-changed = De stash of conflictstatus is gewijzigd. Controleer deze nogmaals voordat u verwijdert.
panels-delete-the-saved-stash-after-reviewing = De opgeslagen stash { $sha } ({ $message }) verwijderen na het bekijken van de opnieuw toegepaste bestanden?
panels-delete-reviewed-stash-2 = Verwijder beoordeelde stash?
panels-delete-stash = Stash verwijderen
panels-resolve-the-current-conflicts-before-deleting = Los de huidige conflicten op voordat je de opgeslagen stash verwijdert.
panels-compare-with-upstream = Vergelijk met upstream
panels-viewing-diff-between-a-commit-and = Verschil bekijken tussen een commit en de WIP
panels-combined-changes = Gecombineerde wijzigingen
panels-viewing-diff-between-2-commits = Verschil tussen 2 commits bekijken
panels-close-comparison-esc = Sluit vergelijking (Esc)
panels-from = Vanaf
panels-to = Naar
panels-working-directory = Werkmap
panels-copy = Kopie { $sha }
panels-the-upstream-is-a-local-branch = De stroomopwaartse is een lokale tak.
panels-comparison-uses-a-snapshot-of-fetch = Vergelijking gebruikt een snapshot van { $remote }. Fetchstatus op het moment van verzoek: { $status }
panels-swap-endpoints = Eindpunten wisselen

panels-files-changed =
    { $count ->
        [one] { $count } bestand gewijzigd
       *[other] { $count } bestanden gewijzigd
    }

panels-clear-selection-esc = Selectie wissen (Esc)
panels-selected-commit-actions = Geselecteerde commit-acties
panels-interactive-rebase = Interactieve rebase

panels-drop-commits =
    { $count ->
        [one] Verwijder { $count } commit
       *[other] Verwijder { $count } commits
    }

panels-commits-selected =
    { $count ->
        [one] { $count } commit geselecteerd
       *[other] { $count } commits geselecteerd
    }

panels-select-consecutive-commits-to-see-their = Selecteer opeenvolgende commits om hun gecombineerde wijzigingen te zien.
panels-commit-summary = Samenvatting van commit
panels-description = Beschrijving
panels-no-spelling-suggestions = Geen spellingsuggesties
