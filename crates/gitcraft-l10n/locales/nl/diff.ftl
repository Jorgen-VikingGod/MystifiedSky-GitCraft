diff-unstaged = Niet klaargezet
diff-staged = Klaargezet
diff-working-folder = Werkmap
diff-copy-previous-path = Vorige pad kopiëren
diff-previous-path = Vorige pad
diff-copy-current-path = Huidig pad kopiëren
diff-current-path = Huidig pad
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB

diff-size-bytes =
    { $count ->
        [one] { $count } byte
       *[other] { $count } bytes
    }

diff-cached-locally = Lokaal in cache geplaatst
diff-download-required = Download vereist
diff-git-lfs-status-unavailable = Git LFS status niet beschikbaar
diff-git-lfs-object = Git LFS-object
diff-object = Object { $oid }
diff-object-2 = Voorwerp { $old } → { $oid }
diff-install-or-enable-git-lfs-to = Installeer of schakel Git LFS in om het opgeslagen object te herstellen.
diff-the-working-file-contains-a-pointer = Het werkbestand bevat een aanwijzer. Download het object voordat u het herstelt.
diff-gitcraft-could-not-verify-this-pointer = GitCraft kon deze pointer niet verifiëren tegen het klaargezette en gecommitteerde bestand. Controleer die versies en eventuele Git LFS-extensies.
diff-restore-the-working-file-to-replace = Herstel het werkbestand om de aanwijzer te vervangen door de inhoud in de cache.
diff-download-this-revisions-object-to-the = Download het object van deze revisie naar de lokale cache.
diff-the-object-is-available-in-the = Het object is beschikbaar in de cache voor deze revisie.
diff-download-object = Object download
diff-restore-working-file = Werkbestand herstellen
diff-reveal-working-file = Werkbestand onthullen
diff-file-exceeds-the-preview-limit = Bestand overschrijdt de { $limit } voorbeeldlimiet
diff-binary-file = Binair bestand
diff-after = Na
diff-before = Voor
diff-load-preview-up-to-20-mib = Voorvertoning laden (tot 20 MiB)
diff-the-file-no-longer-matches-the = Het bestand komt niet meer overeen met de coderingsvoorvertoning. Controleer de indeling nogmaals voordat u het bestand opslaat.
diff-encoding = Codering
diff-keep-current-encoding = Huidige codering behouden
diff-utf-8-with-bom = UTF-8 met BOM
diff-line-endings = Einde-tekens
diff-keep-normal-save-behavior = Houd normaal opslaggedrag
diff-convert-all-to-lf = Alles naar LF converteren
diff-convert-all-to-crlf = Alles naar CRLF converteren

diff-only-the-line-endings-changed =
    Alleen de line endings zijn gewijzigd. Elke regel wordt als ongewijzigd weergegeven.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Gemengde CRLF en LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Gemengde CRLF en LF
    }

diff-preview = Voorbeeld
diff-review-file-format = Bestandsindeling controleren
diff-file-format-preview-unavailable = Bestandformaatvoorvertoning niet beschikbaar.

diff-file-format-summary =
    { $file }

    Decoder van de repository · { $decoder }
    Nieuwe editorregels · { $editor_endings }

    Op schijf
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } byte
       *[other] { $original_bytes } bytes
    }

    Na opslaan
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } byte
       *[other] { $output_bytes } bytes
    }

