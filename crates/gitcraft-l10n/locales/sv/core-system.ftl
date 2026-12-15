core-system-could-not-identify-the-discarded-changes = Det gick inte att identifiera de bortkastade ändringarna.
core-system-choose-a-gitcraft-discard-backup = Välj en GitCraft discard säkerhetskopia.
core-system-this-discard-backup-is-no-longer = Denna kasserade backup är inte längre tillgänglig.
core-system-could-not-read-the-files-in = Det gick inte att läsa filerna i den här återställningssäkerhetskopian.
core-system-there-are-no-files-in-this = Det finns inga filer i den här återställningssäkerhetskopian.
core-system-the-files-have-changed-since-the = Filerna har ändrats sedan återställningen. Spara ändringarna innan du återställer säkerhetskopian.
core-system-an-untracked-file-would-be-overwritten = En ospårad fil skulle skrivas över. Flytta den innan du återställer den här säkerhetskopian.

core-system-could-not-reset-the-working-files =
    { $message }
    Kunde inte återställa de förberedda filerna efter att återhämtning misslyckades: { $detail }
    Backuperna är fortfarande tillgängliga.

core-system-could-not-start = Kunde inte starta { $program }: { $error }
core-system-choose-an-editor-executable = Välj en redigerare körbar.
core-system-the-executable-was-not-found-browse = Exekverbar fil hittades inte. Bläddra till dess fullständiga sökväg eller använd ett kommando på PATH.
core-system-this-editor-has-no-launcher-on = Denna redaktör har ingen launcher på denna plattform.
core-system-via-launch-services-use-open-sample = { $app } via Launch Services. Använd Öppna exempel för att verifiera.
core-system-the-launcher-was-not-found-on = { $cmd }-startprogrammet hittades inte i PATH. Välj en anpassad körbar fil om redigeraren är installerad.
core-system-could-not-create-a-temporary-folder = Det gick inte att skapa en tillfällig mapp: { $error }
core-system-could-not-write-the-sample-file = Det gick inte att skriva exempelfilen: { $error }
core-system-the-temporary-folder-path-is-not = Sökvägen till den temporära mappen är inte giltig UTF-8.
core-system-choose-the-editor-executable-in-preferences = Välj den körbara redigeraren i Inställningar > Externa verktyg.
core-system-choose-a-supported-editor-in-preferences = Välj en redigerare som stöds i Inställningar > Externa verktyg.
core-system-editor-launcher-wasnt-found = Editor launcher { $cmd } hittades inte.
core-system-editor-launcher-wasnt-found-choose-its = Editor launcher { $cmd } hittades inte. Välj dess körbara fil i Inställningar > Externa verktyg.
core-system-could-not-open = Kunde inte öppna { $app }: { $stderr }
core-system-choose-the-terminal-executable-in-preferences = Välj terminal körbar i Inställningar > Externa verktyg.
core-system-choose-a-supported-terminal-in-preferences = Välj en terminal som stöds i Inställningar > Externa verktyg.
core-system-no-terminal-launcher-found-choose-one = Inget terminalprogram hittades. Välj ett i Inställningar > Externa verktyg.
core-system-git-bash-wasnt-found-next-to = Git Bash hittades inte bredvid den konfigurerade Git-körbara filen.
core-system-custom-flags-contain-an-unclosed-quote = Anpassade flaggor innehåller en oavslutad citering.
core-system-this-file-has-no-changes-to = Den här filen har inga ändringar att exportera.
core-system-there-are-no-uncommitted-changes-to = Det finns inga ocommitteda ändringar att lägga i en patch (nya filer måste stageas först).
core-system-merge-commits-cannot-be-exported-as = Merge-incheckningar kan inte exporteras som postlådespatchar. Välj istället de enskilda incheckningarna.
core-system-the-patch-series-exceeds-the-64 = Patch-serien överskrider exportgränsen på 64 MB. Välj färre bekräftelser.
core-system-the-patch-contains-a-path-that = Patchen innehåller en sökväg som inte är giltig UTF-8.
core-system-git-could-not-list-all-paths = Git kunde inte lista alla sökvägar i korrigeringen.
core-system-git-could-not-identify-both-paths = Git kunde inte identifiera båda sökvägarna i en omdöpt fil.
core-system-no-paths-found-in-the-patch = Inga sökvägar hittades i korrigeringen.
core-system-could-not-open-the-git-commit = Kunde inte öppna Git-incheckningsmall: { $error }
core-system-git-commit-templates-must-be-text = Git-mallar för commit måste vara text under 64 KB.
core-system-the-git-commit-template-is-not = Git-mallen för commit är inte UTF-8.
core-system-select-a-regular-file = Välj en vanlig fil
core-system-could-not-read-the-patch-for = Det gick inte att läsa korrigeringsfilen för granskning: { $error }
core-system-the-temporary-patch-path-contains-unsupported = Den tillfälliga korrigeringssökvägen innehåller tecken som inte stöds.
core-system-could-not-read-the-patch-preview = Det gick inte att läsa patchförhandsgranskningen: { $error }
core-system-the-file-summary-is-unavailable-for = Filöversikten är inte tillgänglig för denna inkorg. Git kommer att avkoda meddelandena när du importerar dem.
core-system-the-patch-file-changed-after-you = Patchfilen ändrades efter att du granskat den. Öppna förhandsgranskningen igen innan du applicerar.
core-system-could-not-read-the-patch-file = Det gick inte att läsa patchfilen: { $error }
core-system-the-patch-filename-contains-unsupported-characte = Patch-filnamnet innehåller tecken som inte stöds.
core-system-finish-or-abort-the-current-git = Avsluta eller avbryt den aktuella Git-åtgärden innan du importerar en postlådepatch.
core-system-the-saved-path-is-a-file = Den sparade sökvägen är en fil. Välj förrådsmapp.
core-system-the-repository-folder-could-not-be = Det gick inte att hitta lagringsplatsmappen.
core-system-could-not-open-the-repository-folder = Det gick inte att öppna lagringsplatsmappen. { $error }
core-system-enter-each-range-as-base-tip = Ange varje intervall som base..tip, med hjälp av två commit-ID, grenar eller taggar.
core-system-git-could-not-resolve-to-a = Git kunde inte lösa { $reference } till en commit.
core-system-conflict-prevention-is-off-while-is = Konfliktförebyggande är avstängt medan { $head } är utcheckad.
core-system-no-branch-matches-this-repositorys-base = Ingen gren matchar detta förråds basgrenar.
core-system-no-target-branch-to-compare-with = Ingen målgren att jämföra med.
core-system-git-could-not-resolve-both-commits = Git kunde inte lösa båda commits för förhandsgranskningen.
core-system-git-reported-a-merge-conflict-without = Git rapporterade en sammanslagningskonflikt utan att namnge en fil.
core-system-the-displayed-diff-has-changed-refresh = Den visade diff-filen har ändrats. Uppdatera den och välj ändringen igen.
core-system-partial-staging-requires-utf-8-text = Partiell staging kräver UTF-8 text. Stagea hela filen för att bevara dess ursprungliga kodning.
core-system-that-change-is-no-longer-there = Den ändringen finns inte längre. Filen har ändrats; försök igen.
core-system-invalid-hunk-header = Ogiltigt hunk-huvud
core-system-invalid-old-hunk-range = Ogiltigt gammalt hunk-intervall
core-system-invalid-new-hunk-range = Ogiltigt nytt hunk-område
core-system-hunk-at-line-did-not-apply = hunk på linje { $start } gällde inte
core-system-hunk-range-overflow = Hunk range överflöde
core-system-the-temporary-index-path-is-not = Den tillfälliga indexsökvägen är inte giltig UTF-8.
core-system-the-original-path-already-exists-move = Den ursprungliga sökvägen existerar redan. Flytta den innan du lägger undan omnamnandet.
core-system-could-not-open-a-temporary-rename = Det gick inte att öppna en tillfällig byte av namn-patch.
core-system-there-are-no-unstaged-changes-to = Det finns inga oförberedda ändringar att kasta bort.
core-system-the-rename-or-its-working-file = Bytet av namn eller dess arbetsfil har ändrats. Uppdatera och försök igen.
core-system-git-kept-the-snapshot-in-stashes = Git behöll ögonblicksbilden i Stashes innan rensningen misslyckades. { $message }
core-system-there-are-no-untracked-files-to = Det finns inga ospårade filer att lägga i en stash.
core-system-could-not-read-all-untracked-paths = Det gick inte att läsa alla ospårade sökvägar på ett säkert sätt.
core-system-an-untracked-file-overlaps-a-staged = En ospårad fil överlappar en borttagning i indexet. Gör en commit av borttagningen eller ta bort den från indexet först.
core-system-the-displayed-diff-changed-refresh-it = Den visade diff-filen har ändrats. Uppdatera den och välj ändringen igen.
core-system-the-selected-hunk-is-unavailable = Den valda hunk-delen är inte tillgänglig.
core-system-the-selected-change-overlaps-staged-changes = Den valda ändringen överlappar ändringar i index. Lägg filen i en stash eller ta först bort de överlappande ändringarna från index.
core-system-no-changed-lines-were-selected = Inga ändrade linjer markerades.
core-system-the-selection-was-saved-to-the = Valet sparades i lägg undan. Git kunde inte ta bort det från arbetsmappningen.: { $error }
core-system-the-file-is-too-large-for = Filen är för stor för formatförhandsgranskning.
core-system-utf-8-with-bom = UTF-8 med BOM
core-system-no-line-endings = Inga radslut
core-system-git-could-not-verify-the-file = Git kunde inte verifiera filens attribut för arbetsträdskodning.
core-system-git-specifies-a-working-tree-encoding = Git anger en arbetsträdskodning för den här filen. Granska .gitattributes innan du konverterar den till UTF-8.
core-system-the-file-changed-outside-this-editor = Filen har ändrats utanför denna redigerare. Ditt utkast bevarades. Öppna filen igen och jämför innan du sparar.
core-system-file-has-no-parent-directory = Filen har ingen överordnad katalog
core-system-file-has-no-name = Filen har inget namn
core-system-the-file-resolves-outside-this-repository = Filen löser utanför detta förråd och kan inte sparas här.
core-system-the-file-resolves-into-the-repositorys = Filen löses in i förrådets Git-metadata och kan inte sparas här.
core-system-the-resolved-path-is-not-valid = Den matchade sökvägen är inte giltig UTF-8 och dess attribut kan inte verifieras.
core-system-could-not-verify-the-git-lfs = Det gick inte att verifiera Git LFS-låset för { $file }: { $error }
core-system-lock-with-git-lfs-before-editing = Lås { $file } med Git LFS innan du redigerar den.
core-system-the-output-format-or-destination-changed = Utdataformatet eller destinationen har ändrats efter förhandsgranskning. Kontrollera filformatet igen innan du sparar.
core-system-existing-bytes-cannot-be-decoded = Befintliga byte kan inte avkodas med denna teckenkodning. Välj rätt teckenkod för arkivet eller konvertera den granskade texten till UTF-8. Originalfilen bevarades.
core-system-reload-the-file-history-to-continue = Ladda om filhistoriken för att fortsätta.
core-system-this-history-position-is-invalid = Denna historikposition är ogiltig.
core-system-choose-a-commit-to-blame = Välj en incheckning att blamea.
core-system-could-not-read-this-file-for = Kunde inte läsa denna fil för blame
core-system-this-file-exceeds-the-2-mb = Denna fil överskrider gränsen för blame på 2 MB. Öppna den i en extern redigerare.
core-system-this-file-exceeds-the-100-000 = Denna fil överskrider granskningsgränsen på 100000 rader.
core-system-is-not-a-file-in-this = "{ $file }" är inte en fil i detta arkiv
core-system-could-not-read-this-file-it = Kunde inte läsa denna fil. Den kan ha flyttats eller raderats.
core-system-this-file-is-too-large-to = Filen är för stor för att kopieras.
core-system-this-is-a-binary-file-so = Detta är en binär fil, så den kan inte kopieras som text.
core-system-git-version-check-timed-out = Git-versionskontroll utlöpte.
core-system-git-could-not-start-requirement = GitCraft kräver Git 2.38 eller senare. Git kunde inte startas. Kontrollera Inställningar > Experimentellt > Git-program.
core-system-git-is-too-old = GitCraft kräver Git 2.38 eller senare. Den konfigurerade körbara filen rapporterar Git { $version }.
core-system-git-reported-no-version = GitCraft kräver Git 2.38 eller senare. Den konfigurerade körbara filen rapporterade inte en Git-version.
core-system-history-filters-must-be-at-most = Historikfilter får inte vara mer än 4096 bytes och får inte innehålla NUL-tecken.
core-system-enter-dates-in-yyyy-mm-dd = Ange datum i formatet YYYY-MM-DD.
core-system-the-end-date-must-be-on = Slutdatumet måste vara på eller efter startdatumet.
core-system-choose-a-supported-content-search-mode = Välj ett innehållssökläge som stöds.
core-system-enter-a-repository-relative-path-using = Ange en sökväg relativ till förrådet med hjälp av snedstreck.
core-system-a-git-read-stopped-unexpectedly = en Git läsning stoppades oväntat
core-system-git-status-read-stopped-unexpectedly = Git status läsning stoppades oväntat
core-system-file-mode-changed = Filläget ändrades från { $old } till { $new }
core-system-partial-changes-and-text-patch-export = Partiella ändringar och export av textpatch kräver UTF-8 patchinnehåll. Förbered hela filen för att bevara dess ursprungliga bytes, eller konvertera den explicit till UTF-8 först.
core-system-large-diff-use-the-virtualized-comparison = Stor diff: använd den virtualiserade jämförelsen eller fullfilsåtgärderna.
core-system-binary-file = Binär fil
core-system-history-changed-reload-the-repository-to = Historik ändrad; ladda om förrådet för att fortsätta.
core-system-could-not-create-a-cancellable-git = Det gick inte att skapa ett avbrytbart Git-jobb: { $error }
core-system-could-not-start-git = Kunde inte starta git: { $error }
core-system-could-not-read-the-selected-git = Det gick inte att läsa den valda Git LFS-pekaren. Uppdatera filen och försök igen.
core-system-the-lfs-pointer-changed-refresh-the = LFS-pekaren har ändrats. Uppdatera filen och granska det nya objekt-ID:t.
core-system-git-lfs-kept-the-pointer-because = Git LFS behöll pekaren eftersom det inte kunde cachelagra objektet. Kontrollera LFS-slutpunkten och hämtningsinställningarna.
core-system-the-working-copy-no-longer-has = Arbetskopian har inte längre denna pekare. Befintligt filinnehåll bevarades.
core-system-this-pointer-uses-a-git-lfs = Denna pekare använder en Git LFS-tillägg. Återställ den med repositories Git LFS-konfiguration.
core-system-the-pointer-differs-from-the-current = Pekaren skiljer sig från den aktuella incheckningen eller den förberedda versionen. Granska filen innan du återställer den.
core-system-the-working-pointer-is-unavailable = Arbetspekaren är inte tillgänglig.
core-system-the-working-pointer-changed-review-the = Arbetspekaren har ändrats. Granska filen innan du återställer den.
core-system-git-lfs-did-not-report-a = Git LFS rapporterade inte en lokal cache.
core-system-download-the-git-lfs-object-before = Hämta Git LFS-objektet innan du ersätter dess arbetskopiapekare.
core-system-the-cached-lfs-object-is-larger = Det cachelagrade LFS-objektet är större än den granskade storleken.
core-system-the-cached-lfs-object-failed-verification = Det cachelagrade LFS-objektet misslyckades med verifieringen. Arbetande pekare bevarades.
core-system-the-working-pointer-changed-while-reading = Arbetspekaren ändrades vid läsning av det cachelagrade objektet.
core-system-repository-scan-canceled = Repository-skanning avbruten
core-system-could-not-scan-this-folder = Det gick inte att skanna den här mappen: { $error }
core-system-branch-is-required = { $branch } gren krävs

