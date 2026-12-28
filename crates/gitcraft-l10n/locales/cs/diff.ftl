diff-unstaged = Nepřipravené
diff-staged = Připravené
diff-working-folder = Pracovní složka
diff-copy-previous-path = Kopírování předchozí cesty
diff-previous-path = Předchozí cesta
diff-copy-current-path = Kopírovat aktuální cestu
diff-current-path = Aktuální cesta
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB

diff-size-bytes =
    { $count ->
        [one] { $count } bajt
        [few] { $count } bajty
       *[other] { $count } bajtů
    }

diff-cached-locally = Místně uložené v mezipaměti
diff-download-required = Je vyžadováno stažení
diff-git-lfs-status-unavailable = Stav Git LFS nedostupný
diff-git-lfs-object = Git LFS objekt
diff-object = Objekt { $oid }
diff-object-2 = Objekt { $old } → { $oid }
diff-install-or-enable-git-lfs-to = Nainstalujte nebo povolte Git LFS pro obnovení uloženého objektu.
diff-the-working-file-contains-a-pointer = Pracovní soubor obsahuje ukazatel. Před obnovením stáhněte objekt.
diff-gitcraft-could-not-verify-this-pointer = GitCraft nemohl ověřit tento ukazatel vůči připravenému a commitedu souboru. Zkontrolujte ty verze a jakékoli rozšíření Git LFS.
diff-restore-the-working-file-to-replace = Obnovte pracovní soubor a nahraďte jeho ukazatel obsahem z mezipaměti.
diff-download-this-revisions-object-to-the = Stáhnout objekt této revize do místní mezipaměti.
diff-the-object-is-available-in-the = Objekt je k dispozici v mezipaměti pro tuto revizi.
diff-download-object = Stáhnout objekt
diff-restore-working-file = Obnovení pracovního souboru
diff-reveal-working-file = Odhalení pracovního souboru
diff-file-exceeds-the-preview-limit = Soubor překračuje limit { $limit } náhledů
diff-binary-file = Binární soubor
diff-after = Po
diff-before = Před
diff-load-preview-up-to-20-mib = Načíst náhled (až 20 MiB)
diff-the-file-no-longer-matches-the = Soubor již neodpovídá náhledu kódování. Před uložením znovu zkontrolujte formát.
diff-encoding = Kódování
diff-keep-current-encoding = Zachovat aktuální kódování
diff-utf-8-with-bom = UTF-8 s BOM
diff-line-endings = Konce řádků
diff-keep-normal-save-behavior = Udržovat normální chování uložení
diff-convert-all-to-lf = Převést vše na LF
diff-convert-all-to-crlf = Převést vše na CRLF

diff-only-the-line-endings-changed =
    Změnily se pouze konce řádků. Každý řádek je zobrazen jako nezměněný.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Smíchané CRLF a LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Smíchané CRLF a LF
    }

diff-preview = Náhled
diff-review-file-format = Formát souboru pro kontrolu
diff-file-format-preview-unavailable = Předvstup formátu souboru nedostupný

diff-file-format-summary =
    { $file }

    Dekodér repozitáře · { $decoder }
    Nové řádky redaktoru · { $editor_endings }

    Na disku
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } bajt
        [few] { $original_bytes } bajty
       *[other] { $original_bytes } bajtů
    }

    Po uložení
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } bajt
        [few] { $output_bytes } bajty
       *[other] { $output_bytes } bajtů
    }