diff-preview-file-format = Voorbeeldbestandsindeling
diff-save-reviewed-format = Beoordeeld formaat opslaan
diff-the-editor-changed-review-the-file = De editor is gewijzigd. Controleer de bestandsindeling opnieuw.
diff-saved = Opgeslagen { $name } keer
diff-save-this-file-as-utf-8 = Dit bestand opslaan als UTF-8?
diff-the-current-encoding-cannot-represent-every = De huidige codering kan niet elk teken weergeven. Het originele bestand is ongewijzigd. Wilt u dit bestand converteren naar UTF-8 met een bytevolgordemarkering om uw tekst te behouden?
diff-save-as-utf-8 = Opslaan als UTF-8
diff-some-bytes-could-not-be-decoded = Sommige bytes konden niet worden gedecodeerd. Kies de juiste repository-codering voordat u bewerkt.
diff-back-to-commit-details-esc = Terug naar commit details (Esc)
diff-back-to-comparison-esc = Terug naar vergelijking (Esc)
diff-back-to-working-changes-esc = Terug naar werkende wijzigingen (Esc)
diff-unstage-file = Bestand uit de index halen
diff-stage-file = Bestand klaarzetten
diff-binary = Binair
diff-previous-change = Vorige wijziging
diff-next-change = Volgende wijziging
diff-previous-change-shortcut = Vorige wijziging ({ $shortcut })
diff-next-change-shortcut = Volgende wijziging ({ $shortcut })
diff-diff-view = Diff-weergave
diff-file-view = Bestandsweergave
diff-hunk-view = Hunk View foto's
diff-inline-view = Inline weergave
diff-split-view = Split View gebruiken
diff-diff-display-settings = Diff weergave instellingen
diff-display = Weergave
diff-word-wrap = Woordwrap
diff-moved-to-line = Verplaatst naar lijn { $line }
diff-moved-from-line = Verplaatst van lijn { $line }
diff-collapse-unchanged-lines = Onveranderde regels samenvouwen

diff-show-hidden-unchanged-lines =
    { $count ->
        [one] Toon 1 onveranderde regel
       *[other] Toon { $count } onveranderde regels
    }

diff-diff-options = Diff-opties
diff-whitespace = Witruimte
diff-show-all-whitespace-changes = Toon alle wijzigingen in witruimte
diff-ignore-whitespace-at-line-ends = Negeer witruimte aan het einde van de regel
diff-ignore-changes-in-indentation-and-spacing = Wijzigingen in inspringing en afstand negeren
diff-ignore-all-whitespace = Alle witruimte negeren
diff-line-matching = Line Matching (en)
diff-algorithm-git-default = Git standaard
diff-algorithm-myers = Myers.
diff-algorithm-minimal = Minimaal
diff-algorithm-patience = Geduld.
diff-algorithm-histogram = Histogram
diff-context-lines = Contextlijnen
diff-reset-diff-options = Diff-opties opnieuw instellen
diff-preview-the-markdown = Bekijk een voorbeeld van de Markdown
diff-show-the-markdown-code = De Markdown-code weergeven
diff-find-in-file = Zoek in bestand
diff-lfs-locked-by-you = LFS door u vergrendeld
diff-another-user = Een andere gebruiker
diff-lfs-locked-by = LFS vergrendeld door { $owner }
diff-could-not-verify-lfs-lock = LFS-slot niet geverifieerd
diff-checking-lfs-lock = LFS-slot controleren…
diff-lfs-read-only = Alleen-lezen LFS
diff-lock-file = Vergrendel bestand
diff-edit-in-working-directory = Bewerken in Werkdirectory
diff-edit-this-file = Dit bestand bewerken
diff-edit-the-working-folder-copy-of = De werkmapkopie van dit bestand bewerken
diff-save-changes = Wijzigingen opslaan
diff-save-ctrl-s = Opslaan (Ctrl+S)
diff-cancel = Annuleren
diff-review-format = Het formaat van de recensie…
diff-blame = Blame
diff-history = Geschiedenis
diff-open-the-current-file-in-your = Open het huidige bestand in uw geconfigureerde editor
diff-open-working-copy = Werkkopie openen
diff-this-file-does-not-exist-in = Dit bestand bestaat niet in de werkmap.
diff-loading = Aan het laden…
diff-this-diff-exceeded-the-hunk-limit = Dit verschil overschreed de hunk limiet. Toont de volledige vergelijking met acties op bestandsniveau.
diff-find-in-modified = Zoeken in Gewijzigd
diff-find-in-original = Zoek in Origineel
diff-comparing = Vergelijken…
diff-loading-diff = Diff laden…
diff-no-text-changes-to-show = Geen tekstwijzigingen weer te geven.

diff-show-unchanged-lines-above =
    { $count ->
        [one] Toon nog 1 onveranderde regel hierboven
       *[other] Toon nog { $count } onveranderde regels hierboven
    }

diff-show-unchanged-lines-below =
    { $count ->
        [one] Toon nog 1 onveranderde regel
       *[other] Toon nog { $count } onveranderde regels
    }

