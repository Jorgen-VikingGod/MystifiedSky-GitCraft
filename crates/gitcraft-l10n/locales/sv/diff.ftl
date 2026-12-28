diff-unstaged = Oförberedda
diff-staged = Förberedda
diff-working-folder = Arbetsmapp
diff-copy-previous-path = Kopiera föregående bana
diff-previous-path = Föregående sökväg
diff-copy-current-path = Kopiera aktuell bana
diff-current-path = Aktuell sökväg
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB

diff-size-bytes =
    { $count ->
        [one] { $count } byte
       *[other] { $count } bytes
    }

diff-cached-locally = Cachead lokalt
diff-download-required = Nedladdning krävs
diff-git-lfs-status-unavailable = Git LFS-status otillgänglig
diff-git-lfs-object = Git LFS- objekt
diff-object = Objekt { $oid }
diff-object-2 = Objekt { $old } → { $oid }
diff-install-or-enable-git-lfs-to = Installera eller aktivera Git LFS för att återställa det lagrade objektet.
diff-the-working-file-contains-a-pointer = Arbetsfilen innehåller en pekare. Hämta objektet innan du återställer det.
diff-gitcraft-could-not-verify-this-pointer = GitCraft kunde inte verifiera denna pekare mot den förberedda och incheckade filen. Kontrollera dessa versioner och eventuella Git LFS-tillägg.
diff-restore-the-working-file-to-replace = Återställ arbetsfilen för att ersätta dess pekare med det cachelagrade innehållet.
diff-download-this-revisions-object-to-the = Ladda ner objektet för denna revision till den lokala cachen.
diff-the-object-is-available-in-the = Objektet är tillgängligt i cacheminnet för den här revisionen.
diff-download-object = Ladda ner objekt
diff-restore-working-file = Återställ arbetsfil
diff-reveal-working-file = Visa arbetsfil
diff-file-exceeds-the-preview-limit = Filen överskrider gränsen för { $limit } förhandsvisningar
diff-binary-file = Binär fil
diff-after = Efter
diff-before = Före
diff-load-preview-up-to-20-mib = Ladda förhandsgranskning (upp till 20 MiB)
diff-the-file-no-longer-matches-the = Filen matchar inte längre förhandsgranskningen av kodningen. Granska formatet igen innan du sparar.
diff-encoding = Kodning
diff-keep-current-encoding = Behåll nuvarande kodning
diff-utf-8-with-bom = UTF-8 med BOM
diff-line-endings = Radändar
diff-keep-normal-save-behavior = Behåll normal sparbeteende
diff-convert-all-to-lf = Konvertera alla till LF
diff-convert-all-to-crlf = Konvertera alla till CRLF

diff-only-the-line-endings-changed =
    Endast radändarna har ändrats. Varje rad visas som oförändrad.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Blandade CRLF och LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Blandade CRLF och LF
    }

diff-preview = Förhandsgranska
diff-review-file-format = Granska filformat
diff-file-format-preview-unavailable = Filformatförhandsgranskning inte tillgänglig

diff-file-format-summary =
    { $file }

    Repository-avkodare · { $decoder }
    Nya redigeringsrader · { $editor_endings }

    På disk
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } byte
       *[other] { $original_bytes } bytes
    }

    Efter sparande
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } byte
       *[other] { $output_bytes } bytes
    }