diff-preview-file-format = Formát souboru náhledu
diff-save-reviewed-format = Uložit recenzovaný formát
diff-the-editor-changed-review-the-file = Změnil se editor. Znovu zkontrolujte formát souboru.
diff-saved = Uloženo { $name } krát
diff-save-this-file-as-utf-8 = Uložit tento soubor jako UTF-8?
diff-the-current-encoding-cannot-represent-every = Aktuální kódování nemůže reprezentovat všechny znaky. Originální soubor zůstává nezměněn. Převést tento soubor do UTF-8 s byte-order mark pro zachování textu?
diff-save-as-utf-8 = Uložit jako UTF-8
diff-some-bytes-could-not-be-decoded = Některé bajty nebylo možné dekódovat. Před editací zvolte správné kódování úložiště.
diff-back-to-commit-details-esc = Zpět na detaily Commit (Esc)
diff-back-to-comparison-esc = Zpět na porovnání (Esc)
diff-back-to-working-changes-esc = Zpět na pracovní změny (Esc)
diff-unstage-file = Zrušit přípravu souboru
diff-stage-file = Připravit soubor
diff-binary = Binární
diff-previous-change = Předchozí změna
diff-next-change = Další změna
diff-previous-change-shortcut = Předchozí změna ({ $shortcut })
diff-next-change-shortcut = Další změna ({ $shortcut })
diff-diff-view = Zobrazení rozdílů
diff-file-view = Zobrazení souboru
diff-hunk-view = Zobrazení úseku
diff-inline-view = Inline zobrazení
diff-split-view = Rozdělený pohled
diff-diff-display-settings = Nastavení zobrazení rozdílů
diff-display = Displej
diff-word-wrap = Zalomení slova
diff-moved-to-line = Přesunuto na řádek { $line }
diff-moved-from-line = Přesunuto z řádku { $line }
diff-collapse-unchanged-lines = Sbalit nezměněné řádky

diff-show-hidden-unchanged-lines =
    { $count ->
        [one] Zobrazit 1 nezměněný řádek
        [few] Zobrazit { $count } nezměněné řádky
       *[other] Zobrazit { $count } nezměněných řádků
    }

diff-diff-options = Možnosti rozdílu
diff-whitespace = Mezery
diff-show-all-whitespace-changes = Zobrazit všechny změny mezer
diff-ignore-whitespace-at-line-ends = Ignorovat mezery na konci řádků
diff-ignore-changes-in-indentation-and-spacing = Ignorovat změny odsazení a mezer
diff-ignore-all-whitespace = Ignorovat všechny mezery
diff-line-matching = Porovnání řádků
diff-algorithm-git-default = Výchozí Git
diff-algorithm-myers = Myers
diff-algorithm-minimal = Minimální
diff-algorithm-patience = Patience
diff-algorithm-histogram = Histogram
diff-context-lines = Kontextové řádky
diff-reset-diff-options = Resetovat možnosti rozdílů
diff-preview-the-markdown = Náhled Markdownu
diff-show-the-markdown-code = Zobrazit kód Markdown
diff-find-in-file = Najít v souboru
diff-lfs-locked-by-you = LFS zamčený vámi
diff-another-user = jiný uživatel
diff-lfs-locked-by = LFS zamčený { $owner }
diff-could-not-verify-lfs-lock = Nelze ověřit zámek LFS
diff-checking-lfs-lock = Kontrola zámku LFS…
diff-lfs-read-only = LFS jen pro čtení
diff-lock-file = Zamknout soubor
diff-edit-in-working-directory = Editovat v pracovním adresáři
diff-edit-this-file = Upravit tento soubor
diff-edit-the-working-folder-copy-of = Upravit kopii tohoto souboru v pracovní složce
diff-save-changes = Uložit změny
diff-save-ctrl-s = Uložit (Ctrl+S)
diff-cancel = Zrušit
diff-review-format = Formát recenze…
diff-blame = Blame
diff-history = Historie
diff-open-the-current-file-in-your = Otevře aktuální soubor ve vašem nakonfigurovaném editoru
diff-open-working-copy = Otevřít pracovní kopii
diff-this-file-does-not-exist-in = Tento soubor neexistuje v pracovním adresáři.
diff-loading = Načítání…
diff-this-diff-exceeded-the-hunk-limit = Tento rozdíl překročil limit. Zobrazuje plné porovnání s akcemi na úrovni souboru.
diff-find-in-modified = Najít v Modified
diff-find-in-original = Najít v originále
diff-comparing = Porovnávání…
diff-loading-diff = Načítání rozdílu…
diff-no-text-changes-to-show = Žádné změny textu k zobrazení.

diff-show-unchanged-lines-above =
    { $count ->
        [one] Zobrazit 1 další nezměněný řádek výše
        [few] Zobrazit { $count } další nezměněné řádky výše
       *[other] Zobrazit { $count } dalších nezměněných řádků výše
    }

diff-show-unchanged-lines-below =
    { $count ->
        [one] Zobrazit 1 další nezměněný řádek
        [few] Zobrazit { $count } další nezměněné řádky
       *[other] Zobrazit { $count } dalších nezměněných řádků
    }