core-system-gitflow-name-is-required =
    { $kind ->
        [feature] Funktionsnamn krävs
        [release] Versionsnamn krävs
       *[hotfix] Snabbkorrigeringsnamn krävs
    }

core-system-unknown-gitflow-branch-type = okänd Gitflow-grentyp

core-system-gitflow-branch-required-to-start =
    { $kind ->
        [feature] { $branch }-grenen krävs för att starta en funktion
        [release] { $branch }-grenen krävs för att starta en utgåva
       *[hotfix] Förgreningen { $branch } krävs för att starta en snabbkorrigering
    }

core-system-unknown-gitflow-branch-type-2 = Okänd Gitflow-grentyp.
core-system-the-tag-is-invalid = Taggen { $tag } är ogiltig.
core-system-tag-exists-and-does-not-point = Tagg { $tag } finns och pekar inte på en commit.

core-system-gitflow-branch-required-to-finish-this =
    { $kind ->
        [feature] Förgreningen { $branch } krävs för att slutföra den här funktionen.
        [release] Gren { $branch } krävs för att slutföra denna utgåva.
       *[hotfix] Förgrening { $branch } krävs för att slutföra den här snabbkorrigeringen.
    }

core-system-the-target-branch-is-checked-out = Målgrenen { $branch } checkas ut i { $path }.
core-system-tag-already-exists-and-does-not = Taggen { $tag } finns redan och matchar inte den här oavslutade åtgärden.