diff-preview-file-format = Förhandsgranska filformat
diff-save-reviewed-format = Spara granskat format
diff-the-editor-changed-review-the-file = Redigeraren har ändrats. Kontrollera filformatet igen.
diff-saved = Sparade { $name } gånger
diff-save-this-file-as-utf-8 = Spara den här filen som UTF-8?
diff-the-current-encoding-cannot-represent-every = Den nuvarande kodningen kan inte representera alla tecken. Originalfilen är oförändrad. Konvertera denna fil till UTF-8 med en byte-ordningsmark för att bevara din text?
diff-save-as-utf-8 = Spara som UTF-8
diff-some-bytes-could-not-be-decoded = Vissa byte kunde inte avkodas. Välj rätt kodning för arkivet innan du redigerar.
diff-back-to-commit-details-esc = Tillbaka till commit-detaljer (Esc)
diff-back-to-comparison-esc = Tillbaka till jämförelse (Esc)
diff-back-to-working-changes-esc = Tillbaka till arbetsändringar (Esc)
diff-unstage-file = Ångra förberedelse av fil
diff-stage-file = Förbered fil
diff-binary = Binär
diff-previous-change = Föregående ändring
diff-next-change = Nästa ändring
diff-previous-change-shortcut = Föregående ändring ({ $shortcut })
diff-next-change-shortcut = Nästa ändring ({ $shortcut })
diff-diff-view = Diff- vy
diff-file-view = Filvy
diff-hunk-view = Hunk View bilder
diff-inline-view = Inline-vy
diff-split-view = Split View-vy
diff-diff-display-settings = Inställningar för Diff-visning
diff-display = Visa
diff-word-wrap = Ordavbrott
diff-moved-to-line = Flyttad till rad { $line }
diff-moved-from-line = Flyttad från rad { $line }
diff-collapse-unchanged-lines = Sammanfäll oförändrade rader

diff-show-hidden-unchanged-lines =
    { $count ->
        [one] Visa 1 oförändrad rad
       *[other] Visa { $count } oförändrade rader
    }

diff-diff-options = Diff- alternativ
diff-whitespace = Mellanslag
diff-show-all-whitespace-changes = Visa alla ändringar av blanksteg
diff-ignore-whitespace-at-line-ends = Ignorera blanksteg i radslut
diff-ignore-changes-in-indentation-and-spacing = Ignorera ändringar i indrag och avstånd
diff-ignore-all-whitespace = Ignorera alla blanksteg
diff-line-matching = Matchning av linjer
diff-algorithm-git-default = Git- standard
diff-algorithm-myers = Myers
diff-algorithm-minimal = Minimal
diff-algorithm-patience = Tålamod.
diff-algorithm-histogram = Histogram
diff-context-lines = Kontextlinjer
diff-reset-diff-options = Återställ diff- alternativ
diff-preview-the-markdown = Förhandsgranska Markdown
diff-show-the-markdown-code = Visa Markdown-koden
diff-find-in-file = Sök i fil
diff-lfs-locked-by-you = LFS låst av dig
diff-another-user = en annan användare
diff-lfs-locked-by = LFS låst av { $owner }
diff-could-not-verify-lfs-lock = Kunde inte verifiera LFS-lås
diff-checking-lfs-lock = Kontrollera LFS-lås…
diff-lfs-read-only = LFS skrivskyddat
diff-lock-file = Lås fil
diff-edit-in-working-directory = Redigera i arbetskatalog
diff-edit-this-file = Redigera denna fil
diff-edit-the-working-folder-copy-of = Redigera arbetsmappens kopia av den här filen
diff-save-changes = Spara ändringar
diff-save-ctrl-s = Spara (Ctrl+S)
diff-cancel = Avbryt
diff-review-format = Format för granskning…
diff-blame = Blame
diff-history = Historik
diff-open-the-current-file-in-your = Öppna den aktuella filen i din konfigurerade redigerare
diff-open-working-copy = Öppna arbetskopia
diff-this-file-does-not-exist-in = Den här filen finns inte i arbetskatalogen.
diff-loading = Laddar…
diff-this-diff-exceeded-the-hunk-limit = Denna diff överskred hunk-gränsen. Visar den fullständiga jämförelsen med åtgärder på filnivå.
diff-find-in-modified = Hitta i Modifierad
diff-find-in-original = Hitta i Original
diff-comparing = Jämför…
diff-loading-diff = Laddar diff…
diff-no-text-changes-to-show = Inga textändringar som ska visas.

