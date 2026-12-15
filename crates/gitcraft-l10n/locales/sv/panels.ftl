panels-ai-notes = AI anteckningar ({ $count })
panels-local-branches = Lokala grenar
panels-remotes = Fjärrarkiv
panels-worktrees = Arbetsträd
panels-stashes = Undanlagda ändringar
panels-patches = Patchar
panels-pull-requests = Pull-förfrågningar
panels-issues = Ärenden
panels-teams-and-conflict-prevention = Team och konfliktförebyggande
panels-tags = Taggar
panels-submodules = Undermoduler
panels-sidebar-sections = Avsnitt i sidofältet
panels-choose-which-sections-appear-and-set = Välj vilka avsnitt som ska visas och ställ in deras ordning. Aktiva varningar kan ta tillbaka ett avsnitt.

panels-move-section =
    { $direction ->
        [up] Flytta { $section } uppåt
       *[down] Flytta { $section } nedåt
    }

panels-reset-to-default = Återställ till standard
panels-done = Klart
panels-collapse-panel-ctrl-j = Fäll ihop panel (Ctrl+J)
panels-agents = Agenter
panels-list = Lista
panels-loading = Laddar…
panels-viewing = Visning
panels-customize-sidebar-sections = Anpassa sidofältsavsnitt
panels-filter-ctrl-alt-f = Filtrera (Ctrl + Alt + f)
panels-clean-up-local-branches = Städa upp lokala grenar
panels-local-heading = Lokal
panels-add-a-remote = Lägg till en fjärrkontroll
panels-remote-heading = Fjärrarkiv
panels-fetch = Hämta { $remote }
panels-remote-details-for = Fjärrkontrolldetaljer för { $remote }
panels-open-remote = Öppna fjärrkontroll: { $remote }
panels-hide-all-remote-branches = Dölj alla { $remote } filialer
panels-show-all-remote-branches = Visa alla { $remote } filialer
panels-remove = Ta bort { $remote }
panels-add-a-new-worktree = Lägg till ett nytt arbetsträd
panels-worktrees-heading = Arbetsträd
panels-main-worktree = Huvudarbets-träd
panels-open-worktree = Öppna arbets-träd
panels-lock-worktree = Lås arbets-träd
panels-unlock-worktree = Lås upp arbets-träd
panels-remove-worktree = Ta bort arbets-träd
panels-remove-worktree-and-delete-branch = Ta bort arbets-träd och radera gren…
panels-gitflow-settings = Inställningar för Gitflow
panels-start-feature = Starta funktion
panels-start-hotfix = Starta snabbkorrigering
panels-start-release = Starta utgåva

panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] Högerklicka för att avsluta den här funktionen
        [release] Högerklicka för att avsluta denna release
       *[hotfix] Högerklicka för att avsluta den här snabbkorrigeringen
    }

