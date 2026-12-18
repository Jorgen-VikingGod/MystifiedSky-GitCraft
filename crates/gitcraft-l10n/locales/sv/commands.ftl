commands-select-a-commit-before-creating-a = Välj en commit innan du skapar en tagg.
commands-git-signs-all-tags = Git signerar alla taggar
commands-git-signs-annotated-tags = Git signerar kommenterade taggar
commands-git-tag-signing-is-off = Git-taggsignering är avstängd
commands-gits-default-key = Gits standardnyckel

commands-commit-signing-on-open =
    Incheckning { $sha }
    { $summary }

    Signera på öppen · { $signing }

commands-the-local-branch-is-no-longer = Den lokala grenen { $name } är inte längre tillgänglig.
commands-has-no-upstream-branch-configured = { $name } har ingen uppströmsgren konfigurerad.
commands-the-upstream-is-missing-locally-fetch = Den uppströms { $upstream } saknas lokalt. Hämta dess fjärr eller uppdatera grenens uppströms.
commands-unresolved-gitlink-conflict = Olöst gitlink konflikt
commands-no-checkout = Inget checkout
commands-checkout-has-local-changes = Kassan har lokala ändringar
commands-checkout-is-clean = Checkout är rent
commands-checkout-status-unavailable = Checkout status otillgänglig

commands-path-configured-url-recorded-in-parent =
    Vägen { $file }
    Konfigurerad URL { $url }

    Bokat i föräldra HEAD { $recorded }
    Förberedda filer i föräldra indexet { $staged }
    Checkat ut { $checked_out }
    { $status }

commands-submodule-details = Detaljer om undermodul
commands-leave-empty-to-inspect-only = Lämna tomt för att inspektera endast
commands-new-remote-url = Ny fjärr URL
commands-close = Stäng
commands-review-url-change = Granska URL-ändring
commands-git-will-also-synchronize-the-remote = Git kommer också att synkronisera fjärr-URL:en för denna registrerade undermodul.
commands-git-will-use-the-new-url = Git kommer att använda den nya URL:en nästa gång denna undermodul initieras.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Nuvarande
    { $url }

    Ny
    { $new_url }

    { $sync }
    Den bokade revisionen och arbetsfilerna förblir som de är.

commands-review-submodule-url-change = Granska URL-ändring för undermodul
commands-update-url = Uppdatera URL
commands-copied-to-clipboard = Kopierat till urklipp

commands-name-already-exists =
    { $kind ->
        [branch] Filialen { $name } finns redan.
       *[tag] Taggen { $name } finns redan.
    }