diff-show-unchanged-lines-above =
    { $count ->
        [one] Visa 1 fler oförändrad rad ovanför
       *[other] Visa { $count } fler oförändrade rader ovanför
    }

diff-show-unchanged-lines-below =
    { $count ->
        [one] Visa 1 oförändrad rad till
       *[other] Visa { $count } fler oförändrade rader
    }

diff-stage-hunk = Förbered Hunk

diff-stage-lines =
    { $count ->
        [one] Förbered { $count } rad
       *[other] Förbered { $count } rader
    }

diff-discard-hunk = Kassera hunk

diff-discard-lines =
    { $count ->
        [one] Kassera { $count } rad
       *[other] Kassera { $count } rader
    }

diff-stash-hunk = Lägg undan Hunk
diff-stash-selected-lines = Lägg undan valda rader
diff-unstage-hunk = Ta bort ändringsblocket från index

diff-unstage-lines =
    { $count ->
        [one] Avförbered { $count } rad
       *[other] Avförbered { $count } rader
    }

diff-stash-lines =
    { $count ->
        [one] Stash { $count } linje
       *[other] Stash { $count } linjer
    }

diff-select-all-changes-in-hunk = Markera alla ändringar i Hunk
diff-clear-line-selection = Rensa linjemarkering

diff-copy-lines =
    { $count ->
        [one] Kopiera { $count } rad
       *[other] Kopiera { $count } rader
    }

diff-copy-hunk = Kopiera Hunk
diff-revert-hunk-in-working-tree = Återställ Hunk i Arbetssträdet

diff-revert-lines-in-working-tree =
    { $count ->
        [one] Återställ { $count } rad i Arbetssträdet
       *[other] Återställ { $count } rader i Arbetssträdet
    }

diff-apply-the-inverse-of-this-hunk = Applicera den inversa av denna bit till din arbetskatalog

diff-discard-lines-confirm =
    { $count ->
        [one] Kassera { $count } rad?
       *[other] Kassera { $count } rader?
    }

diff-discard-this-hunk = Kassera detta hunk?
diff-discard = Förkasta
diff-these-changes-are-removed-from-the = Dessa ändringar tas bort från arbetsmappen och kan återställas med Ångra.

diff-fold-line =
    { $action ->
        [unfold] Utveckla rad { $line }
       *[fold] Vik ihop rad { $line }
    }

diff-go-to-sticky-line = Gå till linje { $line }
diff-fold-all = Vik ihop alla
diff-unfold-all = Utveckla alla
diff-side-by-side = Sida vid sida
diff-swipe = Svep
diff-onion-skin = Lökskal
diff-difference = Skillnad
diff-image-view = Bild
diff-swipe-position = Svepposition
diff-swipe-how-to = Dra för att flytta avdelaren, håll Skift och dra för att panorera, eller fokusera den och använd piltangenterna.
diff-needs-both-versions = Behöver båda versionerna
diff-fit = Anpassa
diff-actual-size = Faktisk storlek
diff-show-one-image-pixel-per-screen = Visa en bildpixel per skärmpixel
diff-linked-zoom = Länkad zoom
diff-after-opacity = Efter opacitet
diff-drag-to-pan-both-images = Dra för att panorera båda bilderna
diff-drag-to-pan = Dra för att panorera
diff-image-sensitivity = Känslighet
diff-image-sensitivity-tip = Hur olika en pixel måste vara för att räknas som ändrad. Lägre värde är mer strikt.
diff-comparing-images = Jämför bilder…
diff-image-pixels-changed =
    { $count ->
        [one] { $count } pixel ändrad ({ $percent }%)
       *[other] { $count } pixlar ändrade ({ $percent }%)
    }
