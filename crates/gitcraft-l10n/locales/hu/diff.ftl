diff-unstaged = Nincs előkészítve
diff-staged = Előkészítve
diff-working-folder = Munkahely
diff-copy-previous-path = Előző útvonal másolása
diff-previous-path = Előző út
diff-copy-current-path = Aktuális útvonal másolása
diff-current-path = Aktuális út
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB

diff-size-bytes =
    { $count ->
        [one] { $count } bájt
       *[other] { $count } bájt
    }

diff-cached-locally = Helyileg gyorsítótárazva
diff-download-required = Letöltés szükséges
diff-git-lfs-status-unavailable = Git LFS állapot nem elérhető
diff-git-lfs-object = Git LFS objektum
diff-object = Objektum { $oid }
diff-object-2 = { $old }-es tárgy → { $oid }-es tágy
diff-install-or-enable-git-lfs-to = Telepítse vagy engedélyezze a Git LFS-t a tárolt objektum helyreállításához.
diff-the-working-file-contains-a-pointer = A munkafájl tartalmaz egy mutatót. Töltse le az objektumot, mielőtt visszaállítja.
diff-gitcraft-could-not-verify-this-pointer = A GitCraft nem tudta ezt a mutatót ellenőrizni a előkészített és commitelt fájl ellen. Ellenőrizd ezeket a verziókat és bármilyen Git LFS bővítést.
diff-restore-the-working-file-to-replace = Állítsa vissza a munkalapot, hogy cserélje ki a mutatót a cachelt tartalommal.
diff-download-this-revisions-object-to-the = A revízió objektumának letöltése a helyi gyorsítótárba.
diff-the-object-is-available-in-the = Az objektum elérhető a gyorsítótárban ehhez a revízióhoz.
diff-download-object = Objektum letöltése
diff-restore-working-file = Munkafájl visszaállítása
diff-reveal-working-file = Munkafájl felfedése
diff-file-exceeds-the-preview-limit = A fájl meghaladja a { $limit } előnézeti korlátot
diff-binary-file = Bináris fájl
diff-after = Miután
diff-before = Mielőtt
diff-load-preview-up-to-20-mib = Előnézet betöltése (maximum 20 MiB)
diff-the-file-no-longer-matches-the = A fájl már nem egyezik a kódolási előnézettel. Mentés előtt ellenőrizze újra a formátumot.
diff-encoding = Kódolás
diff-keep-current-encoding = Jelenlegi kódolás megtartása
diff-utf-8-with-bom = UTF-8 BOM-mal
diff-line-endings = Sorozási végpontok
diff-keep-normal-save-behavior = Általános mentési viselkedés megőrzése
diff-convert-all-to-lf = Összes konvertálása LF-re
diff-convert-all-to-crlf = Az összes konvertálása CRLF-be

diff-only-the-line-endings-changed =
    Csak a sorvezérlő változott. Minden sor változatlanul látható.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] keverten CRLF és LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] keverten CRLF és LF
    }

diff-preview = Előnézet
diff-review-file-format = Fájlformátum áttekintése
diff-file-format-preview-unavailable = Fájlformát előnézet nem elérhető

diff-file-format-summary =
    { $file }

    Tároló dekóder · { $decoder }
    Új szerkesztősorok · { $editor_endings }

    Fájlkon
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } bajt
       *[other] { $original_bytes } bajt
    }

    Mentés után
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } bajt
       *[other] { $output_bytes } bajt
    }