commands-create-branch-2 = Skapa gren
commands-create-branch-here = Skapa filial här
commands-branch-name = Grennamn
commands-create-annotated-tag = Skapa kommenterad tagg
commands-create-tag-2 = Skapa tagg
commands-reading-the-target-commit-and-tag = Läsa målinställningarna för commit och taggsignering…
commands-annotation-message = Annotationsmeddelande
commands-annotation-message-optional = Kommentarsmeddelande (valfritt)
commands-tag-name = Tagnamn
commands-enter-an-annotation-message = Ange ett anteckningsmeddelande.
commands-new-branch-name = Nytt filialnamn
commands-rename = Byt namn på { $name }
commands-rename-2 = Byt namn
commands-create-branch-from-stash = Skapa gren från stash
commands-stash-changes-and-keep-staged = Lägg undan och behåll förberedda ändringar
commands-stash-untracked-files-only-2 = Lägg bara undan ospårade filer
commands-stash-changes = Lägg undan ändringar
commands-stash-title-optional = Titel för lägg undan (valfritt)
commands-set-an-upstream-branch-before-pulling = Ställ in en uppströms gren innan du drar.
commands-choose-the-remote-branch-this-local = Välj den fjärrgren denna lokala gren ska hämta från.
commands-choose-upstream = Välj uppströms
commands-set-an-upstream-branch = Skapa en uppströms gren?
commands-compare-with-upstream = Jämför med uppströms
commands-reading-the-local-and-upstream-branch = Läsa lokala och uppströms gren tips…
commands-fetch-a-remote-to-list-its = Hämta en fjärr för att lista dess grenar.
commands-stop-tracking = Sluta spåra
commands-remote-branch-2 = Distansgren
commands-choose-an-upstream-for = Välj en uppströms för { $branch }.
commands-authors = Författare
commands-name-or-email-one-per-line = Namn eller e-post, en per rad
commands-committer-date-from-utc = Utförandedatum från (UTC)
commands-committer-date-through-utc = Incheckningsdatum genom (UTC)
commands-file-or-folder-path = Fil- eller mappsökväg
commands-changes-containing = Ändringar som innehåller
commands-added-or-removed-lines-matching-a = Tillagda eller borttagna rader som matchar ett uttryck.
commands-added-or-removed-text = Tillagd eller borttagen text
commands-content-search = Sök efter innehåll
commands-filter-commit-history = Filtrera commit-historik
commands-search-the-selected-branches-across-their = Sök i de valda grenarna genom hela deras historia, ange en författare per rad för att matcha någon av dem.
commands-save-filter = Spara filter…
commands-enter-at-least-one-history-filter = Ange minst ett historikfilter innan du sparar.
commands-saved-filters = Sparade filter…
commands-apply-filters = Använd filter
commands-filter-name = Filtrets namn
commands-save-and-apply = Spara och ansök
commands-save-history-filter = Spara historikfilter
commands-enter-a-filter-name-of-1 = Ange ett filternamn på 1 till 80 tecken.
commands-that-name-already-exists-choose-another = Namnet finns redan. Välj ett annat namn eller ta bort det sparade filtret.
commands-saved-filter = Sparat filter
commands-filters-are-saved-for-this-repository = Filter sparas för den här lagringsplatsen.
commands-saved-history-filters = Filter för sparad historik
commands-delete-saved-filter = Ta bort sparat filter
commands-apply-filter = Tillämpa filter
commands-remote-details = Fjärrkontroll detaljer · { $name }
commands-reading-remote-destinations = Läsa avlägsna destinationer…
commands-fetch = Hämta
commands-tracking-branches = Spårning av grenar
commands-no-local-branches-track-this-remote = Inga lokala filialer spårar denna fjärrkontroll.
commands-current = Nuvarande
commands-tracks = spår
commands-missing-locally = Saknas lokalt
commands-edit-remote = Redigera Fjärr
commands-fetch-url = Hämta URL
commands-name = Namn
commands-push-url = Push- URL
commands-use-gits-configured-default = Använd Gits konfigurerade standard
commands-save = Spara
commands-enter-a-fetch-url = Ange en fetch URL.
commands-remove = Ta bort { $name }?
commands-remove-2 = Ta bort
commands-the-remote-and-its-remote-tracking = Fjärrservern och dess fjärrspårningsgrenar tas bort från detta förråd, ingenting på servern ändras.
commands-create-a-new-branch-from = Skapa en ny gren från { $start }
commands-create-this-as-a-new-branch = Skapa detta som en ny gren från den utcheckade commiten
commands-folder-for-the-worktree = Mapp för arbetsträdet
commands-branch = Gren
commands-existing-branch-or-a-new-branch = befintlig gren, eller ett nytt grennamn
commands-a-worktree-is-a-second-working = Ett arbetsträd är en andra arbetsmapp för samma arkiv, med sin egen gren incheckad.
commands-create-worktree = Skapa arbetsträd
commands-checking-the-folder-and-branch = Kontrollera mapp och gren…
commands-worktree-already-exists = Arbetsträd existerar redan
commands-edit-details = Redigera detaljer
commands-open-worktree = Öppna arbetsträd
commands-lock = Lås
commands-lock-worktree = Lås arbets-träd
commands-message-optional = Ditt meddelande (valfritt):
commands-checking-the-folder-and-its-git = Kontrollera mappen och dess Git-status…
commands-review-worktree-removal = Granska borttagning av arbetsträd
commands-could-not-check-worktree = Kunde inte kontrollera arbetsträd

commands-this-worktree-is-locked-unlock-it =
    Detta arbetsträd är låst. Lås upp det från Arbetssträd-menyn innan du tar bort det.

    { $path }

commands-worktree-is-locked = Arbetsträd är låst

commands-the-worktree-folder-is-missing-only =
    Arbetsträdmappen saknas. Endast dess föråldrade registrering kommer att tas bort.

    { $path }

commands-the-git-link-is-missing-the =
    Git-länken saknas. Mappen och dess filer kommer att behållas.

    { $path }

commands-unresolved-conflicts = { " " }· Olösta konflikter

commands-staged-unstaged-untracked-deleting-these-changes =
    Förberedda { $staged } · Oförberedda { $unstaged } · Ospårade { $untracked }{ $conflicts }

    Att radera dessa ändringar kräver en separat Force Remove-bekräftelse.

commands-no-staged-unstaged-or-untracked-changes = Inga förberedda, oförberedda eller ospårade ändringar. Mappen och dess filer, inklusive ignorerade filer, kommer att tas bort.
commands-remove-registration = Ta bort registrering
commands-remove-worktree = Ta bort Worktree
commands-remove-worktree-2 = Ta bort arbetsträd?

commands-the-branch-will-be-kept =
    { $intro }

    Grenen kommer att behållas.

commands-also-delete-the-branch = Ta också bort gren { $branch }
commands-also-delete-from-the-remote = Radera även { $upstream } från fjärrkontrollen
commands-save-or-discard-open-editor-changes = Spara eller kassera öppna redigeringsändringar i arbetsträdet innan du tar bort det.

commands-local-branch-will-also-be-deleted =
    { "" }

    Den lokala grenen { $branch } kommer också att tas bort.

commands-remote-branch-will-also-be-deleted = { " " }Fjärrförgrening { $remote_branch } kommer också att raderas.

commands-this-worktree-has-local-changes-force =
    Detta arbetsträd har lokala ändringar. Tvingad borttagning tar permanent bort mappen och alla filer i:

    { $path }

    Förberedda filer, oförberedda filer, icke-spårade filer och ignorerade filer i denna mapp kommer att försvinna. Inchecka eller spara allt du vill behålla innan du fortsätter.{ $branches }