diff-stage-hunk = Připravit Hunk

diff-stage-lines =
    { $count ->
        [one] Připravit { $count } řádek
        [few] Připravit { $count } řádky
       *[other] Připravit { $count } řádků
    }

diff-discard-hunk = Odmítnout hunk

diff-discard-lines =
    { $count ->
        [one] Odmítnout { $count } řádek
        [few] Odmítnout { $count } řádky
       *[other] Odmítnout { $count } řádků
    }

diff-stash-hunk = Odložit Hunk
diff-stash-selected-lines = Odložit vybrané řádky
diff-unstage-hunk = Odebrat blok změn z indexu

diff-unstage-lines =
    { $count ->
        [one] Unstage { $count } linka
        [few] Unstage { $count } linky
       *[other] Unstage { $count } řádků
    }

diff-stash-lines =
    { $count ->
        [one] Stash { $count } řádek
        [few] Stash { $count } řádky
       *[other] Stash { $count } řádků
    }

diff-select-all-changes-in-hunk = Vybrat všechny změny v Hunk
diff-clear-line-selection = Vymazat výběr čáry

diff-copy-lines =
    { $count ->
        [one] Kopírovat { $count } řádek
        [few] Kopírovat { $count } řádky
       *[other] Kopírovat { $count } řádků
    }

diff-copy-hunk = Kopírovat hunk
diff-revert-hunk-in-working-tree = Revertovat Hunk v Pracovním stromu

diff-revert-lines-in-working-tree =
    { $count ->
        [one] Revertovat { $count } řádek v Pracovním stromu
        [few] Revertovat { $count } řádky v Pracovním stromu
       *[other] Revertovat { $count } řádků v Pracovním stromu
    }

diff-apply-the-inverse-of-this-hunk = Aplikovat inverzi tohoto hunku do vašeho pracovního adresáře

diff-discard-lines-confirm =
    { $count ->
        [one] Odmítnout { $count } řádek?
        [few] Odmítnout { $count } řádky?
       *[other] Odmítnout { $count } řádků?
    }

diff-discard-this-hunk = Odmítnout tento hunk?
diff-discard = Zahodit
diff-these-changes-are-removed-from-the = Tyto změny jsou z pracovní složky odstraněny a můžete je vrátit zpět pomocí příkazu Zpět.

diff-fold-line =
    { $action ->
        [unfold] Rozložit řádek { $line }
       *[fold] Skládací linka { $line }
    }

diff-go-to-sticky-line = Přejít na linku { $line }
diff-fold-all = Složit vše
diff-unfold-all = Rozbalit vše
diff-side-by-side = Boku po boku
diff-swipe = Přejetí
diff-onion-skin = Cibulová slupka
diff-difference = Rozdíl
diff-image-view = Obrázek
diff-swipe-position = Pozice přejetí
diff-swipe-how-to = Přetažením přesuňte oddělovač, se stisknutou klávesou Shift přetáhněte pro posun zobrazení, nebo jej zaměřte a použijte klávesy se šipkami.
diff-needs-both-versions = Vyžaduje obě verze
diff-fit = Přizpůsobit
diff-actual-size = Skutečná velikost
diff-show-one-image-pixel-per-screen = Zobrazit jeden obrazový pixel na obrazovku pixelu
diff-linked-zoom = Vzájemné zobrazení
diff-after-opacity = Po opačnosti
diff-drag-to-pan-both-images = Přetažením posuňte oba obrázky
diff-drag-to-pan = Přetažením posuňte
diff-image-sensitivity = Citlivost
diff-image-sensitivity-tip = Jak moc se musí pixel lišit, aby se počítal jako změněný. Nižší hodnota je přísnější.
diff-comparing-images = Porovnávání obrázků…
diff-image-pixels-changed =
    { $count ->
        [one] Změnil se { $count } pixel ({ $percent }%)
        [few] Změnily se { $count } pixely ({ $percent }%)
        [many] Změnilo se { $count } pixelů ({ $percent }%)
       *[other] Změnilo se { $count } pixelů ({ $percent }%)
    }