diff-preview-file-format = Előnézeti fájlformátum
diff-save-reviewed-format = Mentés áttekintett formátumban
diff-the-editor-changed-review-the-file = A szerkesztő módosult. Ellenőrizze újra a fájlformátumot.
diff-saved = Mentett { $name } alkalommal
diff-save-this-file-as-utf-8 = Mentse ezt a fájlt UTF-8-ként?
diff-the-current-encoding-cannot-represent-every = A jelenlegi kódolás nem képes minden karaktert megjeleníteni. Az eredeti fájl változatlan marad. Ezt a fájlt UTF-8-ra, byte-rendszerjel hozzáadásával alakítod át a szöveg megőrzéséhez?
diff-save-as-utf-8 = Mentés UTF-8 formátumban
diff-some-bytes-could-not-be-decoded = Néhány bajt nem sikerült dekódolni. Szerkesztés előtt válassz a megfelelő tárolókódolást.
diff-back-to-commit-details-esc = Vissza a Commit részleteire (Esc)
diff-back-to-comparison-esc = Vissza az összehasonlításhoz (Esc)
diff-back-to-working-changes-esc = Vissza a szerkesztési változásokhoz (Esc)
diff-unstage-file = Fájl előkészítésének visszavonása
diff-stage-file = Fájl előkészítése
diff-binary = Bináris
diff-previous-change = Előző változás
diff-next-change = Következő változás
diff-previous-change-shortcut = Előző változás ({ $shortcut })
diff-next-change-shortcut = Következő változás ({ $shortcut })
diff-diff-view = Diff nézet
diff-file-view = Fájl nézet
diff-hunk-view = Hunk nézet
diff-inline-view = Inline nézet
diff-split-view = Split View nézet
diff-diff-display-settings = Diff megjelenítési beállítások
diff-display = Kijelző
diff-word-wrap = Szótördelés
diff-moved-to-line = { $line }. sorban található.
diff-moved-from-line = { $line }. sorból áthelyezve
diff-collapse-unchanged-lines = Változatlan sorok összecsukása

diff-show-hidden-unchanged-lines =
    { $count ->
        [one] 1 változatlan sor megjelenítése
       *[other] { $count } változatlan sor megjelenítése
    }

diff-diff-options = Diff opciók
diff-whitespace = Térköz
diff-show-all-whitespace-changes = Az összes fehértér-módosítás megjelenítése
diff-ignore-whitespace-at-line-ends = Fehér szóközök figyelmen kívül hagyása a sor végén
diff-ignore-changes-in-indentation-and-spacing = A behúzások és térközök módosításának figyelmen kívül hagyása
diff-ignore-all-whitespace = Minden szóköz figyelmen kívül hagyása
diff-line-matching = Line Matching játék
diff-algorithm-git-default = A Git alapértelmezett értéke
diff-algorithm-myers = Myers.
diff-algorithm-minimal = Minimal
diff-algorithm-patience = Türelem!
diff-algorithm-histogram = Hisztogram
diff-context-lines = A kontextus vonalak
diff-reset-diff-options = A Diff opciók visszaállítása
diff-preview-the-markdown = A Markdown előnézete
diff-show-the-markdown-code = A Markdown kód megjelenítése
diff-find-in-file = Keresés a fájlban
diff-lfs-locked-by-you = Ön zárolta az LFS-ben
diff-another-user = Egy másik felhasználó
diff-lfs-locked-by = LFS által lezárt { $owner }
diff-could-not-verify-lfs-lock = Nem sikerült ellenőrizni az LFS zárolását
diff-checking-lfs-lock = LFS-zár ellenőrzése…
diff-lfs-read-only = Csak olvasható LFS
diff-lock-file = Zárolja a fájlt
diff-edit-in-working-directory = Szerkesztés a Munkahelyi Műhelyben
diff-edit-this-file = A fájl szerkesztése
diff-edit-the-working-folder-copy-of = A fájl munkamappába mentett másolatának szerkesztése
diff-save-changes = A változtatások mentése
diff-save-ctrl-s = Mentés (Ctrl+S)
diff-cancel = Mégse
diff-review-format = A felülvizsgálat formátuma…
diff-blame = Blame
diff-history = Előzmények
diff-open-the-current-file-in-your = Az aktuális fájl megnyitása a konfigurált szerkesztőben
diff-open-working-copy = Munkamásolat megnyitása
diff-this-file-does-not-exist-in = Ez a fájl nem létezik a munkakönyvtárban.
diff-loading = Betöltés…
diff-this-diff-exceeded-the-hunk-limit = Ez a diff meghaladta a hunk limit-et. A teljes összehasonlítást mutatja fájlszintű műveletekkel.
diff-find-in-modified = Keresés a következőben: Módosítva
diff-find-in-original = Keresés az Originálisban
diff-comparing = Hasonlítás…
diff-loading-diff = A diff betöltése…
diff-no-text-changes-to-show = Nincsenek megjelenítendő szövegváltozások.

diff-show-unchanged-lines-above =
    { $count ->
        [one] 1 további változatlan sor megjelenítése fent
       *[other] Mutasson további { $count } változatlan sort fent
    }