commands-force-remove = Tvinga bort
commands-force-remove-worktree = Tvinga bort arbetsträd?
commands-path = Sökväg
commands-remote-url = Fjärr- URL
commands-reading-revisions-and-working-tree = Läsa revisioner och arbetsträd…
commands-initialize-gitflow = Initialisera Gitflow
commands-update-gitflow-config = Uppdatera Gitflow-konfiguration
commands-main-master = Main/Master
commands-develop = Utveckla
commands-feature-prefix = Funktionprefix
commands-release-prefix = Releaseprefix
commands-hotfix-prefix = Prefix för snabbkorrigering
commands-version-tag-prefix = Version Taggprefix
commands-changing-these-prefixes-will-cause-any = Att ändra dessa prefix kommer att få alla befintliga grenar med olika prefix att ignoreras av Gitflow.

commands-gitflow-name =
    { $kind ->
        [feature] Funktionsnamn
        [release] Versionsnummer
       *[hotfix] Hotfix-versionsnummer
    }

commands-gitflow-start =
    { $kind ->
        [feature] Starta funktion
        [release] Starta utgåva
       *[hotfix] Starta Hotfix
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] Slutför funktion· { $name }
        [release] Slutför version· { $name }
       *[hotfix] Slutför Hotfix· { $name }
    }

commands-delete-branch = Ta bort gren
commands-tag-message = Taggmeddelande
commands-tag-message-2 = taggmeddelande
commands-review-finish = Granska Slut
commands-gitflow-finish-unavailable = Gitflow finish otillgänglig
commands-review-gitflow-finish = Granska Gitflow-avslutning · { $name }

commands-source =
    Källa· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    Tidigare sammanslagna med { $branch }

commands-merge-into =
    { "" }

    Slå ihop till { $branch }
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] Slutför Funktion
        [release] Slutför Utgåva
       *[hotfix] Slutför Hotfix
    }

commands-reuse-tag-at =
    { "" }
    Återanvänd tagg { $tag } vid { $existing }

commands-create-annotated-tag-on-the-merge =
    { "" }
    Skapa en kommenterad tagg { $tag } på sammanslagningsresultatet.

commands-delete-the-source-branch-after-the =
    { "" }

    Radera källgrenen efter att sammanslagningarna lyckats.

commands-keep-the-source-branch =
    { "" }

    Behåll källgrenen.

