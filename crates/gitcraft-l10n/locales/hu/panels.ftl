panels-ai-notes = AI jegyzetek ({ $count })
panels-local-branches = Helyi ágak
panels-remotes = Távoli tárolók
panels-worktrees = Munkafák
panels-stashes = Félretett módosítások
panels-patches = Javítófoltok
panels-pull-requests = Beolvasztási kérelmek
panels-issues = Hibajegyek
panels-teams-and-conflict-prevention = Csapatok és konfliktusmegelőzés
panels-tags = Címkék
panels-submodules = Almodulok
panels-sidebar-sections = Az oldalsáv szakaszai
panels-choose-which-sections-appear-and-set = Válassza ki, hogy melyik szakaszok jelenjenek meg, és állítsa be a sorrendet.

panels-move-section =
    { $direction ->
        [up] Mozgassa a { $section }-et felfelé
       *[down] Mozgassa a { $section }-et lefelé
    }

panels-reset-to-default = Visszaállítás az alapértelmezettre
panels-done = Kész
panels-collapse-panel-ctrl-j = Panel összecsukása (Ctrl+J)
panels-agents = Ügynökök
panels-list = Lista
panels-loading = Betöltés…
panels-viewing = Megnézés
panels-customize-sidebar-sections = Az oldalsáv szakaszainak testreszabása
panels-filter-ctrl-alt-f = Szűrő (Ctrl + Alt + f)
panels-clean-up-local-branches = Lokális ágak tisztítása
panels-local-heading = Helyi
panels-add-a-remote = Távvezérlő hozzáadása
panels-remote-heading = Távoli
panels-fetch = Fetch { $remote }
panels-remote-details-for = Távvezérlő részletek a { $remote }-hez
panels-open-remote = Távvezérlő megnyitása: { $remote }
panels-hide-all-remote-branches = Minden { $remote } ág elrejtése
panels-show-all-remote-branches = Minden { $remote } ág megjelenítése
panels-remove = Távolítsa el a { $remote }
panels-add-a-new-worktree = Új munkafájl hozzáadása
panels-worktrees-heading = Munkafák
panels-main-worktree = main munkafaj
panels-open-worktree = Munkafájl megnyitása
panels-lock-worktree = Munkafájl lezárása
panels-unlock-worktree = Munkafájl feloldása
panels-remove-worktree = Munkafájl törlése
panels-remove-worktree-and-delete-branch = Munkafájl törlése és ág törlése…
panels-gitflow-settings = A Gitflow beállításai
panels-start-feature = Start Feature (Start funkció)
panels-start-hotfix = Hotfix indítása
panels-start-release = Kiindulás kiadás

panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] Kattintson a jobb gombbal a funkció befejezéséhez
        [release] Kattintson a jobb gombbal a kiadás befejezéséhez
       *[hotfix] Kattintson a jobb gombbal a gyorsjavítás befejezéséhez
    }