diff-images-identical = Bilderna är identiska.
diff-image-different-sizes = Bilderna har olika storlekar; områden utanför överlappningen räknas som ändrade.
diff-image-compared-reduced = Jämfördes i reducerad storlek.
diff-could-not-compare-images = Kunde inte jämföra dessa bilder: { $error }
diff-image-too-large = { $width } × { $height } pixlar är för många för att renderas
diff-no-image = Ingen bild hittades
diff-loading-image = Laddar bild…
diff-could-not-preview-this-image = Kunde inte förhandsgranska denna bild
diff-json-syntax-error = JSON-syntaxfel. { $error }
diff-synchronize-scrolling = Synkronisera scrollning
diff-resize-comparison-panes = Ändra storlek på jämförelsefönster
diff-original = Original
diff-modified = Ändrad
diff-cursor-undo = Markören Ångra
diff-cursor-redo = Återställ markör
diff-copy-with-syntax-highlighting = Kopiera med syntaxmarkering
diff-previous = Föregående
diff-previous-match-shift-enter = Föregående match (Shift+Enter)
diff-next = Nästa
diff-next-match-enter = Nästa match (Enter)
diff-match-case = Matcha versaler
diff-word = Ord
diff-match-whole-word = Matcha hela ordet
diff-use-regular-expression = Använd reguljära uttryck
diff-invalid-regular-expression = Ogiltigt reguljärt uttryck
diff-no-matches = Inga matchningar hittades
diff-close-find = Stäng hitta
diff-go-to-line-hint = Rad (1–{ $lines }) eller rad:kolumn
diff-enter-a-line-from-1-to = Ange en rad från 1 till { $lines }
diff-close-go-to-line = Stäng Gå till Line
diff-open-a-text-file-to-go-to = Öppna en textfil för att gå till en rad
diff-replace = Ersätt
diff-show-replacement-controls = Visa ersättningskontroller
diff-replace-with = Ersätt med
diff-replace-match = Ersätt matchning
diff-replace-all = Ersätt alla
diff-the-result-would-be-larger-than = Resultatet skulle bli större än 8 MiB, så ingenting ersattes.
diff-copy = Kopiera
diff-select-all = Markera alla
diff-diff-overview = Översikt över Diff
diff-minimap = Minikarta
diff-minimap-status = Till vänster visar gröna markeringar tillägg, blåa markeringar ändringar och röda markeringar borttagningar. De två spåren till höger visar förberedda ändringar först och oförberedda ändringar sedan.
diff-gutter-staged = Förberedd ändring. Högerklicka för att avförbereda dess hunk.
diff-gutter-unstaged = Oförberedd ändring. Högerklicka för hunk-åtgärder.
diff-gutter-hunk = Block { $number }
diff-more-unicode-characters-in-this-file = Fler Unicode-tecken i den här filen. Visar de första 1 000 träffarna.
diff-invisible-unicode-character-u = Osynligt Unicode-tecken U+{ $code }
diff-unicode-character-u-resembles = Unicode-tecken U+{ $code } liknar { $other }
diff-unicode-character-u-resembles-u = Unicode-tecknet U+{ $code } liknar U+{ $other }
diff-outline = Kontur
diff-filter-symbols = Filtrera deklarationer och rubriker
diff-outline-empty = Inga matchande deklarationer eller rubriker.
diff-outline-limit = Visar resultat från de första { $count } posterna.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = Alla linjer
diff-search-deletions = Borttagna rader
diff-search-additions = Tillagda rader
diff-search-context = Oförändrade linjer
diff-inline-blame = Inbyggd Blame
diff-inline-blame-paused = Inline blame är pausat medan filen har osparade redigeringar.
diff-inline-blame-stale = Blame matchar inte längre denna fil. Uppdatera diff-filen och försök igen.
diff-json-compare = Jämför JSON-värden
diff-json-invalid = Båda versionerna måste innehålla giltig JSON. Använd textdiff för att granska dessa ändringar.
diff-json-same = De analyserade JSON-värdena stämmer överens. Kontrollera textdiffen för dubbla nycklar och skillnader i numerisk precision.
diff-json-shortened = ... Öppna textdiffen för att granska de återstående ändringarna.