diff-stage-hunk = Stage Hunk spelen

diff-stage-lines =
    { $count ->
        [one] { $count } Regel klaargezet
       *[other] { $count } Regels klaargezet
    }

diff-discard-hunk = Hunk verwerpen

diff-discard-lines =
    { $count ->
        [one] { $count } regel verwijderen
       *[other] { $count } lijnen weggooien
    }

diff-stash-hunk = Stash Hunk spelen
diff-stash-selected-lines = Geselecteerde regels stashen
diff-unstage-hunk = Hunk onklaar maken

diff-unstage-lines =
    { $count ->
        [one] { $count } regel uit de staging area halen
       *[other] { $count } regels uit de staging area halen
    }

diff-stash-lines =
    { $count ->
        [one] Stash { $count } lijn
       *[other] Stash { $count } lijnen
    }

diff-select-all-changes-in-hunk = Selecteer Alle Wijzigingen in Hunk
diff-clear-line-selection = Lijnselectie wissen

diff-copy-lines =
    { $count ->
        [one] { $count } regel kopiëren
       *[other] Kopieer { $count } regels
    }

diff-copy-hunk = Kopieer Hunk
diff-revert-hunk-in-working-tree = Reverteer Hunk in Werkruimte

diff-revert-lines-in-working-tree =
    { $count ->
        [one] Wijzigingen in { $count } regel in de werkmap terugdraaien
       *[other] Wijzigingen in { $count } regels in de werkmap terugdraaien
    }

diff-apply-the-inverse-of-this-hunk = Pas de inverse van deze hunk toe op je werkmap

diff-discard-lines-confirm =
    { $count ->
        [one] { $count } regel verwijderen?
       *[other] { $count } lijnen weggooien?
    }

diff-discard-this-hunk = Deze hunk verwerpen?
diff-discard = Verwerpen
diff-these-changes-are-removed-from-the = Deze wijzigingen zijn verwijderd uit de werkmap. U kunt ze terugbrengen met Ongedaan maken.

diff-fold-line =
    { $action ->
        [unfold] Ontvouw lijn { $line }
       *[fold] Vouw lijn { $line }
    }

diff-go-to-sticky-line = Ga naar lijn { $line }
diff-fold-all = Alles vouwen
diff-unfold-all = Alles ontvouwen
diff-side-by-side = Zij aan zij
diff-swipe = Schuiven
diff-onion-skin = Uienvel
diff-difference = Verschil
diff-image-view = Afbeelding
diff-swipe-position = Positie van de scheidslijn
diff-swipe-how-to = Sleep om de scheidslijn te verplaatsen, houd Shift ingedrukt en sleep om te pannen, of zet de focus erop en gebruik de pijltjestoetsen.
diff-needs-both-versions = Vereist beide versies
diff-fit = Pasvorm
diff-actual-size = Werkelijke grootte
diff-show-one-image-pixel-per-screen = Toon één beeldpixel per schermpixel
diff-linked-zoom = Gekoppelde zoom
diff-after-opacity = Na transparantie
diff-drag-to-pan-both-images = Sleep om beide afbeeldingen te pannen
diff-drag-to-pan = Sleep om te pannen
diff-image-sensitivity = Gevoeligheid
diff-image-sensitivity-tip = Hoeveel een pixel moet verschillen om als gewijzigd te tellen. Lager is strenger.
diff-comparing-images = Afbeeldingen worden vergeleken…
diff-image-pixels-changed =
    { $count ->
        [one] { $count } pixel gewijzigd ({ $percent } %)
       *[other] { $count } pixels gewijzigd ({ $percent } %)
    }