diff-images-identical = Obrázky jsou identické.
diff-image-different-sizes = Obrázky mají různé velikosti; oblasti mimo překryv se počítají jako změněné.
diff-image-compared-reduced = Porovnáno v zmenšené velikosti.
diff-could-not-compare-images = Tyto obrázky nebylo možné porovnat: { $error }
diff-image-too-large = { $width } × { $height } pixelů je příliš mnoho pro vykreslení
diff-no-image = Žádný obrázek
diff-loading-image = Načítání obrázku »…
diff-could-not-preview-this-image = Nelze tento obrázek předvstupovat
diff-json-syntax-error = Chyba syntaxe JSON. { $error }
diff-synchronize-scrolling = Synchronizace procházení
diff-resize-comparison-panes = Změna velikosti porovnávacích panelů
diff-original = Originál
diff-modified = Změněno
diff-cursor-undo = Zrušit kurzor
diff-cursor-redo = Opravit kurzor
diff-copy-with-syntax-highlighting = Kopírovat se zvýrazněním syntaxe
diff-previous = Předchozí
diff-previous-match-shift-enter = Předchozí zápas (Shift+Enter)
diff-next = Další
diff-next-match-enter = Další zápas (Enter)
diff-match-case = Sehodnotit případ
diff-word = Slovo
diff-match-whole-word = Shoda celého slova
diff-use-regular-expression = Použití regulárního výrazu
diff-invalid-regular-expression = Neplatný regulární výraz
diff-no-matches = Nebyly nalezeny žádné shody
diff-close-find = Zavřít hledání
diff-go-to-line-hint = Řádek (1–{ $lines }) nebo řádek:sloupce
diff-enter-a-line-from-1-to = Zadejte řádek od 1 do { $lines }
diff-close-go-to-line = Zavřít Přejít na Line
diff-open-a-text-file-to-go-to = Otevření textového souboru pro přechod na řádek
diff-replace = Nahradit
diff-show-replacement-controls = Zobrazit náhradní ovládací prvky
diff-replace-with = Nahradit tímto
diff-replace-match = Nahradit shodu
diff-replace-all = Nahradit vše
diff-the-result-would-be-larger-than = Výsledek by byl větší než 8 MiB, takže nic nebylo nahrazeno.
diff-copy = Kopírovat
diff-select-all = Vybrat vše
diff-diff-overview = Přehled funkce Diff
diff-minimap = Minimapa
diff-minimap-status = Vlevo zelené značky přidání, modré značky úprav a červené značky smazání. Dvě levice ukazují nejprve připravené změny a druhá nepřípravené změny.
diff-gutter-staged = Připravená změna. Klikněte pravým tlačítkem pro odpravu jejího hunku.
diff-gutter-unstaged = Nepřipravená změna. Klikněte pravým tlačítkem pro akce hunku.
diff-gutter-hunk = Blok { $number }
diff-more-unicode-characters-in-this-file = Více Unicode znaků v tomto souboru. Zobrazuje se prvních 1000 souhov.
diff-invisible-unicode-character-u = Neviditelný znak Unicode U+{ $code }
diff-unicode-character-u-resembles = Unicode znak U+{ $code } se podobá { $other }
diff-unicode-character-u-resembles-u = Unicode znak U+{ $code } připomíná U+{ $other }
diff-outline = Obrys
diff-filter-symbols = Deklarace a nadpisy filtrů
diff-outline-empty = Nebyly nalezeny žádné odpovídající deklarace nebo nadpisy.
diff-outline-limit = Zobrazují se výsledky z prvních { $count } položek.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = Všechny linky
diff-search-deletions = Odebrané řádky
diff-search-additions = Přidané linky
diff-search-context = Nezměněné řádky
diff-inline-blame = Autor změn přímo v řádku
diff-inline-blame-paused = Inline blame je pozastaven, pokud tento soubor má nezáchrané úpravy.
diff-inline-blame-stale = Blame již neodpovídá tomuto souboru. Obnovte diff a zkuste to znovu.
diff-json-compare = Porovnání hodnot JSON
diff-json-invalid = Obě verze musí obsahovat platný JSON. Tyto změny zkontrolujte pomocí textového rozdílu.
diff-json-same = Parsované hodnoty JSON odpovídají. Zkontrolujte textový diff na duplicitní klíče a rozdíly v přesnosti čísel.
diff-json-shortened = ... Otevřete textový diff pro přehled zbývajících změn.