diff-show-unchanged-lines-below =
    { $count ->
        [one] 1 további változatlan sor megjelenítése
       *[other] Mutasson még { $count } változatlan sort
    }

diff-stage-hunk = Előkészítés Hunk

diff-stage-lines =
    { $count ->
        [one] Előkészítés { $count } Sor
       *[other] Előkészítés { $count } Sor
    }

diff-discard-hunk = Hunk elhordása

diff-discard-lines =
    { $count ->
        [one] { $count } sor elvetése
       *[other] { $count } sor eldobása
    }

diff-stash-hunk = A Stash Hunk-ról
diff-stash-selected-lines = Stash kiválasztott sorok
diff-unstage-hunk = Unstage Hunk dalszöveg

diff-unstage-lines =
    { $count ->
        [one] Unstage { $count } vonal
       *[other] Unstage { $count } vonalak
    }

diff-stash-lines =
    { $count ->
        [one] Stash { $count } sor
       *[other] Stash { $count } vonalak
    }

diff-select-all-changes-in-hunk = Kijelölés Minden változás a Hunk-ban
diff-clear-line-selection = Vonalkijelölés törlése

diff-copy-lines =
    { $count ->
        [one] Másolás { $count } sor
       *[other] Másolás { $count } sor
    }

diff-copy-hunk = Másolja a Hunk
diff-revert-hunk-in-working-tree = Visszaforgatás Hunk Munkafaban

diff-revert-lines-in-working-tree =
    { $count ->
        [one] Visszaforgatás { $count } Sor Munkafaban
       *[other] Visszaforgatás { $count } Sor Munkafaban
    }

diff-apply-the-inverse-of-this-hunk = Alkalmazza ennek a darabnak az inverzét a munkakönyvtárra

diff-discard-lines-confirm =
    { $count ->
        [one] { $count } sor elhordása?
       *[other] { $count } sor elhordása?
    }

diff-discard-this-hunk = Ezt a hunkot elhordása?
diff-discard = Elvetés
diff-these-changes-are-removed-from-the = A módosítások törlődnek a munkamappából. A „{ app-undo }” paranccsal visszaállíthatja őket.

diff-fold-line =
    { $action ->
        [unfold] { $line }-es sor kibontása
       *[fold] Fold vonal { $line }
    }

diff-go-to-sticky-line = Tovább a { $line }-es vonalra
diff-fold-all = Minden összezárása
diff-unfold-all = Minden feloldása
diff-side-by-side = Oldaljal
diff-swipe = Csúsztatás
diff-onion-skin = Hagymahéj
diff-difference = Különbség
diff-image-view = Kép
diff-swipe-position = Csúsztatás pozíciója
diff-swipe-how-to = Az elválasztó mozgatásához húzza, az eltoláshoz tartsa lenyomva a Shiftet, és húzza, vagy fókuszálja be, és használja a nyílbillentyűket.
diff-needs-both-versions = Mindkét verzió szükséges
diff-fit = Illesztés
diff-actual-size = A tényleges méret
diff-show-one-image-pixel-per-screen = Képernyőpixelenként egy képpont megjelenítése
diff-linked-zoom = Kapcsolt nagyítás
diff-after-opacity = Az opacitás után
diff-drag-to-pan-both-images = Keresztül húzás az képek átnézetéhez
diff-drag-to-pan = Húzza az eltoláshoz
diff-image-sensitivity = Érzékenység
diff-image-sensitivity-tip = Mennyire kell eltérnie egy pixelnek, hogy módosultnak számítson. Minél alacsonyabb, annál szigorúbb.
diff-comparing-images = Képek összehasonlítása…
diff-image-pixels-changed =
    { $count ->
        [one] { $count } pixel megváltozott ({ $percent }%)
       *[other] { $count } pixel megváltozott ({ $percent }%)
    }