panels-finish = Slutför { $branch }
panels-stop-tracking = Sluta spåra { $pattern }
panels-another-user = En annan användare
panels-you = Du
panels-locked-by = Låst av { $owner }
panels-unlock = Lås upp { $file }
panels-force-unlock = Tvinga upplås
panels-force-unlock-2 = Tvinga upplås
panels-force-unlock-this-file = Tvinga upplåsning av denna fil?
panels-remove-the-git-lfs-lock-on = Ta bort Git LFS-låset på { $file }?
panels-could-not-verify-git-lfs-locks = Det gick inte att verifiera Git LFS-lås.
panels-no-patterns-tracked-yet-right-click = Inga mönster spåras ännu. Högerklicka på en fil för att spåra dess typ med LFS.
panels-stashes-heading = Undanlagda ändringar
panels-patches-heading = PATCHAR
panels-save-uncommitted-changes-as-a-patch = Spara ofärdiga ändringar som en patch…
panels-apply-a-patch-file = Använda en patchfil…
panels-share-a-private-patch = Dela ett privat tillägg…
panels-teams-heading = TEAM
panels-checking-for-conflicts = Kontrollera konflikter…
panels-conflict-prevention-is-off-for-this = Konfliktförebyggande är avstängt för detta arkiv.
panels-merge-target = Slå ihop mål { $target }
panels-last-checked = Senast kontrollerad  { $time }
panels-no-conflicts-in-the-committed-changes = Inga konflikter i de inlämnade ändringarna.
panels-potential-conflicts-in-committed-changes-pick = Potentiella konflikter i inlämnade ändringar. Välj en fil för att jämföra båda tipsen.
panels-compare = Jämför
panels-compare-with = Jämför { $file } med { $target }
panels-compare-2 = Jämför { $file } produkter
panels-tags-heading = Taggar
panels-add-submodule = Lägg till undermodul
panels-submodules-heading = Undermoduler
panels-this-submodule-is-in-sync-with = Denna undermodul är synkroniserad med ditt förråd.
panels-this-submodule-is-out-of-sync = Denna undermodul är inte synkroniserad med ditt arkiv.
panels-your-submodule-directory-has-not-been = Din undermodulkatalog har inte initierats.
panels-this-submodule-has-a-conflict = Denna undermodul har en konflikt.
panels-inspect-submodule = Inspektera undermodul
panels-open-submodule = Öppna undermodul: { $path }
panels-initialize = Initialisera { $path }
panels-update = Uppdatering { $path }
panels-delete-this-submodule = Ta bort denna undermodul
panels-remove-2 = Ta bort
panels-remove-local-changes-must-be-committed = Ta bort { $path }? Lokala ändringar måste först vara commitade, lagda undan eller backa upp.
panels-remove-this-submodule = Ta bort denna undermodul?
panels-upstream-gone = Upstream borta
panels-hide-in-the-graph = Dölj i grafen
panels-show-in-the-graph = Visa i grafen
panels-the-upstream-branch-no-longer-exists = Den uppströmsgrenen { $upstream } existerar inte längre lokalt. Hämta med pruning eller sätt en ny uppströmsgren.
panels-checked-out = Utcheckat
panels-double-click-to-open-its-worktree = Dubbelklicka för att öppna dess arbets-träd
panels-double-click-to-check-out-and = Dubbelklicka för att checka ut och snabbspola framåt den lokala grenen om den ligger bakom
panels-double-click-to-checkout = Dubbelklicka för att växla

panels-hide-all =
    { $what ->
        [local] Dölj alla lokala filialer
        [remote] Dölj alla fjärrkontroller
       *[tag] Dölj alla taggar
    }

panels-show-all =
    { $what ->
        [local] Visa alla lokala grenar
        [remote] Visa alla remoter
       *[tag] Visa alla taggar
    }

panels-local = Lokal
panels-remote = Fjärrarkiv
panels-pull-requests-2 = Pull-förfrågningar
panels-teams = Team
panels-expand-panel-ctrl-j = Expandera panelen (Ctrl+J)
panels-focus-section = Focus { $section } sektion
panels-restore-sidebar-sections = Återställ sidsektioner
panels-no-matching-files = Inga matchande filer.
panels-this-folder-is-empty = Den här mappen är tom.
panels-loading-files = Laddar filer…
panels-all-changes = Alla ändringar
panels-tracked-changes-only = Endast spårade ändringar
panels-keep-staged-changes = Behåll förberedda ändringar
panels-untracked-files-only = Endast ospårade filer
panels-include-staged-unstaged-and-untracked-files = Inkludera förberedda, oförberedda och ospårade filer.
panels-new-untracked-files-stay-in-the = Nya ospårade filer stannar kvar i arbetsmappen.
panels-stash-changes-and-new-files-while = Lägg undan ändringar och nya filer samtidigt som förberedda ändringar behålls kvar.
panels-leave-tracked-edits-and-the-index = Lämna spårade redigeringar och indexet på plats.

panels-a-file-with-staged-and-unstaged =
    { "" }
    En fil med förberedda och oförberedda ändringar visas i båda räkningarna.

panels-discard-summary =
    { $count ->
        [one] { $count } fil påverkad
       *[other] { $count } filer påverkad
    }

    Förberedda  { $staged }
    Oförberedda  { $unstaged }
    Ospårade  { $untracked }{ $overlap }

    Använd ”{ app-undo }” eller säkerhetskopian av de kasserade ändringarna under Åtgärder för att återställa filerna.

panels-resolve-the-files-to-keep-the = Lös filerna för att behålla de återanvända ändringarna.
panels-stash-pop-stopped-on-conflicts = Stash pop stoppade på konflikter
panels-stash-apply-stopped-on-conflicts = Stash applicerar stoppat på konflikter
panels-resolve-the-files-on-the-new = Lös filerna på den nya grenen.
panels-stash-branch-stopped-on-conflicts = Stash-grenen stoppades på konflikter
panels-pull-completed-with-autostash-conflicts = Pull slutförd med autostash konflikter
panels-the-upstream-changes-are-on-the = Uppströmsändringarna finns på grenen. Lös de lokala ändringarna som Git återanvänt.
panels-other-conflicts-remain = Andra konflikter kvarstår
panels-stash-conflicts-resolved = Stash konflikter lösta