diff-images-identical = De afbeeldingen zijn identiek.
diff-image-different-sizes = De afbeeldingen hebben verschillende afmetingen; gebieden buiten de overlapping tellen als gewijzigd.
diff-image-compared-reduced = Vergeleken in verkleinde grootte.
diff-could-not-compare-images = Kon deze afbeeldingen niet vergelijken: { $error }
diff-image-too-large = { $width } × { $height } pixels zijn te groot om weer te geven
diff-no-image = Geen afbeelding gevonden
diff-loading-image = Afbeelding wordt geladen…
diff-could-not-preview-this-image = Kon deze afbeelding niet voorproberen.
diff-json-syntax-error = JSON-syntaxfout. { $error }
diff-synchronize-scrolling = Scrollen synchroniseren
diff-resize-comparison-panes = Vergelijkingsvensters vergroten of verkleinen
diff-original = Origineel
diff-modified = Gewijzigd
diff-cursor-undo = Cursor ongedaan maken
diff-cursor-redo = Cursor Herstellen
diff-copy-with-syntax-highlighting = Kopiëren met syntaxismarkering
diff-previous = Vorige
diff-previous-match-shift-enter = Vorige wedstrijd (Shift+Enter)
diff-next = Volgende
diff-next-match-enter = Volgende wedstrijd (Enter)
diff-match-case = Casus matchen
diff-word = Woord
diff-match-whole-word = Overeenkomen met heel woord
diff-use-regular-expression = Gebruik reguliere expressie
diff-invalid-regular-expression = Ongeldige reguliere expressie
diff-no-matches = Geen wedstrijden gevonden
diff-close-find = Sluit zoeken
diff-go-to-line-hint = Rij (1-{ $lines }) of rij:kolom
diff-enter-a-line-from-1-to = Voer een regel in van 1 tot { $lines }
diff-close-go-to-line = Sluiten Ga naar Line
diff-open-a-text-file-to-go-to = Een tekstbestand openen om naar een regel te gaan
diff-replace = Vervangen
diff-show-replacement-controls = Vervangende besturingselementen weergeven
diff-replace-with = Vervangen door
diff-replace-match = Match Vervangen
diff-replace-all = Alles vervangen
diff-the-result-would-be-larger-than = Het resultaat zou groter zijn dan 8 MiB, dus er werd niets vervangen.
diff-copy = Kopiëren
diff-select-all = Alles selecteren
diff-diff-overview = Diff overzicht
diff-minimap = Minimap
diff-minimap-status = Links groene markeringen voor toevoegingen, blauwe markeringen voor wijzigingen en rode markeringen voor verwijderingen. De twee banen rechts tonen eerst de klaargezette wijzigingen en daarna de niet-klaargezette wijzigingen.
diff-gutter-staged = Klaargezette wijziging. Rechtsklik om de hunk te onklaar te zetten.
diff-gutter-unstaged = Niet-klaargezette wijziging. Rechtsklik voor hunk-acties.
diff-gutter-hunk = Blok { $number }
diff-more-unicode-characters-in-this-file = Meer Unicode-tekens in dit bestand. Toont de eerste 1000 overeenkomsten.
diff-invisible-unicode-character-u = Onzichtbaar Unicode-teken U+{ $code }
diff-unicode-character-u-resembles = Unicode-teken U+{ $code } lijkt op { $other }
diff-unicode-character-u-resembles-u = Unicode karakter U+{ $code } lijkt op U+{ $other }
diff-outline = Outline
diff-filter-symbols = Filter declaraties en koppen
diff-outline-empty = Geen overeenkomende verklaringen of koppen.
diff-outline-limit = Resultaten van de eerste { $count } inzendingen worden getoond.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = Alle lijnen
diff-search-deletions = Verwijderde regels
diff-search-additions = Toegevoegde lijnen
diff-search-context = Onveranderde lijnen
diff-inline-blame = In-line Blame
diff-inline-blame-paused = Inline blame wordt gepauzeerd terwijl dit bestand niet-opgeslagen bewerkingen heeft.
diff-inline-blame-stale = Blame komt niet langer overeen met dit bestand. Ververs de diff om het opnieuw te proberen.
diff-json-compare = JSON-waarden vergelijken
diff-json-invalid = Beide versies moeten geldige JSON bevatten. Gebruik de tekstvergelijking om deze wijzigingen te bekijken.
diff-json-same = De geparste JSON-waarden komen overeen. Controleer de tekstdiff op dubbele sleutels en verschillen in precisie van getallen.
diff-json-shortened = ... Open de tekstdiff om de resterende wijzigingen te bekijken.

diff-json-result =
    Elk pad toont de vorige waarde (-) en de nieuwe waarde (+).Array's gebruiken positie, dubbele sleutels gebruiken de laatste waarde.

    { $changes }