diff-images-identical = A képek azonosak.
diff-image-different-sizes = A képek mérete eltér; az átfedésen kívüli területek módosultnak számítanak.
diff-image-compared-reduced = Csökkentett méretben hasonlítva össze.
diff-could-not-compare-images = Nem sikerült összehasonlítani ezeket a képeket: { $error }
diff-image-too-large = { $width } × { $height } pixel túl sok a megjelenítéshez
diff-no-image = Nincs kép
diff-loading-image = Kép betöltése folyamatban…
diff-could-not-preview-this-image = Nem sikerült megtekinteni ezt a képet
diff-json-syntax-error = JSON szintaxis hiba. { $error }
diff-synchronize-scrolling = Görgetés szinkronizálása
diff-resize-comparison-panes = Összehasonlító panelek átméretezése
diff-original = Eredeti
diff-modified = Módosítva
diff-cursor-undo = A mutató visszavágása
diff-cursor-redo = A mutató előrehaladása
diff-copy-with-syntax-highlighting = Másolás szintaxis kiemeléssel
diff-previous = Előző
diff-previous-match-shift-enter = Előző megezelés (Shift+Enter)
diff-next = Következő
diff-next-match-enter = Következő mérkőzés (Enter)
diff-match-case = Megezelési eset
diff-word = Szó
diff-match-whole-word = Teljes szó egyezése
diff-use-regular-expression = Reguláris kifejezés használata
diff-invalid-regular-expression = Érvénytelen reguláris kifejezés
diff-no-matches = Nincs megezelés
diff-close-find = Keresés bezárása
diff-go-to-line-hint = Sor (1–{ $lines }) vagy sor:oszlop
diff-enter-a-line-from-1-to = Adj egy sor 1-től { $lines }-ig
diff-close-go-to-line = Bezárás Ugrás a termékcsaládhoz
diff-open-a-text-file-to-go-to = Szövegfájl megnyitása egy sorra ugráshoz
diff-replace = Cserélés
diff-show-replacement-controls = Cserevezérlők megjelenítése
diff-replace-with = Csere erre:
diff-replace-match = Cserélés megezelés
diff-replace-all = Az összes cseréje
diff-the-result-would-be-larger-than = Az eredmény nagyobb lett volna, mint 8 MiB, így semmit sem cseréltek.
diff-copy = Másolás
diff-select-all = Az összes kijelölése
diff-diff-overview = A Diff áttekintése
diff-minimap = Minimap
diff-minimap-status = A bal oldalon zöld jelölések a hozzáadásokra, kék jelölések a módosításokra és piros jelölések a törlésekre. A jobb oldali két sor a staged változásokat először, és az előkészítetlen változásokat másodszor mutatja.
diff-gutter-staged = Előkészített változás. Kattints jobb bolttal, hogy előkészítetlen tedd.
diff-gutter-unstaged = Előkészítetlen változás. Keresd meg a hunk műveleteket a jobb gombbal.
diff-gutter-hunk = Blokk { $number }
diff-more-unicode-characters-in-this-file = Több Unicode karakter ebben a fájlban. Mutat be a kezdeti 1000 illesztést.
diff-invisible-unicode-character-u = Láthatatlan Unicode karakter U+{ $code }
diff-unicode-character-u-resembles = Unicode karakter U+{ $code } hasonlít { $other }
diff-unicode-character-u-resembles-u = A Unicode karakter U+{ $code } hasonlít a U+{ $other }-hez
diff-outline = Vázlat
diff-filter-symbols = Szűrődeklaraciók és címsorok
diff-outline-empty = Nincsenek egyező nyilatkozatok vagy címsorok.
diff-outline-limit = Az első { $count } találat megjelenítése.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = Minden vonal
diff-search-deletions = Eltávolított vonalak
diff-search-additions = Hozzáadott sorok
diff-search-context = Változatlan vonalak
diff-inline-blame = Inline Blame - videó
diff-inline-blame-paused = A soros blame leáll, ha ez a fájl mentetlen módosításokkal rendelkezik.
diff-inline-blame-stale = A Blame már nem egyezik a fájllal. Frissítsd a diff-et, hogy újra próbálkozhass.
diff-json-compare = JSON értékek összehasonlítása
diff-json-invalid = Mindkét verziónak tartalmaznia kell érvényes JSON-t. Használja a szöveg diff-et a változások áttekintéséhez.
diff-json-same = A feldolgozott JSON értékek megegyeznek. Ellenőrizd a szövegszín differenciát a duplikat kulcsok és a számpontosság eltérései miatt.
diff-json-shortened = ... Nyisd meg a szövegszín differenciát a maradék változások áttekintéséhez.

diff-json-result =
    Minden elérési út az előző értéket (-) és az új értéket (+) mutatja.A tömbök a pozíciót használják, a duplikált kulcsok az utolsó értéket.

    { $changes }