panels-recovery-summary =
    { $scope ->
        [stash] Lägg undanade filer · { $unresolved } oavslutade · { $staged } förberedda · { $unstaged } oförberedda
       *[conflict] Konfliktfiler · { $unresolved } oavslutade · { $staged } förberedda · { $unstaged } oförberedda
    }

panels-retained-stash = Behållen lägg undan · { $sha }· { $message }
panels-check-stashes-for-the-copy-git = Kontrollera Stashar för kopian Git sparade efter konflikten.
panels-the-original-stash-is-absent-from = Originalet är frånvarande från den aktuella Stash-listan.

panels-review-resolved-stash-paths =
    { $count ->
        [one] Granska { $count } löst väg och eventuella andra tillämpade ändringar innan du commitar eller tar bort Stash.
       *[other] Granska { $count } lösta vägar och eventuella andra tillämpade ändringar innan du commitar eller tar bort Stash.
    }

panels-review-stash = Lämna omdöme om Stash
panels-dismiss = Stäng
panels-partially-staged = Delvis förberedd
panels-partially-staged-2 = { $path } (Delvis förberedd)

panels-partially-staged-this-file-has-staged =
    { "" }
    Delvis förberedda · Denna fil har förberedda och oförberedda ändringar.

panels-collapse-all = Sammanfäll allt
panels-expand-all = Expandera alla

panels-file-changes-in-working-directory =
    { $count ->
        [one] { $count } filändring i arbetskatalogen
       *[other] { $count } filändringar i arbetskatalogen
    }

panels-view-changes = Visa ändringar
panels-back-to-history = Tillbaka till Historik
panels-move-to-bottom = Flytta till botten
panels-move-to-right = Flytta till höger
panels-recompose-with-ai = Komponera om med AI
panels-sorted-by-path-click-to-sort = Sorterat efter sökväg (klicka för att sortera efter status)
panels-sorted-by-status-click-to-sort = Sorterat efter status (klicka för att sortera efter sökväg)
panels-path = Sökväg
panels-tree = Träd
panels-resolve-the-conflicts-or-abort-the = Lös konflikterna eller avbryt operationen innan du kastar bort ändringarna.
panels-checking-discard = Kontrollera ändringarna som ska kasseras…
panels-review-discard = Kassera granskning
panels-discard-all = Kassera allt
panels-discard-all-changes = Släng alla ändringar?
panels-cannot-preview-discard = Kan inte förhandsgranska kassera
panels-check-again = Kontrollera igen
panels-close = Stäng
panels-pulled-branch = Hämtad gren
panels-stashed-local-changes = Lägg undan lokala ändringar
panels-current-changes = Aktuella ändringar
panels-stashed-changes = Undanlagda ändringar
panels-discard-all-changes-2 = Förkasta alla ändringar

panels-file-changes-on-branch =
    { $count ->
        [one] { $count } filbyte på
       *[other] { $count } filändringar på
    }

panels-compose-commits-with-ai = Komponera commits med AI
panels-conflicts-in-progress = Konflikter i process

panels-file-conflicts-were-found =
    { $count ->
        [one] En filkonflikt hittades
       *[other] { $count } filkonflikter hittades
    }