diff-json-result =
    Každá cesta zobrazuje předchozí hodnotu (-) a novou hodnotu (+). Pole používají pozici, duplicitní klíče používají poslední hodnotu.

    { $changes }

diff-external-update = Soubor byl změněn mimo GitCraft nebo nebylo možné jej ověřit. Před uložením zkontrolujte verzi na disku.
diff-copy-unsaved = Kopírovat neuložený text
diff-reload-working = Znovu načíst z disku
diff-format-buffer = Formátování pomocí externího nástroje
diff-formatter-error = Formátování se nezdařilo
diff-formatter-unchanged = Formátovací nástroj vrátil stejný text.
diff-formatter-title = Náhled formátovaného textu
diff-formatter-review = Zkontrolujte formátovaný text. Použitím formátování změníte koncept. Uložte soubor samostatně.
diff-formatter-apply = Aplikovat na návrh
diff-formatter-final-newline = Přítomna finální nová řádka
diff-formatter-no-final-newline = Žádná finální nová řádka
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = Aktuální konce řádků: { $details }
diff-formatter-endings-after = Počet formátovaných konců řádků: { $details }
diff-ignore-blank-lines = Ignorovat změny v prázdných řádcích
diff-character-marks = Zvýraznění změněných znaků ve slovech
diff-recovery-found = GitCraft našel neuložený koncept tohoto souboru. Obnovení ponechá soubor na disku beze změn.
diff-recovery-restore = Obnovit návrh
diff-recovery-remove = Smazat uložený koncept
diff-recovery-unavailable = Záloha návrhu není dostupná. Jiný okní může tento soubor upravovat, nebo záloha se nemohla zapisovat.
diff-recovery-conflict = Soubor na disku se změnil. Před zavřením tohoto konceptu zkopírujte níže uvedený text. GitCraft zachová verzi na disku.
diff-recovery-loading = Kontrola neuloženého konceptu…
diff-recovery-cleanup = GitCraft se nemohl odstranit zálohu. Otevřete soubor pro prozkoumání uloženého návrhu nebo zkuste ho znovu smazat.
diff-recovery-retry = Opakovat zálohu konceptu
diff-structure-title = Změny ve struktuře v roce { $file }
diff-structure-limit = Porovnání souborů až do 1 MiB na verzi.
diff-compare-toml = Porovnat hodnoty TOML
diff-compare-json-lines = Porovnat JSON řádky
diff-compare-blocks = Porovnat deklarace
diff-json-lines-invalid = Každý řádek v obou souborech musí obsahovat jednu hodnotu JSON.

diff-json-lines-result =
    První číslo cesty je index záznamu, začíná nulou. Předchozí hodnoty používají - a nové hodnoty používající +. Duplicitní klíče používají poslední hodnotu.

    { $changes }

diff-toml-limit = Je zde příliš mnoho položek TOML nebo jsou jejich cesty příliš dlouhé. Použijte místo toho textový diff.
diff-toml-invalid = Obě verze musí obsahovat platný TOML.
diff-toml-same = Analyzované hodnoty TOML se shodují. Komentáře a pořadí klíčů jsou ignorovány.

diff-toml-result =
    Každá cesta zobrazuje předchozí hodnotu (-) a novou hodnotu (+), indexy pole začínají na nule.

    { $changes }

diff-structure-source-limit = Porovnání do 20000 řádků na verzi s maximálně 2000 bajty za řádek.
diff-structure-no-blocks = Nebyly rozpoznány žádné pojmenované bloky. Zkontrolujte rozdíly textu.
diff-structure-order = Změnilo se pořadí prohlášení.
diff-structure-other = Text nebo rozvržení mimo rozpoznané bloky se změnilo.
diff-structure-same-blocks = Rozpoznané deklarace se shodují. Podrobnosti naleznete v textu diff.

diff-structure-blocks =
    Předchozí (-) a nový (+) rozsah řádků pro změněné deklarace. Tento souhrn rozpozná pojmenované bloky s otevřenou závorkou na řádku deklarace a porovnává jejich text včetně formátování.

    { $changes }

diff-hunk-only-line-endings =
    Změnily se pouze konce řádků.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Smíchané CRLF a LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Smíchané CRLF a LF
    }