panels-finish = { $branch } befejezése
panels-stop-tracking = Követés leállítása { $pattern }
panels-another-user = Egy másik felhasználó
panels-you = Te...
panels-locked-by = { $owner } által lezárt
panels-unlock = Oldja fel a { $file }-et
panels-force-unlock = Kerasz feloldást
panels-force-unlock-2 = Kerasz feloldást
panels-force-unlock-this-file = Kényszeríteni a fájl feloldását?
panels-remove-the-git-lfs-lock-on = Távolítsa el a Git LFS zárat a { $file }-en?
panels-could-not-verify-git-lfs-locks = Nem sikerült ellenőrizni a Git LFS zárakat.
panels-no-patterns-tracked-yet-right-click = Még nincs követett minták. Kattints jobb bolttal egy fájlra, hogy követett típusát LFS-vel ellenőrizd.
panels-stashes-heading = Félretett módosítások
panels-patches-heading = JAVÍTÓFOLTOK
panels-save-uncommitted-changes-as-a-patch = A nem véglegesített változtatások mentése javításként…
panels-apply-a-patch-file = Patch fájl alkalmazása…
panels-share-a-private-patch = Privát összeállítás megosztása…
panels-teams-heading = Csapatok
panels-checking-for-conflicts = Konfliktusok ellenőrzése…
panels-conflict-prevention-is-off-for-this = A konfliktusmelegítés kikapcsolva van ebben a tárolóban.
panels-merge-target = { $target } Összevonás célja
panels-last-checked = Utoljára ellenőrizve  { $time }
panels-no-conflicts-in-the-committed-changes = Nincs konfliktus a commitált változtatásokban.
panels-potential-conflicts-in-committed-changes-pick = Lehetséges ütközések a véglegesített változtatásokban. Válassz egy fájlt a két tipp összehasonlításához.
panels-compare = Vennőlegesítés
panels-compare-with = { $file } összehasonlítása { $target }-vel
panels-compare-2 = Összehasonlítás { $file }
panels-tags-heading = Címkék
panels-add-submodule = Almodul hozzáadása
panels-submodules-heading = Almodulok
panels-this-submodule-is-in-sync-with = Ez az almodul szinkronban van a tárolóddal.
panels-this-submodule-is-out-of-sync = Ez a submodule nem áll össze a tárolóddal.
panels-your-submodule-directory-has-not-been = Az almodul könyvtárát nem inicializálták.
panels-this-submodule-has-a-conflict = Ez az almodul ütközik.
panels-inspect-submodule = Submodul vizsgálása
panels-open-submodule = Almodul megnyitása: { $path }
panels-initialize = Inicializálás { $path }
panels-update = { $path }-es frissítés
panels-delete-this-submodule = Törlése ennek az almodulnak
panels-remove-2 = Eltávolítás
panels-remove-local-changes-must-be-committed = Törölje { $path }? A helyi változtatások először kell commitelni, stashelni vagy biztonsági mentésre kell készíteni.
panels-remove-this-submodule = Töröljük ezt a submodulot?
panels-upstream-gone = A forrás elillant
panels-hide-in-the-graph = Rejtvezt a grafikonban
panels-show-in-the-graph = Mutasd a grafikonban
panels-the-upstream-branch-no-longer-exists = Az upstream ág { $upstream } nem létezik helyi módon. Fetch-el a szűrésvel vagy állítsd be új upstream-ot.
panels-checked-out = Kiolvasva van
panels-double-click-to-open-its-worktree = Kettős kattintás a munkafájl megnyitásához
panels-double-click-to-check-out-and = Kettővel kattints, hogy ellenőrizd és fast-forward-olj a helyi ágat, ha elmaradt.
panels-double-click-to-checkout = Kettős kattintás a checkout-hoz

panels-hide-all =
    { $what ->
        [local] Az összes helyi ág elrejtése
        [remote] Összes távvezérlő elrejtése
       *[tag] Összes címke elrejtése
    }

panels-show-all =
    { $what ->
        [local] Minden lokális ág megjelenítése
        [remote] Minden távoli ág megjelenítése
       *[tag] Mutasd az összes címkát
    }

panels-local = Helyi
panels-remote = Távoli
panels-pull-requests-2 = Beolvasztási kérelmek
panels-teams = Csapatok
panels-expand-panel-ctrl-j = Panel kibontása (Ctrl+J)
panels-focus-section = Focus { $section } szekció
panels-restore-sidebar-sections = Oldalsáv-szakaszok visszaállítása
panels-no-matching-files = Nincsenek egyező fájlok.
panels-this-folder-is-empty = Ez a mappa üres.
panels-loading-files = Fájlok betöltése…
panels-all-changes = Az összes változás
panels-tracked-changes-only = Csak a követett változások
panels-keep-staged-changes = Előkészített módosítások megtartása
panels-untracked-files-only = Csak nem követett fájlok
panels-include-staged-unstaged-and-untracked-files = Incluse a staged, unstaged és nem követett fájlok.
panels-new-untracked-files-stay-in-the = Az új, nem követett fájlok a munkamappában maradnak.
panels-stash-changes-and-new-files-while = Stasholja a változtatásokat és az új fájlokat, miközben a staged változtatásokat megmaradva hagyja.
panels-leave-tracked-edits-and-the-index = Hagyja a helyén a nyomon követett változtatásokat és az indexet.