panels-conflicted-files = Konfliktfiler ({ $count })
panels-mark-all-resolved = Markera alla som lösta
panels-current = Nuvarande
panels-incoming = Inkommande
panels-take-current = Använd aktuell version ({ $branch })
panels-take-incoming = Använd inkommande version ({ $branch })
panels-open-in-the-merge-tool = Öppna i sammanfogningsverktyget
panels-mark-resolved = Märk som löst
panels-filter-changed-files = Filtrera ändrade filer
panels-clear = Rensa
panels-files-shown-of-total = { $label } ({ $shown } av { $total })
panels-unstaged-files = Oförberedda filer
panels-stage-all-including-hidden = Förbered alla ändringar, inklusive filer dolda av filtret
panels-stage-all = Förbered alla
panels-stage-all-changes = Förbered alla
panels-no-unstaged-changes = Inga oförberedda ändringar
panels-no-unstaged-files-match-the-filter = Inga oförberedda filer matchar filtret
panels-working-directory-clean = Arbetskatalog ren
panels-stage-file = Förbered fil
panels-staged-files = Förberedda filer
panels-unstage-all-including-hidden = Avförbered alla ändringar, inklusive filer dolda av filtret
panels-unstage-all = Ångra all förberedelse
panels-unstage-all-changes = Ångra all förberedelse
panels-unstage-file = Ångra förberedelse av fil
panels-no-staged-files-match-the-filter = Inga förberedda filer matchar filtret
panels-commit = Incheckning
panels-patch = Patch
panels-stash = Lägg undan
panels-amend-previous-commit-option = Ändra föregående commit
panels-generate-a-commit-message-with-ai = Generera ett commit-meddelande med AI
panels-review-ai-context = Granska AI-sammanhang…
panels-could-not-generate-a-commit-message = Kunde inte generera ett incheckningsmeddelande. { $error }
panels-copy-error = Kopieringsfel
panels-ai-settings = AI-inställningar
panels-share-your-uncommitted-changes-as-a = Dela dina ocommitteda ändringar som en .patch-fil, utan att skicka en gren. Ospårade filer måste förberedas först. Vem som helst kan tillämpa den med GitCraft eller git apply.
panels-stash-title = Stash titel
panels-name-the-stash-with-ai = Namnge läggundanhållningen med AI
panels-commit-options = Alternativ för commit
panels-compose-with-ai = Komponera med AI
panels-split-your-changes-into-focused-commits = Dela upp dina ändringar i fokuserade incheckningar med AI
panels-explain-the-working-changes-with-ai = Förklara de arbetsförändringar som sker med AI
panels-unavailable = Ej tillgänglig
panels-git-default-key = Git standardnyckel
panels-off = Av
panels-author = Författare · { $author }
panels-this-amend-keeps-as-the-author = Denna amend behåller { $author } som författare.
panels-signing = Signerar · { $signing } gånger

panels-effective-git-signing-configuration-for-this =
    Effektiv Git-signeringkonfiguration för detta arbetsträd
    { $signing }

panels-reading-git-identity = Läsa Git-identitet…
panels-push-after-committing = Push efter commit
panels-co-authors = Medförfattare:
panels-adds-a-co-authored-by-line = Lägger till en Co-authored-by-rad per person (separera flera personer med kommatecken)
panels-name-email = Namn <e-postadress>, …
panels-skip-git-hooks = Hoppa över Git-krokar
panels-add-a-signed-off-by-trailer = Lägg till en Signed-off-by-trailer med din Git-identitet
panels-sign-off-dco = Lägg till ursprungsintyg (DCO, Signed-off-by)
panels-amend-message-only = Ändra endast meddelande
panels-staged-unstaged-stay = { $staged } förberedda · { $unstaged } oförberedda stannar
panels-commit-includes-the-staged-changes-unstaged = Incheckningen inkluderar de förberedda filerna. Oförberedda ändringar och icke-spårade filer finns kvar i arbetsmappningen.
panels-scope = Tillämpningsområde
panels-waiting-for-git = Väntar på Git
panels-no-tracked-changes-for-a-patch = Inga spårade ändringar för en patch
panels-save-patch = Spara Patch
panels-no-changes-in-this-scope = Inga ändringar i detta omfång

panels-stash-changes-to-files =
    { $count ->
        [one] Lägg undan ändringar till { $count } fil
       *[other] Lägg undan ändringar till { $count } filer
    }

panels-resolve-conflicts-to-commit =
    { $count ->
        [one] Lös { $count } konflikt till incheckning
       *[other] Lös { $count } konflikter till incheckning
    }

panels-commit-and-merge = Incheckning och Slå ihop
panels-no-changes-to-commit = Inga ändringar att inchecka
panels-stage-files-to-commit = Förbered filer till incheckning
panels-type-a-message-to-commit = Ange ett meddelande till incheckning
panels-amend-previous-commit = Ändra föregående commit
panels-amend-previous-commit-and-push = Ändra föregående commit och push

panels-commit-changes-to-files =
    { $count ->
        [one] Inchecka ändringar till { $count } fil
       *[other] Inchecka ändringar till { $count } filer
    }

panels-commit-changes-to-files-and-push =
    { $count ->
        [one] Inchecka ändringar till { $count } fil och Skicka
       *[other] Inchecka ändringar till { $count } filer och Skicka
    }