core-system-gitflow-nothing-to-finish =
    { $kind ->
        [feature] Inget funktion att slutföra
        [release] Inget släpp att slutföra
       *[hotfix] Inget hotfix att slutföra
    }

core-system-branch-is-required-to-finish-feature = { $branch } gren krävs för att slutföra funktionen

core-system-gitflow-branch-required-to-finish =
    { $kind ->
        [feature] { $branch }-grenen krävs för att slutföra funktionen
        [release] Gren { $branch } krävs för att slutföra utgåvan
       *[hotfix] Grenen { $branch } krävs för att slutföra snabbkorrigeringen
    }

core-system-a-default-branch-could-not-be = En standardgren kunde inte bestämmas. Grenstädning behöver en standardgren att jämföra med.
core-system-git-returned-an-incomplete-branch-record = Git returnerade en ofullständig grenpost.
core-system-could-not-inspect-gitmodules = Kunde inte inspektera .gitmodules: { $error }
core-system-gitmodules-must-be-a-regular-file = .gitmodules måste vara en vanlig fil.
core-system-could-not-read-gitmodules = Kunde inte läsa .gitmodules: { $error }
core-system-gitmodules-exceeds-the-1-mib-review = .gitmodules överskrider granskningsgränsen på 1 MiB.
core-system-the-path-is-no-longer-listed = Sökvägen är inte längre listad i .gitmodules.
core-system-more-than-one-submodule-uses-this = Mer än en undermodul använder denna sökväg i .gitmodules.
core-system-enter-a-remote-url-or-path = Ange en fjärr-URL eller sökväg utan kontrolltecken.
core-system-could-not-resolve-repository-folder = Det gick inte att lösa lagringsplatsmappen: { $error }
core-system-resolve-the-linked-submodule-folder-before = Lös den länkade undermodulmappen innan du uppdaterar dess URL.
core-system-gitmodules-changed-since-this-review-open = .gitmodules har ändrats sedan denna granskning. Öppna submoduldetaljerna igen.
core-system-this-revision-uses-git-lfs = Denna revision använder Git LFS. Installera Git LFS, kör git lfs install, och försök igen med checkout.
core-system-git-lfs-version-check-timed-out = Git LFS version check timeout.
core-system-could-not-check-the-target-tree = Det gick inte att kontrollera målträdet för Git LFS-attribut.
core-system-could-not-read-the-target-trees = Det gick inte att läsa målträdets Git LFS-attribut.
core-system-git-lfs-configuration-check-timed-out = Git LFS konfigurationskontrollen timeout.
core-system-git-lfs-did-not-report-its = Git LFS rapporterade inte sin cacheplats.
core-system-cache-cleanup-is-unavailable-for-a = Cache-städning är inte tillgänglig för ett anpassat eller delat Git LFS-lagringsdirigeri.
core-system-git-lfs-returned-an-unrecognized-cache = Git LFS returnerade en okänd cachekandidat. Uppdatera Git LFS och försök igen.
core-system-a-git-lfs-cache-object-points = Ett Git LFS cache-objekt pekar utanför sin förväntade plats.
core-system-git-lfs-returned-incomplete-cache-details = Git LFS returnerade ofullständig cacheinformation. Uppdatera Git LFS och försök igen.
core-system-git-returned-incomplete-lockable-attributes = Git returnerade ofullständiga låsbara attribut.
core-system-the-git-lfs-lock-server-did = Git LFS-låsservern svarade inte.
core-system-the-git-lfs-server-did-not = Git LFS-servern returnerade inte verifierat lås ägande.
core-system-missing-git-lfs-lock-id = Saknas Git LFS lås ID.
core-system-missing-git-lfs-lock-path = Saknas Git LFS låsväg.
core-system-an-ignore-rule-must-be-a = En ignoreringsregel måste vara en enda textrad.
core-system-could-not-read-gitignore-its-contents = Kunde inte läsa .gitignore; dess innehåll bevarades: { $error }
core-system-this-gitignore-contains-binary-or-unsupported = Denna .gitignore innehåller binära eller kodade data som inte stöds. Dess innehåll bevarades.
core-system-choose-an-empty-folder-for-a = Välj en tom mapp för ett nytt arkiv. Befintliga filer har inte ändrats.
core-system-repository-created-but-git-lfs-setup = Arkiv skapades, men Git LFS-inställningen slutfördes inte: { $message }. Kontrollera Git LFS-installationen och det befintliga pre-push-hooket, och försök igen att Initialisera LFS i arkivets inställningar.
core-system-text-cannot-be-saved-as = Denna text kan inte sparas som { $encoding }. Spara som UTF-8 för att bevara alla tecken.
core-system-set-your-name-and-email-profiles = Ange ditt namn och din e-postadress (Profiler eller Konton) först.
core-system-a-gpg-passphrase-cannot-contain-line = En GPG-lösenfras kan inte innehålla radbrytningar.
core-system-the-key-was-created-but-could = Nyckeln skapades men kunde inte hittas efteråt.
core-system-no-public-key-found-for = Ingen publik nyckel hittades för { $key }
core-system-the-backup-files-or-git-operation = Säkerhetskopieringsfilerna eller Git-åtgärden har ändrats. Granska kandidaterna igen innan du raderar dem.
core-system-gitcraft-is-closing = GitCraft stängs.
core-system-request-cancelled = Förfrågan avbruten
core-system-the-request-timed-out = Förfrågan löpte ut
core-system-read-cancelled-or-timed-out = Läsa avbruten eller löpte ut
core-system-git-command-timed-out-review-the = Git-kommando tog slut på tid. Granska arkivets status innan du försöker igen.
core-system-git-read-cancelled-or-timed-out = Git-läsning avbröts eller tog slut på tid.
core-system-git-output-exceeded-the-read-budget = Git-utdata överskred läsbudgeten
core-system-these-commits-include-a-merge-interactive = Dessa incheckningar inkluderar en merge. Interaktiv rebase över merge-incheckningar stöds inte.
core-system-could-not-locate-the-repositorys-git = Det gick inte att hitta förrådets Git-katalog.
core-system-finish-or-abort-the-current-replay = Avsluta eller avbryta den aktuella uppspelningen innan du startar en annan plan.
core-system-each-replay-step-must-identify-a = Varje uppspelningssteg måste identifiera en commit med dess fullständiga hash.
core-system-a-replay-command-must-be-one = En replay-kommando måste vara en icke-tom rad med maximalt 8192 bytes.
core-system-the-replay-plan-contains-a-merge = Replay-planen innehåller en merge-incheckning. Cherry-picka den individuellt för att välja en förälder.
core-system-could-not-prepare-a-merge-conflict = Det gick inte att förbereda en sammanslagningskonflikt. { $error }
core-system-the-folder-doesnt-exist = Mappen { $path } finns inte
core-system-is-not-a-git-repository = { $path } är inte ett Git-arkiv
core-system-the-selected-commit-is-no-longer = Den valda commiten är inte längre tillgänglig.
core-system-the-selected-commit-is-invalid = Den valda commiten är ogiltig.
core-system-this-repositorys-remote-isnt-on-a = Detta arkivets fjärr är inte anslutet till en ansluten tjänst ({ core-hosting-settings }).
core-system-enter-a-folder-name-without-parent = Ange ett mappnamn, utan överordnade kataloger.
core-system-no-available-clone-folder-name-was = Inget tillgängligt namn på klonmapp hittades. Välj ett annat namn eller en överordnad mapp.
core-system-enter-a-repository-url-or-path = Ange en URL eller sökväg till lagringsplatsen, utan kommandoalternativ.
core-system-use-a-single-valid-folder-name = Använd ett enda giltigt mappnamn i den valda överordnade mappen.
core-system-folder-already-exists-try = Mapp { $name } finns redan. Prova { $available }.
core-system-lfs-required-history-downloaded = { core-system-this-revision-uses-git-lfs } Git-historiken har laddats ner till { $folder }.
core-system-the-repository-was-cloned-but-its = Förrådet klonades, men dess undermoduler kunde inte initieras: { $message }
core-system-the-repository-was-cloned-but-the = Arkivet klonades, men den sparsamma checkouten kunde inte sättas upp.: { $message }
core-system-settings-path-has-no-parent = Inställningssökvägen har ingen överordnad sökväg
core-system-invalid-preferences-were-preserved-in = Ogiltiga inställningar bevarades i { $saved }.
core-system-could-not-read-the-existing-preferences = Kunde inte läsa { $path }: { $error }. De befintliga inställningarna bevarades.
core-system-restored-preferences-from-the-last-readable = Återställda inställningar från den senaste läsbara säkerhetskopian.
core-system-no-readable-backup-was-available = { $warning } Ingen läsbar säkerhetskopia fanns tillgänglig.
core-system-preferences-must-be-a-json-object = Inställningar måste vara ett JSON-objekt.
core-system-preferences-on-disk-are-invalid-restart = Inställningarna på disken är ogiltiga. Starta om för att återställa dem innan du sparar.
core-system-could-not-lock-the-preferences = Det gick inte att låsa inställningarna: { $error }
core-system-failed-to-open-path = Det gick inte att öppna sökvägen
core-system-failed-to-open = Det gick inte att öppna: { $error }
core-system-the-stash-message-contains-an-invalid = Stash-meddelandet innehåller ett ogiltigt tecken.
core-system-git-could-not-resolve-the-stash = Git kunde inte lösa läggningsvägen.
core-system-this-repository-does-not-have-a = Detta förråd har inte en filbaserad stash-logg som GitCraft kan redigera på ett säkert sätt.
core-system-could-not-lock-the-stash-list = Kunde inte låsa stash-listan: { $error }
core-system-that-stash-no-longer-exists = Den läggningen existerar inte längre.
core-system-the-selected-stash-moved-refresh-and = Det valda stashen har flyttats. Uppdatera och försök igen.
core-system-the-stash-log-is-incomplete = Läggningsloggen är ofullständig.
core-system-the-stash-log-entry-has-no = Stash-loggposten har inget meddelandefält.
core-system-the-stash-order-changed-refresh-and = Stash-ordningen har ändrats. Uppdatera och försök igen.
core-system-the-repository-window-has-closed = Förrådsfönstret har stängts.
core-system-paste-at-most-256-kb-at = Klistra in maximalt 256 KB i taget i terminalen.
core-system-that-terminal-has-closed = Den terminalen har stängt
core-system-terminal-input-is-busy-or-closed = Terminalinmatningen är upptagen eller stängd. Vänta innan du skickar mer inmatning.
core-system-the-update-feed-names-an-invalid = Uppdateringsfeeden namnger en ogiltig version.
core-system-the-newest-release-has-no-update = Den senaste versionen har ingen uppdatering för denna plattform.
core-system-the-update-feed-has-an-invalid = Uppdateringsfeeden har en ogiltig hämtningsadress.
core-system-the-update-feed-has-an-insecure = Uppdateringsfeeden har en osäker hämtningsadress.
core-system-the-update-signature-is-malformed = Uppdateringssignaturen är felaktigt formaterad.
core-system-the-update-public-key-is-invalid = Den publika nyckeln för uppdateringen är ogiltig.
core-system-the-updates-signature-doesnt-match-it = Uppdateringens signatur stämmer inte överens. Den installerades inte.
core-system-the-update-is-signed-for-version = Uppdateringen är signerad för version { $signed }, inte { $version }.
core-system-this-copy-was-installed-from-a = Denna kopia installerades från ett paket. Installera det nyare DEB- eller RPM-paketet från GitHub Releases.
core-system-updates-arent-available-on-this-platform = Uppdateringar är inte tillgängliga på den här plattformen.
core-system-the-update-feed-answered = Uppdateringsflödet svarade { $status }.
core-system-the-update-feed-is-too-large = Uppdateringsflödet är för stort.
core-system-the-update-feed-is-not-valid = Uppdateringsflödet är inte giltigt.
core-system-could-not-save-the-update = Det gick inte att spara uppdateringen: { $error }
core-system-the-download-answered = Nedladdningen svarade { $status }.
core-system-the-update-is-too-large = Uppdateringen är för stor.
core-system-could-not-find-gitcraft = Kunde inte hitta GitCraft: { $error }
core-system-could-not-identify-this-gitcraft-process = Det gick inte att identifiera denna GitCraft-process: { $error }
core-system-could-not-schedule-the-installer = Det gick inte att schemalägga installationsprogrammet: { $error }
core-system-this-copy-is-not-an-appimage = Denna kopia är inte en AppImage.
core-system-could-not-find-gitcrafts-application-bundle = Kunde inte hitta GitCrafts applikationspaket.
core-system-could-not-locate-windows-powershell = Det gick inte att hitta Windows PowerShell.
core-system-could-not-find-the-installed-gitcraft = Det gick inte att hitta den installerade GitCraft.
core-system-could-not-start-gitcraft-again = Kunde inte starta GitCraft igen: { $error }
core-system-the-update-is-not-an-appimage = Uppdateringen är inte en AppImage.
core-system-the-appimage-has-no-folder = AppImage har ingen mapp.
core-system-could-not-write-the-update-next = Det gick inte att skriva uppdateringen bredvid AppImage: { $error }
core-system-could-not-replace-the-appimage = Det gick inte att ersätta AppImage: { $error }
core-system-could-not-find-a-package-manager = Det gick inte att hitta en pakethanterare för att installera uppdateringen.
core-system-could-not-find-pkexec = Det gick inte att hitta pkexec, som ber om administratörsbehörighet. Installera uppdateringen med pakethanteraren.
core-system-could-not-ask-for-administrator-permission = Kunde inte begära administratörstillstånd.: { $error }
core-system-the-package-installer-failed = Paketinstalleraren misslyckades: { $error }
core-system-the-package-installer-exited-with = Paketinstallationsprogrammet avslutades med kod { $code }.
core-system-the-application-has-no-folder = Ansökan har ingen mapp.
core-system-could-not-unpack-the-update-next = Kunde inte packa upp uppdateringen bredvid GitCraft: { $error }
core-system-could-not-unpack-the-update = Det gick inte att packa upp uppdateringen: { $error }
core-system-the-update-holds-no-application = Uppdateringen innehåller ingen applikation.
core-system-could-not-move-the-current-gitcraft = Kunde inte flytta den aktuella GitCraft åt sidan: { $error }
core-system-could-not-install-the-update = Det gick inte att installera uppdateringen: { $error }
core-system-cannot-watch = Kan inte titta { $directory }: { $error }
core-system-workspace = Arbetsyta
core-system-could-not-write-the-workspace = Det gick inte att skriva till arbetsytan: { $error }
core-system-the-workspace-file-is-larger-than = Arbetsytans fil är större än 1 MiB.
core-system-could-not-read-the-workspace = Det gick inte att läsa arbetsytan: { $error }
core-system-this-is-not-a-gitcraft-workspace = Detta är inte en GitCraft-arbetsyta.
core-system-imported-workspace = Importerad arbetsyta
core-system-the-workspace-file-is-larger-than-2 = Arbetsytans fil är större än 8 MiB.
core-system-could-not-read-the-workspace-folders = Det gick inte att läsa arbetsytasmapparna: { $error }
core-system-folder-path-is-missing = Mappsökväg saknas
core-system-a-block-comment-in-the-workspace = En blockkommentar i arbetsytan är ofullständig.
core-system-this-linked-worktree-is-no-longer = Denna länkade arbetsträd är inte längre registrerad.
core-system-choose-a-worktree-folder-and-enter = Välj en arbetsträd-mapp och ange ett giltigt grennamn.
core-system-the-folder-already-has-a-worktree = Mappen { $path } har redan ett arbetsträd.
core-system-is-already-checked-out-at = { $branch } är redan utcheckad på { $path }.
core-system-the-folder-already-contains-files-choose = Mappen { $path } innehåller redan filer. Välj en tom eller ny mapp.
core-system-could-not-use = Kunde inte använda { $path }. { $error }
core-system-enter-a-valid-name-for-the = Ange ett giltigt namn för den nya grenen.
core-system-the-branch-already-exists-choose-the = Grenen { $branch } finns redan, välj den befintliga grenen eller ange ett nytt namn.
core-system-the-worktree-is-locked-disconnected-or = Arbetsträdet är låst, bortkopplat eller har flyttats. Uppdatera och granska det igen.
core-system-could-not-remove-the-stale-worktree = Kunde inte ta bort den föråldrade arbetsträd-registreringen. { $error }
core-system-the-worktree-registry-is-outside-the = Arbetsträdregistret är utanför arkivet.
core-system-the-worktree-is-locked-or-its = Arbetsträdet är låst eller dess Git-länk har ändrats.
core-system-the-worktree-registration-is-ambiguous-or = Arbetsträdregistreringen är tvetydig eller omdirigerad.
core-system-gits-registration-for-this-folder-could = Git:s registrering för denna mapp hittades inte.
core-system-the-worktree-was-reconnected-or-locked = Arbetsträdet har återanslutits eller låsts. Uppdatera och försök igen.
core-system-runtime-directory-not-private = Runtime-katalogen { $path } måste ägas av den aktuella användaren och ha behörigheterna 0700.
core-system-storage-directory-changed = Lagringskatalogen { $path } har ändrats. Starta om GitCraft innan du sparar till den.
core-system-storage-entry-not-file = Lagringsposten { $path } är inte en vanlig fil.
core-system-storage-entry-not-owned = Lagringsposten { $path } måste tillhöra den aktuella användaren och får inte vara skrivbar av andra användare.
core-system-storage-record-invalid = Lagringsmetadata på { $path } är ogiltiga eller inkompatibla. Återskapa dem innan du fortsätter.
core-system-storage-lock-not-owned = Förvaringslåset { $path } måste tillhöra den aktuella användaren.
core-system-storage-directory-not-owned = Lagringskatalogen { $path } måste tillhöra den aktuella användaren.
core-system-migration-conflict = Migreringen som registrerades vid { $path } står i konflikt med den här profilen. Återställ den ursprungliga platsen eller återställ den ofullständiga profilen manuellt.
core-system-migration-no-readable-preferences = Den valda äldre profilen har inga läsbara inställningar eller backup. Återställ dess inställningar innan du startar GitCraft.
core-system-sample-path-not-utf8 = Datamappen { $path } har tecken som GitCraft inte kan skicka till Git, så exempelprojektet kan inte skapas där.
core-system-formatter-executable = Välj en körbar formaterare med dess absoluta sökväg.
core-system-formatter-input-limit = Den externa formateringsprogrammet accepterar filer upp till 1 MiB.
core-system-formatter-failed = Det externa formateringsprogrammet misslyckades. { $error }
core-system-formatter-invalid = Formateringsprogrammet returnerade tom eller ogiltig UTF-8-text.
core-system-formatter-output-limit = Formateringsprogrammet överskred utdatagränsen.
core-system-duplicate-job = Denna Git-åtgärd körs redan.