panels-a-file-with-staged-and-unstaged =
    { "" }
    Egy fájl, amelyen staged és unstaged változtatások vannak, megjelenik mindkettő számban.

panels-discard-summary =
    { $count ->
        [one] { $count } fájl érintett
       *[other] { $count } fájl érintett
    }

    Előkészítve  { $staged }
    Nincs előkészítve  { $unstaged }
    Nem követett  { $untracked }{ $overlap }

    Használja a visszavételt vagy a biztonsági mentéset az Akciókban a fájlok visszaszereléséhez.

panels-resolve-the-files-to-keep-the = Oldja fel a fájlokat az újra alkalmazott módosítások megtartásához.
panels-stash-pop-stopped-on-conflicts = A Stash pop megállt a konfliktusoknál
panels-stash-apply-stopped-on-conflicts = A Stash alkalmazása konfliktusok esetén leállt
panels-resolve-the-files-on-the-new = Oldd fel az új ágon lévő fájlokat.
panels-stash-branch-stopped-on-conflicts = A Stash ág leállt a konfliktusok miatt
panels-pull-completed-with-autostash-conflicts = A Pull befejezve autostash konfliktusokkal
panels-the-upstream-changes-are-on-the = A feltöltő változtatásai az ágon vannak. Oldd fel a helyi változtatásokat, amelyeket a Git újra alkalmazott.
panels-other-conflicts-remain = Más konfliktusok maradnak
panels-stash-conflicts-resolved = Stash konfliktus megoldva

panels-recovery-summary =
    { $scope ->
        [stash] Stash útvonalak · { $unresolved } nem megoldott · { $staged } előkészített · { $unstaged } előkészítetlen
       *[conflict] Konfliktus útvonalak · { $unresolved } nem megoldott · { $staged } előkészített · { $unstaged } előkészítetlen
    }

panels-retained-stash = Megtartott stash · { $sha }· { $message }
panels-check-stashes-for-the-copy-git = Ellenőrizd a Stashes-t a konfliktus után mentett Git másolatért.
panels-the-original-stash-is-absent-from = Az eredeti stash hiányzik a jelenlegi stash listáról.

panels-review-resolved-stash-paths =
    { $count ->
        [one] Ellenőrizze { $count } megoldott útvonalat és bármely más újra alkalmazott változást a stash commit vagy törlés előtt.
       *[other] Ellenőrizze { $count } megoldott útvonalat és bármely más újra alkalmazott változást a stash commit vagy törlés előtt.
    }

panels-review-stash = Stash áttekintése
panels-dismiss = Elfelejthetet
panels-partially-staged = Részben előkészítve
panels-partially-staged-2 = { $path } (Részben előkészítve)

panels-partially-staged-this-file-has-staged =
    { "" }
    Személyesen előkészített · Ez a fájl tartalmaz előkészített és előkészítetlen változásokat.

panels-collapse-all = Összes összecsukása
panels-expand-all = Az összes kibontása

panels-file-changes-in-working-directory =
    { $count ->
        [one] { $count } fájlváltás a munkakönyvtárban
       *[other] { $count } fájlváltozás a munkakönyvtárban
    }