panels-wait-for-the-running-commit-to = Vänta tills den körande incheckningen är klar innan du incheckar igen.
panels-resolve-and-stage-every-conflicted-file = Lös och förbered varje konfliktfil innan du incheckar.
panels-amend-a-published-commit = Ändra en publicerad commit?
panels-this-commit-is-already-on-its = Denna commit är redan på sin uppströmsgren, att ändra den ändrar dess ID och kan kräva en force push.
panels-amend-commit = Ändra incheckning
panels-filter-visible-files = Filtrera synliga filer
panels-retry-folder-load = Försök ladda om mapp
panels-submodule-at = Undermodul vid { $commit }
panels-this-path-contains-bytes-outside-utf = Sökvägen innehåller byte utanför UTF-8 och kan inte öppnas.
panels-loading-commit = Laddar commit…
panels-commit-label = Incheckning:
panels-copy-commit-sha = Kopiera commit sha
panels-close-esc = Stäng (Esc)
panels-explain-this-commit-with-ai = Förklara denna commit med AI
panels-verified-signature = Verifierade signaturer
panels-bad-signature = Dålig signatur
panels-valid-signature-unknown-trust = Giltig signatur, okänt förtroende
panels-expired-signature = Signatur som har gått ut
panels-signature-key-expired = Signaturnyckeln har upphört att gälla
panels-signature-key-revoked = Signaturnyckel återkallad
panels-signature-could-not-be-checked = Signaturen kunde inte kontrolleras
panels-authored-date = skapad av { $date }
panels-based-on = Baserat på
panels-parent = Förälder
panels-more-parents = +{ $count } fler
panels-compare-with-2 = Jämför med
panels-parent-2 = Förälder { $number } · { $sha }
panels-delete-reviewed-stash = Ta bort omdömet Stash
panels-delete-the-saved-copy-after-reviewing = Ta bort den sparade kopian efter att du granskat filerna
panels-resolve-the-conflicts-first = Lös konflikterna först
panels-modified-count = { $count } modifierad
panels-added-count = + { $count } tillagda
panels-deleted-count = − { $count } utgår
panels-files = Filer
panels-include-unchanged-files = Inkludera oförändrade filer
panels-browse-every-file-in-this-commit = Bläddra igenom varje fil i denna commit, inklusive filer som inte ändrats
panels-loading-files-2 = Laddar filer…
panels-no-file-changes-to-show = Inga filändringar att visa.
panels-the-stash-or-conflict-state-changed = Lägg undan- eller konfliktläget har ändrats. Granska det igen innan du tar bort det.
panels-delete-the-saved-stash-after-reviewing = Ta bort den sparade stash { $sha } ({ $message }) efter att ha granskat de återanvända filerna?
panels-delete-reviewed-stash-2 = Ta bort granskad stash?
panels-delete-stash = Ta bort Stash
panels-resolve-the-current-conflicts-before-deleting = Lös de aktuella konflikterna innan du tar bort den sparade lägg-undann.
panels-compare-with-upstream = Jämför med uppströms
panels-viewing-diff-between-a-commit-and = Visa diff mellan en commit och WIP
panels-combined-changes = Kombinerade ändringar
panels-viewing-diff-between-2-commits = Visar diff mellan 2 commits
panels-close-comparison-esc = Stäng jämförelse (Esc)
panels-from = Från
panels-to = Till
panels-working-directory = Arbetskatalog
panels-copy = Kopiera { $sha }
panels-the-upstream-is-a-local-branch = Uppströms är en lokal gren.
panels-comparison-uses-a-snapshot-of-fetch = Jämförelse använder en snapshot av { $remote }. Status vid begäran om hämtning: { $status }
panels-swap-endpoints = Byta ändpunkter

panels-files-changed =
    { $count ->
        [one] { $count } fil ändrad
       *[other] { $count } filer ändrade
    }

panels-clear-selection-esc = Rensa markering (Esc)
panels-selected-commit-actions = Valda commit-åtgärder
panels-interactive-rebase = Interaktivt Rebase

panels-drop-commits =
    { $count ->
        [one] Ta bort { $count } incheckning
       *[other] Ta bort { $count } incheckningar
    }

panels-commits-selected =
    { $count ->
        [one] { $count } commit valt
       *[other] { $count } commits valda
    }

panels-select-consecutive-commits-to-see-their = Välj på varandra följande commits för att se deras kombinerade ändringar.
panels-commit-summary = Sammanfattning av commit
panels-description = Beskrivning
panels-no-spelling-suggestions = Inga stavningsförslag