diff-external-update = Het bestand is gewijzigd buiten GitCraft of kon niet worden geverifieerd. Controleer de schijfversie voordat u opslaat.
diff-copy-unsaved = Niet-opgeslagen tekst kopiëren
diff-reload-working = Herladen vanaf schijf
diff-format-buffer = Formatteren met extern gereedschap
diff-formatter-error = Formatteren is mislukt
diff-formatter-unchanged = De opmaak gaf dezelfde tekst als resultaat.
diff-formatter-title = Voorbeeld van opgemaakte tekst
diff-formatter-review = Bekijk de opgemaakte tekst. Het toepassen ervan wijzigt de conceptversie. Sla apart op om het bestand te schrijven.
diff-formatter-apply = Toepassen op Concept
diff-formatter-final-newline = eindelijk nieuwe regel aanwezig
diff-formatter-no-final-newline = geen eindelijk nieuwe regel
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = Huidige regeleinden: { $details }
diff-formatter-endings-after = Opgemaakte regeleinden: { $details }
diff-ignore-blank-lines = Wijzigingen in lege regels negeren
diff-character-marks = Markeer gewijzigde tekens binnen woorden
diff-recovery-found = GitCraft heeft een niet-opgeslagen concept voor dit bestand gevonden. Het bestand op de schijf blijft ongewijzigd als u het herstelt.
diff-recovery-restore = Concept herstellen
diff-recovery-remove = Opgeslagen concept verwijderen
diff-recovery-unavailable = Back-up van de conceptversie is niet beschikbaar. Een ander venster kan dit bestand bewerken, of de back-up kon niet worden geschreven.
diff-recovery-conflict = Het bestand op schijf is gewijzigd. Kopieer de tekst hieronder voordat u dit concept sluit. GitCraft bewaart de schijfversie.
diff-recovery-loading = Controleren op een niet-opgeslagen concept…
diff-recovery-cleanup = GitCraft kon de back-up niet verwijderen. Open het bestand opnieuw om de opgeslagen conceptversie te bekijken of probeer het opnieuw te verwijderen.
diff-recovery-retry = Probeer conceptback-up opnieuw
diff-structure-title = Structuurwijzigingen in { $file }
diff-structure-limit = Vergelijk bestanden tot 1 MiB per versie.
diff-compare-toml = Vergelijk TOML-waarden
diff-compare-json-lines = Vergelijk JSON-lijnen
diff-compare-blocks = Vergelijking Declaraties
diff-json-lines-invalid = Elke regel in beide bestanden moet één JSON-waarde bevatten.

diff-json-lines-result =
    Het eerste padnummer is de recordindex, beginnend bij nul. Vorige waarden gebruiken - en nieuwe waarden gebruiken +. Duplicate sleutels gebruiken de laatste waarde.

    { $changes }

diff-toml-limit = Er zijn te veel TOML-items of hun paden zijn te lang. Gebruik in plaats daarvan de tekstvergelijking.
diff-toml-invalid = Beide versies moeten geldige TOML bevatten.
diff-toml-same = De geparseerde TOML-waarden komen overeen. Opmerkingen en sleutelvolgorde worden genegeerd.

diff-toml-result =
    Elk pad toont de vorige waarde (-) en de nieuwe waarde (+) en de matrixindexen beginnen bij nul.

    { $changes }

diff-structure-source-limit = Vergelijk tot 20000 regels per versie met maximaal 2000 bytes per regel.
diff-structure-no-blocks = Er zijn geen benoemde blokken herkend. Controleer de tekstvergelijking.
diff-structure-order = De volgorde van de verklaringen is veranderd.
diff-structure-other = Tekst of lay-out buiten de herkende blokken is gewijzigd.
diff-structure-same-blocks = De herkende declaraties komen overeen. Controleer de tekst diff voor details.

diff-structure-blocks =
    Vorige (-) en nieuwe (+) regels voor gewijzigde declaraties. Deze samenvatting herkent genoemde blokken met een open haak op de declaratieregel. Het vergelijkt hun tekst, inclusief opmaak.

    { $changes }

diff-hunk-only-line-endings =
    Alleen de regeleinden zijn gewijzigd.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Gemengde CRLF en LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Gemengde CRLF en LF
    }