diff-external-update = A fájl a GitCrafton kívül változott meg, vagy nem lehetett ellenőrizni. Ellenőrizze a lemezverziót mentés előtt.
diff-copy-unsaved = Mentetlen szöveg másolása
diff-reload-working = Újratöltés lemezről
diff-format-buffer = Formázás külső eszközzel
diff-formatter-error = A formázás sikertelen
diff-formatter-unchanged = A formázó ugyanazt a szöveget adta vissza.
diff-formatter-title = Formázott szöveg előnézete
diff-formatter-review = A formázott szöveg áttekintése. A formázás alkalmazása módosítja a vázlatot. Külön mentés a fájl írásához.
diff-formatter-apply = Jelentkezés a vázlathoz
diff-formatter-final-newline = Végső újsor jelen
diff-formatter-no-final-newline = Nincs végső újsor
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = Aktuális sorvégek: { $details }
diff-formatter-endings-after = Formázott sorujamendő: { $details }
diff-ignore-blank-lines = Üres sorok módosításának figyelmen kívül hagyása
diff-character-marks = Megváltozott karakterek kiemelése a szavakon belül
diff-recovery-found = A GitCraft egy nem mentett vázlatot talált ehhez a fájlhoz. Visszaállítása a fájlt változatlanul hagyja a lemezen.
diff-recovery-restore = Draft visszaállítása
diff-recovery-remove = Mentett vázlat törlése
diff-recovery-unavailable = A projektkészlet biztonsági mentése nem elérhető. Egy másik ablak lehet szerkeszti ezt a fájlt, vagy a biztonsági mentést nem sikerült írni.
diff-recovery-conflict = A lemezre mentett fájl megváltozott. Másold ki az alábbi szöveget, mielőtt bezárnád a vázlatot, a GitCraft megtartja a lemez verzióját.
diff-recovery-loading = Nem mentett vázlat ellenőrzése…
diff-recovery-cleanup = A GitCraft nem tudta eltávolítani a biztonsági másolatot. Nyissa meg újra a fájlt a mentett vázlat áttekintéséhez, vagy próbálja meg újra törölni.
diff-recovery-retry = Draft biztonsági mentés megpróbálása
diff-structure-title = Szerkezeti változások { $file }-ben
diff-structure-limit = Fájlok összehasonlítása verziónként legfeljebb 1 MiB-ig.
diff-compare-toml = TOML értékek összehasonlítása
diff-compare-json-lines = JSON vonalak összehasonlítása
diff-compare-blocks = Deklarációk összehasonlítása
diff-json-lines-invalid = Mindkét fájl minden sorában egy JSON értéknek kell lennie.

diff-json-lines-result =
    Az első elérési útszám a rekord indexe, nullától kezdve. Az előző értékek -, az új értékek pedig + értéket használnak, a duplikált kulcsok pedig az utolsó értéket.

    { $changes }

diff-toml-limit = Túl sok TOML bejegyzés van, vagy az elérési útjuk túl hosszú, használd a text diff-et.
diff-toml-invalid = Mindkét verziónak tartalmaznia kell érvényes TOML-t.
diff-toml-same = A feldolgozott TOML értékek megegyeznek. A kommentek és a kulcsrend figyelmen kívül hagyott.

diff-toml-result =
    Minden elérési út az előző érték (-) és az új érték (+) megjelenítésére szolgál.

    { $changes }

diff-structure-source-limit = Verziónként legfeljebb 20 000 sor hasonlítható össze, soronként legfeljebb 2 000 bájttal.
diff-structure-no-blocks = Nem találhatók elnevezett blokkok. Ellenőrizze a szövegkülönbséget.
diff-structure-order = A nyilatkozatok sorrendje megváltozott.
diff-structure-other = A felismert blokkokon kívüli szöveg vagy elrendezés megváltozott.
diff-structure-same-blocks = A felismert deklarációk egyeznek. Nézd meg a szöveg diff részleteket.

diff-structure-blocks =
    Előző (-) és új (+) sortartományok a megváltozott deklarációkhoz. Ez az összefoglaló felismeri a deklarációs sorban nyitó zárójelet tartalmazó blokkokat, és összehasonlítja a szövegüket, beleértve a formázást is.

    { $changes }

diff-hunk-only-line-endings =
    Csak a sorvégek változtak.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] keverten CRLF és LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] keverten CRLF és LF
    }