panels-view-changes = Változások megtekintése
panels-back-to-history = Vissza a történelemhez
panels-move-to-bottom = Hozzá a leghozzámosra
panels-move-to-right = Mozgás jobbra
panels-recompose-with-ai = AI-val újraépítés
panels-sorted-by-path-click-to-sort = Rendezés útvonal szerint (kattintson az állapot szerinti rendezéshez)
panels-sorted-by-status-click-to-sort = Állapot szerint rendezve (kattintson az elérési út szerinti rendezéshez)
panels-path = Út
panels-tree = Árnyék
panels-resolve-the-conflicts-or-abort-the = Oldja fel az ütközéseket, vagy szakítsa meg a műveletet a módosítások elvetése előtt.
panels-checking-discard = Az elvetendő változtatások ellenőrzése…
panels-review-discard = Vizsgálat elutasítása
panels-discard-all = Minden elutasítása
panels-discard-all-changes = Minden módosítás elvetése?
panels-cannot-preview-discard = Nem lehet előnézetet adni az elutasításnak
panels-check-again = Ellenőrizze újra
panels-close = Bezárás
panels-pulled-branch = Beolvasott ág
panels-stashed-local-changes = Lokális változtatások stash-olva
panels-current-changes = Aktuális változások
panels-stashed-changes = Félretett módosítások
panels-discard-all-changes-2 = Minden módosítás elvetése

panels-file-changes-on-branch =
    { $count ->
        [one] { $count } fájlváltás bekapcsolva
       *[other] { $count } fájlváltozás a
    }

panels-compose-commits-with-ai = Compose commits AI-val
panels-conflicts-in-progress = Konfliktusok folyamatban

panels-file-conflicts-were-found =
    { $count ->
        [one] Fájlütközés észlelve
       *[other] { $count } fájlütközés található
    }

panels-conflicted-files = Ütköző fájlok ({ $count })
panels-mark-all-resolved = Az összes megoldottnak jelölése
panels-current = Jelenlegi
panels-incoming = Bejövő
panels-take-current = Jelenlegi verzió használata ({ $branch })
panels-take-incoming = Beérkező verzió használata ({ $branch })
panels-open-in-the-merge-tool = Megnyitás az egyesítési eszközben
panels-mark-resolved = Megoldást jelöl
panels-filter-changed-files = Megváltozott fájlok szűrése
panels-clear = Tiszta.
panels-files-shown-of-total = { $label } (összesen { $total }, megjelenítve { $shown })
panels-unstaged-files = Előkészítetlen fájlok
panels-stage-all-including-hidden = Előkészítse az összes változást, beleértve a szűrővel rejtett fájlokat
panels-stage-all = Összes előkészítése
panels-stage-all-changes = Összes előkészítése
panels-no-unstaged-changes = Nincs előkészítetlen változás
panels-no-unstaged-files-match-the-filter = Nincs előkészítetlen fájl, amely illeszkedik a szűrőhöz
panels-working-directory-clean = Munkakönyvtár tiszta
panels-stage-file = Fájl előkészítése
panels-staged-files = Előkészített fájlok
panels-unstage-all-including-hidden = Az összes módosítás kivétele az előkészítésből, a szűrő által elrejtett fájlokat is beleértve
panels-unstage-all = Összes előkészítés visszavonása
panels-unstage-all-changes = Összes előkészítés visszavonása
panels-unstage-file = Fájl előkészítésének visszavonása
panels-no-staged-files-match-the-filter = Nincs előkészített fájl, amely illeszkedik a szűrőhöz
panels-commit = Commit
panels-patch = Patch
panels-stash = Stash
panels-amend-previous-commit-option = Előző commit módosítása
panels-generate-a-commit-message-with-ai = Generáljon egy commit üzenetet AI-val
panels-review-ai-context = Vizsgálat az AI kontextusáról…
panels-could-not-generate-a-commit-message = Nem sikerült generálni a commit üzenetet. { $error }
panels-copy-error = Másolási hiba
panels-ai-settings = AI beállítások
panels-share-your-uncommitted-changes-as-a = Adja meg az elkészítetlen változásait .patch fájlként, anélkül, hogy ágba nyomtatná. Az nem követett fájlok először kell előkészíteni. Bármelyik is alkalmazhat GitCraft vagy git apply segítségével.
panels-stash-title = Stash cím
panels-name-the-stash-with-ai = AI-val nevedje a stash-ot
panels-commit-options = Commit opciók
panels-compose-with-ai = AI-val újraépítés
panels-split-your-changes-into-focused-commits = Vágd le változtatásaidat fókuszált commit-ekbe az AI segítségével.
panels-explain-the-working-changes-with-ai = Magyarázza el a működési változásokat az AI-val
panels-unavailable = El nem elérhető
panels-git-default-key = Git alapértelmezett kulcs
panels-off = Ki
panels-author = Szerző · { $author } db
panels-this-amend-keeps-as-the-author = Ez az amend megőrzi { $author }-t a szerzőként.
panels-signing = Aláírás · { $signing }