diff-json-result =
    Varje sökväg visar det föregående värdet (-) och det nya värdet (+). Matriser använder position. Duplikatnycklar använder det senaste värdet.

    { $changes }

diff-external-update = Filen har ändrats utanför GitCraft eller kunde inte verifieras. Kontrollera diskversionen innan du sparar.
diff-copy-unsaved = Kopiera osparad text
diff-reload-working = Ladda om från disk
diff-format-buffer = Formatera med externt verktyg
diff-formatter-error = Formateringen misslyckades
diff-formatter-unchanged = Formateringsprogrammet returnerade samma text.
diff-formatter-title = Förhandsgranska formaterad text
diff-formatter-review = Granska den formaterade texten. Om du använder den ändras utkastet. Spara separat för att skriva filen.
diff-formatter-apply = Ansök till utkast
diff-formatter-final-newline = Slutlig ny rad närvarande
diff-formatter-no-final-newline = ingen slutlig radbrytning
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = Nuvarande radändelser: { $details }
diff-formatter-endings-after = Formaterade radslut: { $details }
diff-ignore-blank-lines = Ignorera ändringar i tomma rader
diff-character-marks = Markera ändrade tecken i ord
diff-recovery-found = GitCraft hittade ett osparat utkast för den här filen. Återställer du det lämnas filen oförändrad på disken.
diff-recovery-restore = Återställ utkast
diff-recovery-remove = Radera sparat utkast
diff-recovery-unavailable = Utkast-backup är inte tillgänglig. Ett annat fönster kan redigera denna fil, eller så kunde backuppen inte skrivas.
diff-recovery-conflict = Filen på disken har ändrats. Kopiera texten nedan innan du stänger detta utkast. GitCraft kommer att behålla diskversionen.
diff-recovery-loading = Kontrollera om det finns ett osparat utkast…
diff-recovery-cleanup = GitCraft kunde inte ta bort säkerhetskopian. Öppna filen igen för att granska det sparade utkastet eller försök att ta bort det igen.
diff-recovery-retry = Försök med utkastsäkerhetskopiering igen
diff-structure-title = Strukturförändringar { $file }
diff-structure-limit = Jämför filer upp till 1 MiB per version.
diff-compare-toml = Jämför TOML-värden
diff-compare-json-lines = Jämför JSON-linjer
diff-compare-blocks = Jämför deklarationer
diff-json-lines-invalid = Varje rad i båda filerna måste innehålla ett JSON-värde.

diff-json-lines-result =
    Det första sökvägsnumret är postindexet, som börjar på noll. Föregående värden använder - och nya värden används +. Duplicerade nycklar använder det sista värdet.

    { $changes }

diff-toml-limit = Det finns för många TOML- poster eller deras sökvägar är för långa. Använd textdiff istället.
diff-toml-invalid = Båda versionerna måste innehålla giltig TOML.
diff-toml-same = De tolkade TOML-värdena matchar. Kommentarer och nyckelordning ignoreras.

diff-toml-result =
    Varje sökväg visar det föregående värdet (-) och det nya värdet (+) och matrisens index börjar på noll.

    { $changes }

diff-structure-source-limit = Jämför upp till 20000 rader per version med maximalt 2000 bytes per rad.
diff-structure-no-blocks = Inga namngivna block hittades. Kontrollera textdiff.
diff-structure-order = Ordningen på förklaringarna har ändrats.
diff-structure-other = Text eller layout utanför de igenkända blocken har ändrats.
diff-structure-same-blocks = De identifierade deklarationerna matchar. Kontrollera textdiff för detaljer.

diff-structure-blocks =
    Föregående (-) och nya (+) radområden för ändrade deklarationer. Denna sammanfattning känner igen namngivna block med en öppnande parentes på deklarationsraden. Den jämför deras text, inklusive formatering.

    { $changes }

diff-hunk-only-line-endings =
    Bara radsluten ändrades.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Blandade CRLF och LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Blandade CRLF och LF
    }