commands-optimize-local-git-data-rebuild-the = Optimera lokala Git-data, bygg om commit-grafen eller rensa upp föråldrade fjärrspårningsgrenar.
commands-run-garbage-collection = Kör sophämtning
commands-run-git-garbage-collection = Kör Git skräpsamling?
commands-git-may-remove-unreachable-objects-according = Git kan ta bort oåtkomliga objekt enligt dess konfigurerade utgångsdatum, men namngivna grenar, taggar och stash-poster förblir tillgängliga.
commands-run-maintenance = Kör underhåll
commands-write-commit-graph = Skriv commit-graf
commands-fetch-and-prune-remotes = Hämta och rensa remoter
commands-add-a-remote-before-fetching-history = Lägg till en fjärrkontroll innan du hämtar historik.
commands-fetch-500-more-commits = Hämta 500 fler incheckningar
commands-fetch-all-history = Hämta all historik
commands-download-filtered-objects = Ladda ner filtrerade objekt
commands-this-repository-already-has-complete-history = Detta förråd har redan fullständig historik.
commands-choose-how-much-to-download-full = Välj hur mycket du vill ladda ned. Fullständig historik eller filtrerade objekt kan vara stora.
commands-no-discarded-changes-to-recover = Inga kasserade ändringar att återhämta.
commands-backup = Säkerhetskopiera
commands-recover-discarded-changes = Återställ bortkastade ändringar
commands-restores-the-files-and-staging-from = Återställer filer och förberedda filer från denna backup. Om dina nuvarande ändringar överlappar kan Git neka återställningen eller rapportera konflikter.
commands-restore = Återställ
commands-after = Efter
commands-before = Före
commands-compare = Jämför
commands-compare-two-versions-of-a-series = Jämför två versioner av en serie incheckningar, till exempel före och efter en rebase.
commands-no-commits-to-compare = Inga incheckningar att jämföra.
commands-compare-commit-ranges-2 = Jämför commit-intervall: { $before } → { $after }
commands-search-the-last-200-entries = Sök i de senaste 200 posterna
commands-pattern-for-example-psd-or-assets = Mönster (t.ex. *.psd eller assets/**)
commands-track = Spår
commands-track-with-git-lfs = Spåra med Git LFS
commands-checking-the-local-cache = Kontrollera den lokala cachen…
commands-git-lfs-cache = Git LFS- cache
commands-git-lfs-found-no-cached-objects = Git LFS hittade inga cacheade objekt som är berättigade för rensning.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
        [one] Git LFS hittade { $count } cachead objekt totalt { $size }.
       *[other] Git LFS hittade { $count } cacheade objekt totalt { $size }.
    }
    Äldre revisioner kan behöva ladda ner dessa filer igen.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } har ingen Git LFS batch-endpoint för att verifiera dessa backuper. Kache kan granskas här.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    Innan kache rensas kontrollerar Git LFS att varje kandidat är backad upp på { $remote }. Om verifieringen misslyckas stoppas rensningen.

commands-review-git-lfs-cache-cleanup-2 = Granska Git LFS cache rensning
commands-verify-and-prune = Verifiera och trimma
commands-more-actions = Fler åtgärder
commands-reset-to-this-commit = Återställ { $branch } till denna incheckning
commands-soft-keep-all-changes = Mjuk - behåll alla ändringar
commands-mixed-keep-working-copy-but-reset = Blandat - behåll arbetskopian men nollställ indexet
commands-hard-discard-all-changes = Svårt - förkasta alla ändringar
commands-reset-to-this-commit-2 = Återställ { $branch } till denna incheckning?
commands-hard-reset-throws-away-all-uncommitted = En hård återställning förkastar alla ändringar som inte checkats in. Ångra kan flytta tillbaka grenen men kan inte återställa förkastade ändringar.
commands-reset-hard = Återställ hårt
commands-fast-forward-to = Fast-forwarda { $branch } till { $to }
commands-merge-into-2 = Slå ihop { $branch } till { $into }
commands-rebase-onto = Rebase { $branch } på { $onto }
commands-push-2 = Skicka { $branch }
commands-move-to-without-a-merge-commit = Flytta { $branch } till { $to } utan en merge-incheckning.
commands-merge-into-git-fast-forwards-when = Slå ihop { $branch } in i { $into }. Git fast-forwardar när det är möjligt.
commands-replay-s-commits-on-top-of = Spela om { $branch }: s commits ovanpå { $onto }.
commands-send-to-its-configured-push-destination = Skicka { $branch } till dess konfigurerade push-destination.
commands-runs-in = { " " }Körs i { $worktree }.
commands-checks-out-in-this-worktree = { " " }Checka ut { $branch } i detta arbetsträd.
commands-updates-the-current-worktree = { " " }Uppdatera det aktuella arbetsträdet.
commands-one-of-the-selected-refs-is = En av de valda referenserna är inte längre tillgänglig.
commands-one-of-the-selected-branches-changed = En av de valda grenarna har ändrats. Granska de aktuella grenarna och försök igen.
commands-check-out-or-first-to-merge = Kontrollera ut { $target } eller { $source } först för att slå ihop eller rebasera dem.
commands-start-a-pull-request-from-into = Starta en pull-förfrågan från { $source } till { $into }
commands-open-the-pull-request-form-with = Öppna formuläret för pull-begäran med dessa grenar valda.
commands-branch-actions-2 = Åtgärder för gren…
commands-checkout-2 = Checka ut { $name }
commands-open-worktree-for = Öppna arbetsträd för { $name }
commands-squash-merge-into = Squash slå samman { $branch } till { $into }
commands-interactive-rebase-onto = Interaktiv Rebase { $branch } till { $onto }
commands-push-3 = Skicka { $name }
commands-compare-with-upstream-2 = Jämför med uppströms · { $upstream }
commands-pull-fast-forward-only = Dra { $name } (endast snabbspolning)
commands-start-a-pull-request-from = Starta en pull-förfrågan från { $name }
commands-the-hosting-service = värdservern
commands-view-pull-request-on = Visa pull-förfrågan #{ $number } på { $host }
commands-copy-link-for-pull-request = Kopiera länk för pull-förfrågan #{ $number }
commands-explain-branch-changes-preview = Förklara grenens ändringar med AI (förhandsvisning)
commands-set-upstream-now-deleted = Ställ in uppströms (nu { $upstream }, borttagen)
commands-set-upstream-now = Ställ in uppströms (nu { $upstream })
commands-create-worktree-from = Skapa arbetsträd från { $name }
commands-rename-commit = Byt namn på commit
commands-create-tag-here = Skapa tagg här
commands-remove-worktree-and-delete = Ta bort arbetsträd och radera { $name }…
commands-delete = Radera { $name }
commands-delete-2 = Ta bort { $n }?
commands-delete-3 = Ta bort
commands-the-branch-label-is-removed-you = Förgreningsetiketten tas bort. Du kan ångra detta med Ångra.
commands-delete-and = Stryk { $branch } och { $upstream }…
commands-delete-and-2 = Ta bort { $branch } och { $upstream }?
commands-the-local-branch-is-removed-undo = Den lokala grenen tas bort (Ångra återställer den) och { $upstream } tas bort på fjärrservern för alla.
commands-delete-both = Ta bort båda
commands-delete-from-the-remote = Radera { $branch } från fjärrkontrollen?
commands-this-removes-the-branch-on-the = Detta tar bort grenen på fjärrservern för alla.
commands-hide-in-the-graph = Dölj i grafen
commands-show-in-the-graph = Visa i grafen
commands-solo = Ensam
commands-stop-soloing-this-branch = Sluta soloa denna gren
commands-pin-to-left = Fäst till Vänster
commands-unpin-from-left = Avfäst från Vänster
commands-stop-soloing-all-branches = Sluta soloa alla grenar
commands-copy-branch-name = Kopiera filialnamn
commands-copy-commit-sha = Kopiera commit sha
commands-copy-link-to-branch = Kopiera länk till filial
commands-checkout-the-commit-at = Checka ut incheckningen vid { $name }
commands-stop-solo = Stoppa Solo
commands-show-annotation = Visa annotation
commands-this-tag-has-no-annotation = Denna tagg har ingen kommentar.
commands-push-to-remote = Skicka { $name } till fjärr
commands-delete-from-remote = Ta bort { $name } från fjärrkontrollen
commands-delete-from = Ta bort { $tag } från { $remote }?
commands-delete-remote-tag = Radera fjärr-tagg
commands-this-deletes-the-tag-on-the = Detta raderar taggen på fjärrkontrollen för alla, men din lokala tagg behålls.
commands-delete-locally = Radera { $name } lokalt
commands-copy-tag-name = Kopiera taggnamn
commands-copy-link-to-this-tag = Kopiera länk till denna tagg
commands-cherry-pick-commit = Plocka incheckning
commands-revert-commit = Återställ incheckning
commands-relative-to-parent = Relativt till föräldern { $number }: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } i förhållande till förälder { $number }?
commands-cherry-pick-merge-against-parent = Applicera mergeförändringarna jämfört med föräldern { $number } ({ $parent }).
commands-revert-merge-against-parent = Ångra sammanslagningens ändringar jämfört med överordnad { $number } ({ $parent }).
commands-cherry-pick = Cherry Pick spel
commands-revert = Revertera
commands-bisect = Bisect
commands-mark-this-commit-good = Markera denna commit som godkänd
commands-mark-this-commit-bad = Markera denna commit som dålig
commands-skip-this-commit = Hoppa över denna commit
commands-start-bisect-here-bad = Börja bisect här (dåligt)
commands-known-good-commit-branch-or-tag = Commit, gren eller tagg som är känd för att fungera
commands-start-bisect = Starta bisect

commands-squash-commits =
    { $count ->
        [one] Squash { $count } incheckning
       *[other] Squash { $count } incheckningar
    }

commands-cherry-pick-commits =
    { $count ->
        [one] Cherry pick { $count } incheckning
       *[other] Cherry pick { $count } incheckningar
    }

commands-checkout-branch = Checkout gren
commands-checkout-this-commit-detached-head = Checkout denna incheckning (detached HEAD)
commands-this-commit = denna commit
commands-create-worktree-from-2 = Skapa arbetsträd från
commands-create-annotated-tag-here = Skapa kommenterad tagg här
commands-copy-commit-message = Kopiera commit-meddelande
commands-copy-link-to-this-commit = Kopiera länk till denna commit
commands-create-fixup-commit-for-this-commit = Skapa fixup-commit för denna commit
commands-commit-the-currently-staged-changes-as = Inchecka de förberedda ändringarna som en fixup för "{ $summary }"?
commands-create-fixup = Skapa fixup
commands-create-fixup-commit = Skapa fixup incheckning
commands-rebase-onto-this-commit = Rebase { $branch } på denna commit
commands-edit-commit-history = Redigera commit-historik
commands-create-patch-from-commit = Skapa patch från incheckning
commands-share-a-private-patch = Dela ett privat tillägg
commands-push-and-start-a-pull-request = Skicka { $branch } och starta en pull-förfrågan
commands-compare-commit-against-working-directory = Jämför commit mot arbetskatalog
commands-copy-branch-name-2 = Kopiera filialnamn: { $name }
commands-pin-to-left-2 = Fäst till Vänster: { $name }
commands-unpin-from-left-2 = Avfäst { $name } från Vänster
commands-solo-2 = Ensam: { $name }
commands-select-a-commit-on-the-checked = Välj en commit på den utcheckade grenen

commands-interactive-rebase-children-of =
    { $count ->
        [one] Interaktiv Rebase { $count } barn av { $sha }
       *[other] Interaktiv Rebase { $count } barn av { $sha }
    }

commands-interactive-rebase-from-here = Interaktiv Rebase { $branch } från här

commands-recompose-commits-with-ai =
    { $count ->
        [one] Kombinera { $count } commit härifrån med AI
       *[other] Kombinera { $count } commits härifrån med AI
    }

commands-squash-into-the-commit-below = Slå in commiten nedan
commands-drop-commit = Ta bort incheckning
commands-move-commit-up = Flytta commit upp
commands-move-commit-down = Flytta commit ner
commands-apply-stash = Applicera Stash
commands-create-branch-from-stash-2 = Skapa gren från stash…
commands-edit-stash-message = Redigera stash-meddelande
commands-stash-message = Lägg undan meddelande
commands-delete-stash = Ta bort Stash
commands-delete-this-stash = Ta bort denna stash?
commands-copy-stash-sha = Kopiera stash sha
commands-apply-stashed-file = Applicera lagd file
commands-restore-file-from-this-commit = Återställ fil från denna commit
commands-replace-in-the-working-folder-with = Ersätt { $file } i arbetsmappen med dess version från { $sha }?Dess aktuella ändringar sparas som en säkerhetskopia som du kan återställa från Åtgärder.
commands-restore-this-file = Återskapa den här filen?
commands-unstage = Ångra förberedelse
commands-stage = Förbered
commands-stash-file = Lägg undan file
commands-discard-changes = Släng ändringar
commands-discard-unstaged-changes-to-the-rename = Kasta bort oförberedda ändringar i { $file }? Omnamnet kommer att stanna i förberedda filer. Du kan ångra detta.
commands-discard-all-changes-to-you-can = Kasta bort alla ändringar i { $file }? Du kan ångra detta.
commands-discard = Förkasta
commands-discard-changes-2 = Slänga ändringarna?
commands-ignore-this-file = Ignorera denna fil
commands-ignore-all-files-in = Ignorera alla filer i "{ $folder }"
commands-ignore-all-files-with-extension = Ignorera alla filer med tillägget { $extension }
commands-ignore = Ignorera
commands-ignore-and-stop-tracking = Ignorera och stoppa spårning
commands-track-files-with-git-lfs = Spåra { $extension } filer med Git LFS
commands-create-patch-from-file-changes = Skapa patch från filändringar
commands-delete-file = Ta bort fil
commands-delete-file-2 = Ta bort fil
commands-delete-this-file = Ta bort den här filen?
commands-permanently-delete-from-the-working-directory = Vill du ta bort { $file } permanent från arbetskatalogen? Oförberett eller ospårat innehåll går förlorat. Förberedda ändringar bevaras.
commands-lock-file = Lås fil
commands-unlock-file = Lås upp fil
commands-track-this-extension-and-require-a = Följ upp denna fil och kräva ett lås
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Öppna i externt diff-verktyg
commands-open-in-external-merge-tool = Öppna i externt sammanfogningsverktyg
commands-copy-file-path = Kopiera filsökväg

commands-stage-files =
    { $count ->
        [one] Förbered { $count } file
       *[other] Förbered { $count } filer
    }

commands-unstage-files =
    { $count ->
        [one] Avsteg { $count } file
       *[other] Avsteg { $count } filer
    }

commands-stash-files =
    { $count ->
        [one] Lägg undan { $count } file
       *[other] Lägg undan { $count } filer
    }

commands-discard-changes-to-files =
    { $count ->
        [one] Släng ändringar i { $count } fil
       *[other] Släng ändringar till { $count } filer
    }

commands-discard-all-changes-to-files =
    { $count ->
        [one] Kasta bort alla ändringar i { $count } fil? Du kan ångra detta.
       *[other] Kasta bort alla ändringar i { $count } filer? Du kan ångra detta.
    }

commands-delete-files =
    { $count ->
        [one] Radera { $count } fil
       *[other] Radera { $count } filer
    }

commands-delete-these-files = Ta bort dessa filer?

commands-permanently-delete-files =
    { $count ->
        [one] Ta bort { $count } fil permanent från arbetskatalogen?
       *[other] Ta bort { $count } filer permanent från arbetskatalogen?
    }

commands-delete-files-2 = Ta bort filer
commands-copy-file-paths = Kopiera filsökvägar
commands-copy-file-contents-to-clipboard = Kopiera filinnehåll till Urklipp
commands-open-in = Öppnar i { $editor }
commands-open-file-in-default-program = Öppna filen i standardprogrammet
commands-file-history-2 = Filhistorik
commands-containing-folder-history = Innehåller mapphistorik
commands-repo-actions = Arkivåtgärder
commands-navigation = Navigering
commands-command-palette = Kommandopalett
commands-ui = UI
commands-fetch-all = Hämta allt
commands-pull = Hämta och integrera
commands-push = Skicka
commands-create-branch = Skapa gren
commands-checkout = Checka ut
commands-switch-branch = växla gren
commands-branch-actions = Åtgärder för gren
commands-merge-rebase-fast-forward-compare-branches = merge rebase snabbt framåt jämför grenar dra och släpp
commands-create-tag = Skapa tagg
commands-stash = Lägg undan
commands-stash-and-keep-staged-changes = Lägg undan och behåll förberedda ändringar
commands-stash-untracked-files-only = Lägg bara undan ospårade filer
commands-pop-stash = Stash pop
commands-stage-all-changes = Förbered alla
commands-unstage-all-changes = Ångra all förberedelse
commands-discard-all-changes = Förkasta alla ändringar
commands-reset-hard-all = återställ hårt alla
commands-undo = Ångra
commands-redo = Gör om
commands-focus-commit-message = Fokusera incheckningsmeddelande
commands-view-working-directory-changes-wip = visa ändringar i arbetskatalogen wip
commands-search-commits = Sök incheckningar
commands-review-commit-ai-context = Granska Commit AI-kontext
commands-file-history = filhistorik
commands-history = Historik
commands-blame = Blame
commands-open-repo-in-vs-code = Öppna förråd i VS Code
commands-command-line-console = Kommandoradskonsol
commands-open-external-terminal = Öppna extern terminal
commands-folder-explorer-finder = mapp explorer finder
commands-open-in-file-manager = Öppna i filhanteraren
commands-open-in-external-diff-merge-tool = Öppna i externt Diff/Merge-verktyg
commands-configure-gitflow = Konfigurera Gitflow
commands-configure-lfs = konfigurera lfs
commands-initialize-lfs-on-this-repo = Initiera LFS på detta förråd
commands-prune-lfs-storage = prune lfs lagring
commands-review-git-lfs-cache-cleanup = Granska Git LFS Cache Cleanup
commands-configure-commit-signing = Konfigurera incheckningssignering
commands-gpg-ssh-accounts-identity = gpg ssh-kontoidentitet
commands-add-remote = Lägg till fjärrarkiv
commands-set-upstream = Ställ in uppströms
commands-add-a-new-worktree = Lägg till ett nytt arbetsträd
commands-add-submodule = Lägg till undermodul
commands-compare-commit-ranges = Jämför commit-intervall
commands-repository-maintenance = Underhåll av förråd
commands-go-to-head = Gå till HEAD
commands-go-to-line = Gå till Line
commands-next-change = Nästa ändring
commands-previous-change = Föregående ändring
commands-fetch-more-repository-history = Hämta mer arkivhistorik
commands-recover-commits-from-reflog = Återställ commits från reflog
commands-clean-up-local-branches = Rensa lokala grenar
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello anslut
commands-integrations = Integrationer
commands-sparse-checkout = Sparse Checkout
commands-new-tab = Ny flik
commands-close-tab = Stäng flik
commands-reopen-closed-tab = Öppna stängd flik igen
commands-open-tabs-list = Öppna flikar- lista
commands-jump-to-the-next-open-tab = Gå till nästa öppna flik
commands-jump-to-the-previous-open-tab = Gå till föregående öppna flik
commands-move-tab-left = Flytta flik åt vänster
commands-reorder-rearrange = Ordna om
commands-move-tab-right = Flytta flik åt höger
commands-select-tab-1 = Välj flik 1
commands-select-tab-2 = Välj flik 2
commands-select-tab-3 = Välj flik 3
commands-select-tab-4 = Välj flik 4
commands-select-tab-5 = Välj flik 5
commands-select-tab-6 = Välj flik 6
commands-select-tab-7 = Välj flik 7
commands-select-tab-8 = Välj flik 8
commands-select-tab-9 = Välj flik 9
commands-open-repo = Öppna arkiv
commands-search-for-a-repository-to-open = Sök efter ett arkiv att öppna
commands-clone-repo = Klona arkiv
commands-init-repo = Skapa arkiv
commands-initialize-create = Initialisera skapa
commands-open-workspaces = Öppna arbetsytor
commands-manage-workspaces = Hantera arbetsytor
commands-workspace-group-repositories-create-delete-expor = arbetsytans gruppförråd skapa radera exportera
commands-open-repo-management = Hantering av öppna förråd
commands-repositories-favorites-recent-fetch-all-pull = arkiv favoriter senaste hämta alla pull alla
commands-open-favorite-repo-1 = Öppna favoritarkiv 1
commands-open-favorite-repo-2 = Öppna favoritarkiv 2
commands-open-favorite-repo-3 = Öppna favoritarkiv 3
commands-open-favorite-repo-4 = Öppna favoritarkiv 4
commands-open-favorite-repo-5 = Öppna favoritarkiv 5
commands-open-favorite-repo-6 = Öppna favoritarkiv 6
commands-open-favorite-repo-7 = Öppna favoritarkiv 7
commands-open-favorite-repo-8 = Öppna favoritarkiv 8
commands-open-favorite-repo-9 = Öppna favoritarkiv 9
commands-toggle-command-palette = Växla kommandopalett
commands-toggle-left-panel = Växla vänster panel
commands-toggle-commit-details-panel = Växla panelen för commit-detaljer
commands-in-app-terminal-command-line-console = Kommandoradskonsol för terminal i appen
commands-toggle-terminal-panel = Växla terminalpanelen
commands-new-terminal-tab = Ny terminalflik
commands-close-terminal-tab = Stäng terminalfliken
commands-next-terminal-tab = Nästa terminalflik
commands-previous-terminal-tab = Föregående terminalflik
commands-select-terminal-tab-1 = Välj Terminal-flik 1
commands-select-terminal-tab-2 = Välj Terminal-flik 2
commands-select-terminal-tab-3 = Välj Terminal-flik 3
commands-select-terminal-tab-4 = Välj Terminal-flik 4
commands-select-terminal-tab-5 = Välj Terminal-fliken 5
commands-select-terminal-tab-6 = Välj Terminal-fliken 6
commands-select-terminal-tab-7 = Välj Terminal-fliken 7
commands-select-terminal-tab-8 = Välj Terminal-fliken 8
commands-select-terminal-tab-9 = Välj Terminal-fliken 9
commands-increase-zoom = Öka zoom
commands-decrease-zoom = Minska zoom
commands-reset-zoom = Återställ zoomning
commands-toggle-toolbar-labels = Växla verktygsfältsetiketter
commands-toggle-menus-in-title-bar = Växla menyer i namnlisten
commands-switch-theme = Växla tema
commands-switch-to-profile = Byt till profil
commands-keyboard-shortcuts = Kortkommandon
commands-preferences-options = Alternativ för inställningar
commands-settings = Inställningar
commands-activity-log = Aktivitetslogg för SQL
commands-logs = loggar
commands-filter-the-left-panel = Filtrera den vänstra panelen
commands-toggle-full-screen = Växla till helskärm
commands-global = Global
commands-repository = Arkiv
commands-terminal = Terminal
commands-open-a-repository-first = Öppna ett arkiv först
commands-open-a-files-changes-first = Öppna en fils ändringar först
commands-external-comparison-of-saved-commits-ranges = Extern jämförelse av sparade commits, intervall och stashes är inte tillgänglig. Använd in-app diff för detta val.
commands-there-is-no-favorite-repository = Det finns inget favoritarkiv { $number }.
commands-editor-ide = { $group } redaktörer ide
commands-open-repo-in = Öppna förråd i { $name }
commands-local-branch = lokala filialen
commands-remote-branch = fjärr gren
commands-tag = Tagg
commands-current-choice = nuvarande
commands-workspace = Arbetsyta

commands-workspace-repositories =
    { $count ->
        [one] { $count } förråd
       *[other] { $count } förråd
    }

commands-local = Lokal
commands-remote = Fjärrarkiv
commands-branches = Grenar
commands-tags = Taggar
commands-files = Filer
commands-search-for-commands-and-actions-e = Sök efter kommandon och åtgärder (t.ex. Öppna arkiv)
commands-search-for-a-branch-to-checkout = Sök efter en gren att checka ut
commands-choose-the-source-branch = Välj källgrenen
commands-choose-the-target-branch-or-tag = Välj målgren eller tagg
commands-search-for-a-file-to-view = Sök efter en fil för att se dess historik / blame
commands-search-for-a-file-to-view-2 = Sök efter en fil för att se vem som gjorde vad (t.ex. dess blame)
commands-search-for-a-theme-to-switch = Sök efter ett tema att byta till
commands-search-for-a-profile-to-switch = Sök efter en profil att växla till
commands-search-for-a-workspace-to-open = Sök efter en arbetsyta att öppna
commands-loading-files = Laddar filer…
commands-no-matches = Inga matchningar hittades
commands-filter-shortcuts-f = Genvägar för filter ({ $menu } + F)
commands-preview-default-for = Förhandsgranska standard för { $command }
commands-reset = Återställ
commands-press-keys = Tryck på tangenterna…
commands-click-then-press-the-new-keys = Klicka och tryck sedan på de nya tangenterna (Esc avbryter, Backsteg tar bort)
commands-same-scope-conflict = Samma omfattning konflikt
commands-context-overlap = Överlappning av sammanhang
commands-available-throughout-gitcraft-including-its-text = Tillgänglig i hela GitCraft, inklusive dess textfält.
commands-available-throughout-gitcraft-when-a-text = Tillgänglig i hela GitCraft när ett textfält inte har fokus.
commands-requires-an-open-repository-editor-shortcuts = Kräver ett öppet förråd. Redigerarens genvägar har företräde när deras panel hanterar nyckeln.
commands-controls-the-built-in-terminal-for = Styr den inbyggda terminalen för det aktiva arkivet.

commands-also-assigned-to =
    { $scope }
    { $hint }

    Även tilldelad till
    { $others }

commands-no-shortcut = Ingen genväg
commands-default = Standard · { $shortcut }
commands-restore-default = Återställ Standard
commands-cancel = Avbryt
commands-default-also-assigned-to = Standard också tilldelad { $overlaps }
commands-built-in = Inbyggd
commands-select-a-graph-row = Välj en grafrad
commands-stage-or-unstage-the-file-in = Förbered eller oförbered filen i diffen
commands-save-file-edits = Spara filredigeringar
commands-custom-shortcuts-need-ctrl-alt-or = Anpassade kortkommandon kräver Ctrl, Alt eller plattformsmodifieraren (eller en F-tangent).
commands-arrow-keys-or-j-k = ↑ / ↓ eller J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = Markera den första eller sista inlästa diagramraden
commands-clear-the-graph-selection-or-close = Rensa diagrammarkeringen eller stänga den aktiva vyn
commands-commit-from-the-summary-or-description = Incheckning från sammanfattningen eller beskrivningen

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    Ändringar som kommer att tillämpas på { $file } (+ återställer en rad, - tar bort en rad)

    { $changes }

commands-discard-preview-limited = Förhandsgranska förkortad. Åtgärden inkluderar hela urvalet.
commands-select-the-line-in-the-file-editor = Välj raden i filredigeraren, sedan nästa rad i
commands-insert-a-line-below-or-above-in-the = Infoga en rad nedanför eller ovanför i filredigeraren
commands-indent-or-outdent-lines-in-the-file = Indrag eller utdrag av rader i filredigeraren
commands-expand-or-shrink-the-selection-in-the = Utöka eller minska markeringen i filredigeraren

commands-discard-inverse-with-mode =
    Att kasta bort dessa rader i { $file } reverserar också ändringens läge för följande fil.
    { $mode }

    Rader att återställa (+) eller ta bort (-)
    { $changes }