panels-effective-git-signing-configuration-for-this =
    Hatékony Git aláíráskonfiguráció e munkafak számára
    { $signing }

panels-reading-git-identity = Git identitás olvasása…
panels-push-after-committing = Push commit után
panels-co-authors = A tanulmány társszerzői:
panels-adds-a-co-authored-by-line = Minden személyhez hozzáad egy Co-authored-by sort (több személy esetén vesszővel válassza el a neveket)
panels-name-email = Név <email>, …
panels-skip-git-hooks = Git horoggal való kihagyás
panels-add-a-signed-off-by-trailer = A Signed-off-by trailer hozzáadása a Git identitással
panels-sign-off-dco = Eredetigazolás hozzáadása (DCO, Signed-off-by)
panels-amend-message-only = Csak üzenet módosítása
panels-staged-unstaged-stay = { $staged } előkészített · { $unstaged } előkészítetlen maradjon
panels-commit-includes-the-staged-changes-unstaged = A Commit tartalmazza az előkészített változásokat. Az előkészítetlen módosítások és az nem követett fájlok maradnak a munkalapukban.
panels-scope = Hatály
panels-waiting-for-git = Várakozás a Git-re
panels-no-tracked-changes-for-a-patch = Nincsenek követett változások egy javításhoz
panels-save-patch = Patch mentése
panels-no-changes-in-this-scope = Nincsenek változások ebben a hatókörben

panels-stash-changes-to-files =
    { $count ->
        [one] Stash változtatások { $count } fájlra
       *[other] Stash változtatások { $count } fájlra
    }

panels-resolve-conflicts-to-commit =
    { $count ->
        [one] { $count } konfliktus megoldása a Commit-hez
       *[other] { $count } konfliktus megoldása a Commit-hez
    }

panels-commit-and-merge = Commit és Összevonás
panels-no-changes-to-commit = Nincsenek véglegesítendő változtatások
panels-stage-files-to-commit = Fájlok előkészítése a Commit-hez
panels-type-a-message-to-commit = Írjon üzenetet a Commit-hez
panels-amend-previous-commit = Korábbi Commit módosítása
panels-amend-previous-commit-and-push = Módosítsd a korábbi Commit-et és Push-old

panels-commit-changes-to-files =
    { $count ->
        [one] Commit-eld a { $count } fájlra
       *[other] Commit-eld a { $count } fájlra
    }

panels-commit-changes-to-files-and-push =
    { $count ->
        [one] Commit-eld a { $count } fájlra és Push-old
       *[other] Commit-eld a { $count } fájlra és Push-old
    }

panels-wait-for-the-running-commit-to = Várjuk meg, amíg a futó commit befejeződik, mielőtt újra véglegesítenénk.
panels-resolve-and-stage-every-conflicted-file = Oldalja és előkészítse minden konfliktusú fájlt a Commit előtt.
panels-amend-a-published-commit = Módosítani egy publikált commitet?
panels-this-commit-is-already-on-its = Ez a Commit már a felső ágán van. A módosítása változtatja az ID-jét, és kényszerű nyomtatást igényelhet.
panels-amend-commit = Commit módosítása
panels-filter-visible-files = Látható fájlok szűrése
panels-retry-folder-load = Fájlgyártó újra
panels-submodule-at = Almodul a { $commit }-es számnál
panels-this-path-contains-bytes-outside-utf = Ez az elérési út UTF-8-on kívüli bájtokat tartalmaz, és nem nyitható meg.
panels-loading-commit = Commit betöltése…
panels-commit-label = Commit:
panels-copy-commit-sha = Másolás commit sha
panels-close-esc = Bezárás (Esc)
panels-explain-this-commit-with-ai = Magyarázd el ezt a commit-ot AI-val
panels-verified-signature = Ellenőrzött aláírás
panels-bad-signature = Hibás aláírás
panels-valid-signature-unknown-trust = Érvényes aláírás, ismeretlen megbízhatóság
panels-expired-signature = Lejárt aláírás
panels-signature-key-expired = Az aláírási kulcs lejárt
panels-signature-key-revoked = Az aláírási kulcs visszavonva
panels-signature-could-not-be-checked = A aláírás ellenőrzése nem sikerült.
panels-authored-date = írta { $date }
panels-based-on = A következő alapján:
panels-parent = Szülő
panels-more-parents = +{ $count } további
panels-compare-with-2 = Összehasonlítás a következővel:
panels-parent-2 = Szülő { $number } · { $sha }
panels-delete-reviewed-stash = Értékelt Stash törlése
panels-delete-the-saved-copy-after-reviewing = A mentett másolat törlése a fájlok áttekintése után
panels-resolve-the-conflicts-first = Először oldja meg a konfliktusokat
panels-modified-count = { $count } módosítva
panels-added-count = + { $count } hozzáadott
panels-deleted-count = − { $count } törlése
panels-files = Fájlok
panels-include-unchanged-files = Változatlan fájlok belefoglalása
panels-browse-every-file-in-this-commit = Nézd át minden fájlt ebben a commitben, beleértve azt a fájlokat is, amelyeket nem változtatott.
panels-loading-files-2 = Fájlok betöltése…
panels-no-file-changes-to-show = Nincsenek fájlváltozások.
panels-the-stash-or-conflict-state-changed = A stash vagy konfliktusállapot változott. Törlés előtt ellenőrizze újra.
panels-delete-the-saved-stash-after-reviewing = Törölje a mentett stash { $sha } ({ $message }) az újra alkalmazott fájlok áttekintése után?
panels-delete-reviewed-stash-2 = Töröld a reviewed stash-t?
panels-delete-stash = A Stash törlése
panels-resolve-the-current-conflicts-before-deleting = Oldd meg a jelenlegi konfliktusokat, mielőtt törölnéd a mentett stash-ot.
panels-compare-with-upstream = Hasonlítással a felsőággal
panels-viewing-diff-between-a-commit-and = A commit és a WIP közötti különbség megtekintése
panels-combined-changes = Kombinált változások
panels-viewing-diff-between-2-commits = Megtekintés diff között 2 commit
panels-close-comparison-esc = Összehasonlítás bezárása (Esc)
panels-from = Rától
panels-to = Hozzá
panels-working-directory = Munkakönyvtár
panels-copy = Másol { $sha }
panels-the-upstream-is-a-local-branch = A felfelé haladó ág egy helyi ág.
panels-comparison-uses-a-snapshot-of-fetch = A összehasonlítás { $remote } snapshotját használja. A kért állapot: { $status }
panels-swap-endpoints = Következőket cserélje

panels-files-changed =
    { $count ->
        [one] { $count } fájl megváltozott
       *[other] { $count } fájl megváltozott
    }

panels-clear-selection-esc = Kijelölés törlése (Esc)
panels-selected-commit-actions = Kiválasztott Commit műveletek
panels-interactive-rebase = Interaktív Rebase

panels-drop-commits =
    { $count ->
        [one] Töröld { $count } Commit-et
       *[other] Töröld { $count } Commit-et
    }

panels-commits-selected =
    { $count ->
        [one] { $count } commit kiválasztva
       *[other] { $count } commit kiválasztva
    }

panels-select-consecutive-commits-to-see-their = Válasszon egymást követő véglegesítéseket, hogy megtekinthesse az egyesített változásokat.
panels-commit-summary = A commit összefoglalása
panels-description = Leírás
panels-no-spelling-suggestions = Nincsenek helyesírási javaslatok
