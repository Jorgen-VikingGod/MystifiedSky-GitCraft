commands-select-a-commit-before-creating-a = Válasszon ki egy commitet, mielőtt létrehozna egy címkét.
commands-git-signs-all-tags = Git aláírja az összes címkét
commands-git-signs-annotated-tags = Git aláírja a megjegyzett címkéket
commands-git-tag-signing-is-off = A Git tag aláírás ki van kapcsolva
commands-gits-default-key = A Git alapértelmezett kulcsa

commands-commit-signing-on-open =
    Commit { $sha }
    { $summary }

    Alakítás az nyitott · { $signing }

commands-the-local-branch-is-no-longer = A { $name }-es helyi ág már nem érhető el.
commands-has-no-upstream-branch-configured = A { $name }-esnek nincs konfigurálva felfelé irányuló ága.
commands-the-upstream-is-missing-locally-fetch = Az upstream { $upstream } hiányzik a helyi példányból. Fetch-el a távoli vagy frissítse a ág upstream-jét.
commands-unresolved-gitlink-conflict = Megoldatlan gitlink konfliktus
commands-no-checkout = Nem ellenőrizhető
commands-checkout-has-local-changes = Az ellenőrizésen lokális változtatások vannak
commands-checkout-is-clean = Az ellenőrizés tiszta
commands-checkout-status-unavailable = Az ellenőrizési állapot nem elérhető

commands-path-configured-url-recorded-in-parent =
    Út { $file }
    Beállított URL { $url }

    Rögzítve a parent HEAD-ben { $recorded }
    Előkészített a szülő indexben { $staged }
    Kivannak { $checked_out }
    { $status }

commands-submodule-details = Almodul részletei
commands-leave-empty-to-inspect-only = Hagyja üresen, csak ellenőrizni
commands-new-remote-url = Új távoli URL
commands-close = Bezárás
commands-review-url-change = URL-módosítás ellenőrzése
commands-git-will-also-synchronize-the-remote = A Git a regisztrált almodul távoli URL-jét is szinkronizálja.
commands-git-will-use-the-new-url = A Git az új URL-t fogja használni, amikor legközelebb inicializálod az almodult.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Aktuális
    { $url }

    Új
    { $new_url }

    { $sync }
    A rögzített revision és a munkalapok változatlan maradnak.

commands-review-submodule-url-change = Almodul URL-változásának áttekintése
commands-update-url = URL frissítése
commands-copied-to-clipboard = Másolt a szkriptbe

commands-name-already-exists =
    { $kind ->
        [branch] A { $name }-es ág már létezik.
       *[tag] A { $name } címke már létezik.
    }

commands-create-branch-2 = Ág létrehozása
commands-create-branch-here = Itt hozz egy ágat létre
commands-branch-name = Ág neve
commands-create-annotated-tag = Megjegyzéssel ellátott címke létrehozása
commands-create-tag-2 = Címke létrehozása
commands-reading-the-target-commit-and-tag = A cél commit és címke aláírási beállításainak olvasása…
commands-annotation-message = Megjegyzés üzenet
commands-annotation-message-optional = Megjegyzés üzenet (nem kötelező)
commands-tag-name = Tag neve
commands-enter-an-annotation-message = Adjon meg egy annotáció üzenetet.
commands-new-branch-name = Új fióktelep neve
commands-rename = Átnevezés { $name }
commands-rename-2 = Átnevezés
commands-create-branch-from-stash = Branch létrehozása a stash-ból
commands-stash-changes-and-keep-staged = Félretétel az előkészített módosítások megtartásával
commands-stash-untracked-files-only-2 = Csak a nem követett fájlok félretétele
commands-stash-changes = A Stash változásai
commands-stash-title-optional = Stash cím (opcionális)
commands-set-an-upstream-branch-before-pulling = Állítson be egy upstream ágat húzás előtt.
commands-choose-the-remote-branch-this-local = Válassza ki a távoli ágat, amelyről ez a helyi ág kell pull-olni.
commands-choose-upstream = Válassza ki a forrás
commands-set-an-upstream-branch = Beállít egy upstream ágat?
commands-compare-with-upstream = Hasonlítással a felsőággal
commands-reading-the-local-and-upstream-branch = A helyi és a felfelé irányuló ágtippek olvasása…
commands-fetch-a-remote-to-list-its = Fetch egy távoli forrást az ágak listázásához.
commands-stop-tracking = A nyomkövetés leállítása
commands-remote-branch-2 = Távoli fióktelep
commands-choose-an-upstream-for = Válassz egy upstream-et { $branch }-hez.
commands-authors = Szerzők
commands-name-or-email-one-per-line = Név vagy e-mail cím, soranként egy
commands-committer-date-from-utc = A véglegesítés kezdő dátuma (UTC)
commands-committer-date-through-utc = A véglegesítés záró dátuma (UTC)
commands-file-or-folder-path = Fájl vagy mappa elérési útja
commands-changes-containing = Megváltoztatások tartalmaznak
commands-added-or-removed-lines-matching-a = Hozzáadott vagy eltávolított sorok, amelyek megfelelnek egy reguláris kifejezésnek
commands-added-or-removed-text = Hozzáadott vagy eltávolított szöveg
commands-content-search = Tartalom keresése
commands-filter-commit-history = A commit történet szűrése
commands-search-the-selected-branches-across-their = Keresés a kiválasztott ágakon a teljes történetükben, soronként egy szerzővel, hogy bármelyikük megtalálható legyen.
commands-save-filter = Szűrő mentése…
commands-enter-at-least-one-history-filter = Mentés előtt adjon meg legalább egy előzményszűrőt.
commands-saved-filters = Mentett szűrők…
commands-apply-filters = Szűrők alkalmazása
commands-filter-name = Szűrő neve
commands-save-and-apply = Mentés és alkalmazás
commands-save-history-filter = Előzmények mentése szűrő
commands-enter-a-filter-name-of-1 = Adjon meg egy 1–80 karakterből álló szűrőnevet.
commands-that-name-already-exists-choose-another = Ez a név már létezik. Válasszon másik nevet, vagy távolítsa el a mentett szűrőt.
commands-saved-filter = Mentett szűrő
commands-filters-are-saved-for-this-repository = A szűrők mentveket ez a tárolóhoz.
commands-saved-history-filters = Mentett előzmények szűrői
commands-delete-saved-filter = Mentett szűrő törlése
commands-apply-filter = Szűrő alkalmazása
commands-remote-details = Távoli részletek · { $name }
commands-reading-remote-destinations = Reading távoli úti célok…
commands-fetch = Fetch
commands-tracking-branches = A fiókirodák nyomon követése
commands-no-local-branches-track-this-remote = Nincsenek helyi ágak, amelyek követik ezt a távoli szolgáltatást.
commands-current = Jelenlegi
commands-tracks = pályák
commands-missing-locally = Hiányzik helyi
commands-edit-remote = Remote szerkesztése
commands-fetch-url = Letöltési URL
commands-name = Név
commands-push-url = Feltöltési URL
commands-use-gits-configured-default = Használd a Git alapértelmezett beállításait
commands-save = Mentés
commands-enter-a-fetch-url = Adj egy fetch URL-t.
commands-remove = Töröljük { $name }?
commands-remove-2 = Eltávolítás
commands-the-remote-and-its-remote-tracking = A távoli és a távoli nyomkövető ágai eltávolításra kerülnek ebből a tárolóból, a szerveren semmi sem változik.
commands-create-a-new-branch-from = Új ág létrehozása { $start }-ből
commands-create-this-as-a-new-branch = Hozd létre új ágként a kivett commit-ból
commands-folder-for-the-worktree = Munkafájl a worktree-hez
commands-branch = Ág
commands-existing-branch-or-a-new-branch = Meglévő ág, vagy egy új ág neve
commands-a-worktree-is-a-second-working = Egy worktree egy második munkakönyv egy adott tárolóhoz, saját ágával, kiállítva.
commands-create-worktree = Munkafak létrehozása
commands-checking-the-folder-and-branch = A mappa és az ág ellenőrzése…
commands-worktree-already-exists = Munkafak már létezik
commands-edit-details = Részletek szerkesztése
commands-open-worktree = Munkafak megnyitása
commands-lock = Lökés
commands-lock-worktree = Munkafájl lezárása
commands-message-optional = Üzenet (nem kötelező):
commands-checking-the-folder-and-its-git = A mappa és annak Git állapotának ellenőrzése…
commands-review-worktree-removal = Munkafak eltávolításának áttekintése
commands-could-not-check-worktree = Nem sikerült ellenőrizni a munkafakt

commands-this-worktree-is-locked-unlock-it =
    Ez a worktree lezárt. A Worktrees menüből távolítsa el a lezárást, mielőtt törölné.

    { $path }

commands-worktree-is-locked = Munkafak lezárt

commands-the-worktree-folder-is-missing-only =
    Hiányzik a worktree könyvtára. Csak a régóta elavult regisztrációja kerül eltávolításra.

    { $path }

commands-the-git-link-is-missing-the =
    A Git link hiányzik. A mappa és a benne lévő fájlok megmaradnak.

    { $path }

commands-unresolved-conflicts = { " " }· Megoldatlan konfliktusok

commands-staged-unstaged-untracked-deleting-these-changes =
    Előkészítve { $staged } · Nincs előkészítve { $unstaged } · Nem követett { $untracked }{ $conflicts }

    Ezek a változtatások törléséhez külön Force Remove megerősítést kell adni.

commands-no-staged-unstaged-or-untracked-changes = Nincs előkészített, előkészítetlen vagy nem követett változás. A mappát és a fájlait, beleértve az figyelmen kívül hagyott fájlokat is, törlik.
commands-remove-registration = Regisztráció eltávolítása
commands-remove-worktree = Munkafak törlése
commands-remove-worktree-2 = Munkafak törlése?

commands-the-branch-will-be-kept =
    { $intro }

    Az ág megmarad.

commands-also-delete-the-branch = Töröld a { $branch }-es ágat is
commands-also-delete-from-the-remote = Törölje a { $upstream }-et a távvezérlőről is
commands-save-or-discard-open-editor-changes = Mentse el vagy engedje ki az nyitott szerédítsző változásokat a munkafából törlés előtt.

commands-local-branch-will-also-be-deleted =
    { "" }

    A { $branch }-es helyi fióktelep is törlésre kerül.

commands-remote-branch-will-also-be-deleted = { " " }A { $remote_branch }-es távoli ág is törlődik.

commands-this-worktree-has-local-changes-force =
    Ez a munkafaj has lokal változásait. A kényszerített törlés véglegesen törli a mappát és az összes fájlt:

    { $path }

    Az ebben a mappában lévő előkészített változások, előkészítetlen változások, nem követett fájlok és figyelmen kívül hagyott fájlok elvesznek. Commitelje vagy biztonsági mentést vegyen meg a megőrzéséhez kívánt bármit folytatás előtt.{ $branches }

commands-force-remove = Kényszerített törlés
commands-force-remove-worktree = Kényszerített munkafak törlése?
commands-path = Út
commands-remote-url = Távoli URL- cím
commands-reading-revisions-and-working-tree = Olvasási revíziók és munkafa…
commands-initialize-gitflow = Gitflow inicializálása
commands-update-gitflow-config = Gitflow Config frissítése
commands-main-master = Main/Master
commands-develop = Fejlesztés
commands-feature-prefix = Funkció előtag
commands-release-prefix = Kiadás előtag
commands-hotfix-prefix = A gyorsjavítás előtagja
commands-version-tag-prefix = Verzió Címke előtag
commands-changing-these-prefixes-will-cause-any = Ezen előtagok megváltoztatása azt eredményezi, hogy a Gitflow figyelmen kívül hagyja a meglévő ágakat, amelyeknek más előtagja van.

commands-gitflow-name =
    { $kind ->
        [feature] Funkció neve
        [release] Kiadás verzió
       *[hotfix] Hotfix verzió
    }

commands-gitflow-start =
    { $kind ->
        [feature] Funkció indítása
        [release] Kiindulás kiadás
       *[hotfix] Hotfix indítása
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] Funkció befejezése· { $name }
        [release] Kiadás befejezése· { $name }
       *[hotfix] Hotfix befejezése· { $name }
    }

commands-delete-branch = Ág törlése
commands-tag-message = Címke üzenet
commands-tag-message-2 = cím üzenet
commands-review-finish = Ellenőrzés befejezése
commands-gitflow-finish-unavailable = Gitflow befejezés nem elérhető
commands-review-gitflow-finish = Véleményezze a Gitflow befejezését .· { $name }

commands-source =
    Forrás· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    Korábban a { $branch }-be került

commands-merge-into =
    { "" }

    Összevonás { $branch }-be
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] Funkció befejezése
        [release] Kiadás befejezése
       *[hotfix] Hotfix befejezése
    }

commands-reuse-tag-at =
    { "" }
    Újrahasznosítás { $tag }-ot { $existing }-en

commands-create-annotated-tag-on-the-merge =
    { "" }
    Hozzon létre egy { $tag }-es címkét a merge eredményén.

commands-delete-the-source-branch-after-the =
    { "" }

    A sikeres egyesítés után töröld a forrás branch-t.

commands-keep-the-source-branch =
    { "" }

    Tartsa meg a forrás ágat.

commands-optimize-local-git-data-rebuild-the = Optimalizálja a helyi Git-adatokat, építse újra a commit-grafikont, vagy tisztítsa meg az elavult távoli nyomkövető ágakat.
commands-run-garbage-collection = Futtasd a szemétgyűjtést
commands-run-git-garbage-collection = Git szemétgyűjtés futtatása?
commands-git-may-remove-unreachable-objects-according = A Git eltávolíthatja az elérhetetlen objektumokat a beállított lejárati idő szerint, de a megnevezett ágak, címkék és a stash bejegyzések elérhetőek maradnak.
commands-run-maintenance = Karbantartás futtatása
commands-write-commit-graph = Írj commit grafikont
commands-fetch-and-prune-remotes = Fetch és törlés a távoliak
commands-add-a-remote-before-fetching-history = Adjon hozzá egy távolitot a fetch előtt.
commands-fetch-500-more-commits = Fetch 500 további commit
commands-fetch-all-history = Minden előzményt fetch
commands-download-filtered-objects = Szűrt objektumok letöltése
commands-this-repository-already-has-complete-history = Ez a tároló már teljes előzményt tartalmaz.
commands-choose-how-much-to-download-full = Válassza, mennyi adatot töltsön le. A teljes előzmény vagy szűrve edilmiş objektumok nagyok lehetnek.
commands-no-discarded-changes-to-recover = Nincs elmenthető változás.
commands-backup = Biztonsági mentés
commands-recover-discarded-changes = Elvetett módosítások visszaállítása
commands-restores-the-files-and-staging-from = Állítja vissza a fájlokat és az előkészítést ezen biztonsági mentéstől. Ha a jelenlegi változások áthatják, Git elvetheti a visszaállítást vagy konfliktust jelenthet.
commands-restore = Állítva
commands-after = Miután
commands-before = Mielőtt
commands-compare = Vennőlegesítés
commands-compare-two-versions-of-a-series = Hasonlítsd össze a commitek két verzióját, például egy rebase előtt és után.
commands-no-commits-to-compare = Nincs commit összehasonlításra.
commands-compare-commit-ranges-2 = Commit tartományok összehasonlítása: { $before } → { $after }
commands-search-the-last-200-entries = Keresés az utolsó 200 bejegyzésben
commands-pattern-for-example-psd-or-assets = Minta (például *.psd vagy assets/**)
commands-track = Követés
commands-track-with-git-lfs = Nyomon követés Git LFS-sel
commands-checking-the-local-cache = A helyi gyorsítótár ellenőrzése…
commands-git-lfs-cache = Git LFS gyorsítótár
commands-git-lfs-found-no-cached-objects = A Git LFS nem talált kiegészítő objektumot a tisztításra alkalmas.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
        [one] A Git LFS { $count } cachezett objektumot talált, melynek összes mérete { $size }.
       *[other] A Git LFS { $count } cachezett objektumot talált, melynek összes mérete { $size }.
    }
    Kevesebb verzió lehet, hogy újra kell letöltenie ezeket a fájlokat.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    A { $remote } nincs Git LFS batch végpontja, hogy ellenőrizze ezeket a biztonsági mentéseket. A kiegészítő ellenőrzése itt lehetséges.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    A kiegészítő törlés előtt a Git LFS ellenőrzi, hogy minden jelölt biztonságban van a { $remote }-n. Ha az ellenőrzés nem sikeres, a tisztítás leáll.

commands-review-git-lfs-cache-cleanup-2 = Felülvizsgálja a Git LFS gyorsítótár tisztítását
commands-verify-and-prune = Ellenőrzés és visszavágás
commands-more-actions = Még több művelet
commands-reset-to-this-commit = Reset { $branch }-et erre a commitre
commands-soft-keep-all-changes = Soft - minden változtatás megtartása
commands-mixed-keep-working-copy-but-reset = Kevertsék - tartsa a munkakopit, de állítsa vissza az indexet
commands-hard-discard-all-changes = Hard - minden változtatás elvetése
commands-reset-to-this-commit-2 = Reset { $branch }-et erre a commitre?
commands-hard-reset-throws-away-all-uncommitted = A hard reset minden nem commitolt módosítást elvet. A visszavonás visszaállíthatja az ág korábbi helyzetét, de az elvetett módosításokat nem állítja vissza.
commands-reset-hard = Reset Hard játék
commands-fast-forward-to = Gyors előre { $branch }-től { $to }-ig
commands-merge-into-2 = Összevonás { $branch }-et { $into }-ba
commands-rebase-onto = Rebase { $branch }-et { $onto }-ra
commands-push-2 = Push { $branch }
commands-move-to-without-a-merge-commit = Ág { $branch } átállítása { $to } nélkül összefűzésként.
commands-merge-into-git-fast-forwards-when = { $branch } összefűzése { $into }-ba. A Git fast-forward-ba lép, ha lehetséges.
commands-replay-s-commits-on-top-of = A { $branch }-es commit-ok újrajátszása a { $onto }-es commit felett.
commands-send-to-its-configured-push-destination = Küldje el a { $branch }-et a konfigurált push célhelyre.
commands-runs-in = { " " }Fut a { $worktree }-ben.
commands-checks-out-in-this-worktree = { " " }Ellenőriz { $branch }-et ebben a munkafakban.
commands-updates-the-current-worktree = { " " }Frissíti a jelenlegi munkafakt.
commands-one-of-the-selected-refs-is = A kiválasztott referenciák egyike már nem elérhető.
commands-one-of-the-selected-branches-changed = Az egyik kiválasztott ág megváltozott. Nézze át az aktuális ágakat, és próbálkozzon újra.
commands-check-out-or-first-to-merge = Válassza ki először { $target } vagy { $source } a többszörösítés vagy újraalkotáshez.
commands-start-a-pull-request-from-into = Pull kérés indítása { $source }-ről { $into }-re
commands-open-the-pull-request-form-with = Nyissa meg a beolvasztási kérelmek formáját, kiválasztva ezeket az ágokat.
commands-branch-actions-2 = Branch Actions (angol)…
commands-checkout-2 = Átváltás erre: { $name }
commands-open-worktree-for = Nyisd meg a worktree-t { $name }-re
commands-squash-merge-into = Squash merge { $branch }-et { $into }-ba
commands-interactive-rebase-onto = Interaktív újraalkotás { $branch } { $onto } üzerine
commands-push-3 = Push { $name }
commands-compare-with-upstream-2 = Összehasonlítás a felfelé irányuló · { $upstream }
commands-pull-fast-forward-only = Pull { $name } (csak gyors előretekerés)
commands-start-a-pull-request-from = Pull kérelem indítása { $name }-ről
commands-the-hosting-service = A tárhelyszolgáltatás
commands-view-pull-request-on = Beolvasztási kérelem megtekintése #{ $number } on { $host }
commands-copy-link-for-pull-request = Link másolása a pull kéréshez #{ $number }
commands-explain-branch-changes-preview = Ágmódosítások magyarázata AI segítségével (előnézet)
commands-set-upstream-now-deleted = Upstream beállítása (most { $upstream }, törölve)
commands-set-upstream-now = Upstream beállítása (most { $upstream })
commands-create-worktree-from = Create worktree { $name }-ről
commands-rename-commit = Átnevezni a commitet
commands-create-tag-here = Címke létrehozása itt
commands-remove-worktree-and-delete = Töröl a worktree-t és töröld { $name }-t…
commands-delete = { $name } törlése
commands-delete-2 = Törli a { $n }-et?
commands-delete-3 = Törlés
commands-the-branch-label-is-removed-you = Az ág címkéje eltávolításra kerül. Ezt a Visszavonás gombbal vonhatjuk vissza.
commands-delete-and = Töröl { $branch }-et és { $upstream }-t…
commands-delete-and-2 = Töröl { $branch }-et és { $upstream }-t?
commands-the-local-branch-is-removed-undo = A helyi ág eltávolításra kerül (a Visszavonás visszaállítja), és a { $upstream }-es törlődik a távoli szerveren mindenki számára.
commands-delete-both = Mindkettő törlése
commands-delete-from-the-remote = Törölni a { $branch }-et a távvezérlőről?
commands-this-removes-the-branch-on-the = Ezzel mindenki számára eltávolítja a távoli szerveren található ágat.
commands-hide-in-the-graph = Rejtvezt a grafikonban
commands-show-in-the-graph = Mutasd a grafikonban
commands-solo = Személyes
commands-stop-soloing-this-branch = Állogasd ezt az ágat
commands-pin-to-left = Balra rögzítés
commands-unpin-from-left = Balról levonás
commands-stop-soloing-all-branches = Állítsa le az összes ágat
commands-copy-branch-name = Ág neve másolása
commands-copy-commit-sha = Másolás commit sha
commands-copy-link-to-branch = Másold a linket az ágra
commands-checkout-the-commit-at = Checkout a { $name } commit-re
commands-stop-solo = Stop Solo dalszöveg
commands-show-annotation = Megmutatás az annotációt
commands-this-tag-has-no-annotation = Ennek a címkének nincs megjegyzése.
commands-push-to-remote = Push { $name }-et a távoli
commands-delete-from-remote = { $name } törlése a távoli gépről
commands-delete-from = Töröl { $tag }-ot { $remote }-ről?
commands-delete-remote-tag = Távoli címke törlése
commands-this-deletes-the-tag-on-the = Ezzel mindenkinél törli a címkét a távvezérlőről, de a helyi címke megmarad.
commands-delete-locally = { $name } helyi törlése
commands-copy-tag-name = Címkenév másolása
commands-copy-link-to-this-tag = Link másolása erre a címkére
commands-cherry-pick-commit = Kiválasztott commit alkalmazása
commands-revert-commit = Commit visszafordítása
commands-relative-to-parent = A { $number } lelőfájlhoz képest: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } a szülő { $number }-hez képest?
commands-cherry-pick-merge-against-parent = Alkalmazza az egyesítési változásokat a szülő { $number } ({ $parent }) -hez képest.
commands-revert-merge-against-parent = Visszavonja az egyesítés változásait a szülő { $number } ({ $parent }) -hez képest.
commands-cherry-pick = Cherry Pick játék
commands-revert = Revert
commands-bisect = Biszekció
commands-mark-this-commit-good = Jelöld jónak ezt a commitet
commands-mark-this-commit-bad = Jelöld ezt a commitet rossznak
commands-skip-this-commit = Hagyja ki ezt a commit-et
commands-start-bisect-here-bad = Kezdje a bisect itt (rossz)
commands-known-good-commit-branch-or-tag = Ismert-jó commit, branch vagy tag
commands-start-bisect = Kezdődik a bisect

commands-squash-commits =
    { $count ->
        [one] { $count } Commit összevonása
       *[other] Squash { $count } commit
    }

commands-cherry-pick-commits =
    { $count ->
        [one] { $count } Commit kiválasztása
       *[other] Cherry pick { $count } commit
    }

commands-checkout-branch = Checkout ág
commands-checkout-this-commit-detached-head = Checkout ezt a commit-et (detached HEAD)
commands-this-commit = Ez a commit
commands-create-worktree-from-2 = Munkafakat létrehozás
commands-create-annotated-tag-here = Itt hozzon létre jegyzetelt címkét
commands-copy-commit-message = Másolja a commit üzenetet
commands-copy-link-to-this-commit = A commit hivatkozásának másolása
commands-create-fixup-commit-for-this-commit = Fixup commit létrehozása ehhez a commithez
commands-commit-the-currently-staged-changes-as = Commitálja az aktuálisan előkészített változásokat egy javításhoz „{ $summary }”?
commands-create-fixup = Fixup létrehozása
commands-create-fixup-commit = Fixup commit létrehozása
commands-rebase-onto-this-commit = Rebase { $branch } erre a commit-ra
commands-edit-commit-history = Szerédolj commit előzményeit
commands-create-patch-from-commit = Patch létrehozása commit-ból
commands-share-a-private-patch = Privát összeállítás megosztása
commands-push-and-start-a-pull-request = Push-olja a { $branch }-et és kezdi egy beolvasztási kérelmet
commands-compare-commit-against-working-directory = A commit összehasonlítása a munkakönyvtárral
commands-copy-branch-name-2 = Ág neve másolása: { $name }
commands-pin-to-left-2 = Balra rögzítés: { $name }
commands-unpin-from-left-2 = { $name } balról történő kitűzésének feloldása
commands-solo-2 = Személyes: { $name }
commands-select-a-commit-on-the-checked = Válassz ki egy commitet a kivett ágon

commands-interactive-rebase-children-of =
    { $count ->
        [one] Interaktív Rebase { $count } gyermek { $sha }-ből
       *[other] Interaktív Rebase { $count } gyermek { $sha }-ből
    }

commands-interactive-rebase-from-here = Interaktív Rebase { $branch } innen

commands-recompose-commits-with-ai =
    { $count ->
        [one] Rekonstruálj { $count } commitet itt AI-vel
       *[other] Rekonstruálja { $count } commitet erről az AI segítségével
    }

commands-squash-into-the-commit-below = A lenti commitbe való becsomagolás
commands-drop-commit = Commit eltávolítása
commands-move-commit-up = Commit felülhelyezése
commands-move-commit-down = Commit lehelyezése
commands-apply-stash = Alkalmazza a Stash-t
commands-create-branch-from-stash-2 = Branch létrehozása a stash-ból…
commands-edit-stash-message = stash üzenet szerkesztése
commands-stash-message = Stash üzenet
commands-delete-stash = A Stash törlése
commands-delete-this-stash = Törölöd ezt a stash-ot?
commands-copy-stash-sha = Másolás stash sha
commands-apply-stashed-file = Alkalmazd a stash-olt fájlt
commands-restore-file-from-this-commit = Fájl visszaállítása ebből a véglegesítésből
commands-replace-in-the-working-folder-with = A munkamappában lévő { $file }-es változat lecserélése a { $sha }-es verzióra: Az aktuális változások biztonsági másolatként kerülnek megőrzésre, amelyet a Műveletekből állíthat vissza.
commands-restore-this-file = Visszaállítani ezt a fájlt?
commands-unstage = Előkészítés visszavonása
commands-stage = Előkészítés
commands-stash-file = Stash fájl
commands-discard-changes = Változások elvetése
commands-discard-unstaged-changes-to-the-rename = Kihirítse az előkészítetlen változásokat { $file }-ről? A átnevezés marad az előkészített fájlok között. Meg lehet visszavenni.
commands-discard-all-changes-to-you-can = Kihirítse az összes változást { $file }-ről? Meg lehet visszavenni.
commands-discard = Elvetés
commands-discard-changes-2 = Elveti a változtatásokat?
commands-ignore-this-file = Figyelmen kívül hagyja ezt a fájlt
commands-ignore-all-files-in = A "{ $folder }" fájlban lévő összes fájl figyelmen kívül hagyása
commands-ignore-all-files-with-extension = Az összes { $extension } kiterjesztésű fájl figyelmen kívül hagyása
commands-ignore = Figyelmen kívül hagyás
commands-ignore-and-stop-tracking = Figyelmen kívül hagyás és a követés leállítása
commands-track-files-with-git-lfs = { $extension } fájl nyomon követése Git LFS-sel
commands-create-patch-from-file-changes = Patch létrehozása fájlmódosításokból
commands-delete-file = Fájl törlése
commands-delete-file-2 = Fájl törlése
commands-delete-this-file = Törli ezt a fájlt?
commands-permanently-delete-from-the-working-directory = Végleg törli a munkakönyvtárból ezt a fájlt: { $file }? Az előkészítetlen vagy nem követett tartalom elvész. Az előkészített módosítások megmaradnak.
commands-lock-file = Zárolja a fájlt
commands-unlock-file = Fájl feloldása
commands-track-this-extension-and-require-a = Kövesse ezt a kiegészítőt és igényeljen egy lockot
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Megnyitás külső diff eszközben
commands-open-in-external-merge-tool = Megnyitás külső egyesítési eszközben
commands-copy-file-path = Fájl elérési útjának másolása

commands-stage-files =
    { $count ->
        [one] Stage { $count } fájl
       *[other] Stage { $count } fájlok
    }

commands-unstage-files =
    { $count ->
        [one] Előkészítetlen { $count } fájl
       *[other] Előkészítetlen { $count } fájl
    }

commands-stash-files =
    { $count ->
        [one] Stash { $count } fájl
       *[other] Stash { $count } fájl
    }

commands-discard-changes-to-files =
    { $count ->
        [one] { $count } fájl változásainak elvetése
       *[other] { $count } fájl módosításainak elvetése
    }

commands-discard-all-changes-to-files =
    { $count ->
        [one] Kihirítse az összes változást { $count } fájlból? Meg lehet visszavenni.
       *[other] Kihirítse az összes változást { $count } fájlból? Meg lehet visszavenni.
    }

commands-delete-files =
    { $count ->
        [one] { $count } fájl törlése
       *[other] { $count } fájl törlése
    }

commands-delete-these-files = Törölje ezeket a fájlokat?

commands-permanently-delete-files =
    { $count ->
        [one] Véglegesen törölni { $count } fájlt a munkakönyvtárból?
       *[other] Véglegesen törölni { $count } fájlt a munkakönyvtárból?
    }

commands-delete-files-2 = Fájlok törlése
commands-copy-file-paths = Fájl elérési útvonalainak másolása
commands-copy-file-contents-to-clipboard = Fájl tartalmának másolása a vágólapra
commands-open-in = Megnyitás { $editor }-ben
commands-open-file-in-default-program = Fájl megnyitása alapértelmezett programban
commands-file-history-2 = Fájl előzmények
commands-containing-folder-history = Mappaelőzményeket tartalmazó
commands-repo-actions = Tároló Akciók
commands-navigation = Navigáció
commands-command-palette = Parancs paletta
commands-ui = UI
commands-fetch-all = Összes lekérése
commands-pull = Pull
commands-push = Push
commands-create-branch = Ág létrehozása
commands-checkout = Átváltás
commands-switch-branch = A kapcsoló ág
commands-branch-actions = Branch Actions (angol)
commands-merge-rebase-fast-forward-compare-branches = merge rebase gyors előre összehasonlítás ágak drag drop
commands-create-tag = Címke létrehozása
commands-stash = Stash
commands-stash-and-keep-staged-changes = Félretétel az előkészített módosítások megtartásával
commands-stash-untracked-files-only = Csak a nem követett fájlok félretétele
commands-pop-stash = Stash pop
commands-stage-all-changes = Összes előkészítése
commands-unstage-all-changes = Összes előkészítés visszavonása
commands-discard-all-changes = Minden módosítás elvetése
commands-reset-hard-all = Az összes visszaállítása
commands-undo = Visszavonás
commands-redo = Újra
commands-focus-commit-message = Fókusz commit üzenet
commands-view-working-directory-changes-wip = A munkakönyvtár változásainak megtekintése wip
commands-search-commits = Commitok keresése
commands-review-commit-ai-context = Review Commit AI Kontextus
commands-file-history = A fájl előzményei
commands-history = Előzmények
commands-blame = Blame
commands-open-repo-in-vs-code = Tároló megnyitása VS Code-ban
commands-command-line-console = Parancssori konzol
commands-open-external-terminal = Külső terminál megnyitása
commands-folder-explorer-finder = Mappa felfedező kereső
commands-open-in-file-manager = Megnyitás a Fájlkezelőben
commands-open-in-external-diff-merge-tool = Nyisd külső Diff/Merge eszközben
commands-configure-gitflow = Gitflow konfiguráció
commands-configure-lfs = lfs konfiguráció
commands-initialize-lfs-on-this-repo = Inicializálja a LFS-t ezen a tárolón
commands-prune-lfs-storage = Prune lfs tárolás
commands-review-git-lfs-cache-cleanup = Felülvizsgálat Git LFS Cache Cleanup
commands-configure-commit-signing = Commit aláírás beállítása
commands-gpg-ssh-accounts-identity = gpg ssh fiókok identitása
commands-add-remote = Távoli tároló hozzáadása
commands-set-upstream = Upstream beállítása
commands-add-a-new-worktree = Új munkafájl hozzáadása
commands-add-submodule = Almodul hozzáadása
commands-compare-commit-ranges = Commit tartományok összehasonlítása
commands-repository-maintenance = Tároló karbantartás
commands-go-to-head = HEAD-hez menés
commands-go-to-line = Tovább a Line-hoz
commands-next-change = Következő változás
commands-previous-change = Előző változás
commands-fetch-more-repository-history = Töltsd le több tároló előzményt
commands-recover-commits-from-reflog = Visszaállítja a commiteket a reflogból
commands-clean-up-local-branches = Lokális ágak tisztítása
commands-github-gitlab-bitbucket-azure-jira-trello = A github gitlab bitbucket azure jira trello connect szolgáltatások használata
commands-integrations = Integrációk
commands-sparse-checkout = Részleges munkapéldány (sparse checkout)
commands-new-tab = Új lap
commands-close-tab = Lap bezárása
commands-reopen-closed-tab = Zárt lap újbóli megnyitása
commands-open-tabs-list = Nyitott lapok listája
commands-jump-to-the-next-open-tab = Ugrás a következő megnyitott lapra
commands-jump-to-the-previous-open-tab = Ugrás az előző megnyitott lapra
commands-move-tab-left = Lap mozgatása balra
commands-reorder-rearrange = Átrendezés
commands-move-tab-right = Lap mozgatása jobbra
commands-select-tab-1 = 1. lap kiválasztása
commands-select-tab-2 = 2. lap kiválasztása
commands-select-tab-3 = 3. lap kiválasztása
commands-select-tab-4 = 4. lap kiválasztása
commands-select-tab-5 = 5. lap kiválasztása
commands-select-tab-6 = 6. lap kiválasztása
commands-select-tab-7 = 7. lap kiválasztása
commands-select-tab-8 = 8. lap kiválasztása
commands-select-tab-9 = 9. lap kiválasztása
commands-open-repo = Tároló megnyitása
commands-search-for-a-repository-to-open = Keressen egy tárolót megnyitni
commands-clone-repo = Tároló klónozása
commands-init-repo = Tároló létrehozása
commands-initialize-create = Inicializálás létrehozása
commands-open-workspaces = Nyitott munkaterületek
commands-manage-workspaces = Munkaterületek kezelése
commands-workspace-group-repositories-create-delete-expor = Munkafák csoportos tárolók létrehozás törlés kiv export
commands-open-repo-management = Tároló kezelése megnyitása
commands-repositories-favorites-recent-fetch-all-pull = Tárolók kedvencei utóbbi fetch mindent pull mindent
commands-open-favorite-repo-1 = Kedvenc adattár megnyitása 1
commands-open-favorite-repo-2 = Kedvenc adattár megnyitása 2
commands-open-favorite-repo-3 = Kedvenc adattár megnyitása 3
commands-open-favorite-repo-4 = Kedvenc tároló 4 megnyitása
commands-open-favorite-repo-5 = Kedvenc adattár megnyitása 5
commands-open-favorite-repo-6 = Kedvenc adattár megnyitása 6
commands-open-favorite-repo-7 = Kedvenc adattár megnyitása 7
commands-open-favorite-repo-8 = Kedvenc adattár megnyitása 8
commands-open-favorite-repo-9 = Kedvenc adattár megnyitása 9
commands-toggle-command-palette = A parancspaletta be- és kikapcsolása
commands-toggle-left-panel = Bal oldali panel be-/kikapcsolása
commands-toggle-commit-details-panel = Állítsd ki a Commit részlete panel
commands-in-app-terminal-command-line-console = In-app terminál parancssori konzol
commands-toggle-terminal-panel = A terminálpanel be-/kikapcsolása
commands-new-terminal-tab = Új terminál lap
commands-close-terminal-tab = Terminál lap bezárása
commands-next-terminal-tab = Következő terminál lap
commands-previous-terminal-tab = Előző terminál lap
commands-select-terminal-tab-1 = Válassza ki a Terminal Tab 1
commands-select-terminal-tab-2 = Válassza ki a Terminal Tab 2
commands-select-terminal-tab-3 = Válassza ki a Terminal Tab 3
commands-select-terminal-tab-4 = Válassza ki a Terminal Tab 4
commands-select-terminal-tab-5 = Válassza ki a Terminal Tab 5
commands-select-terminal-tab-6 = Válassza ki a Terminal Tab 6
commands-select-terminal-tab-7 = Válassza ki a Terminal Tab 7
commands-select-terminal-tab-8 = Válassza ki a Terminal Tab 8
commands-select-terminal-tab-9 = Válassza ki a Terminal Tab 9
commands-increase-zoom = Zoom növelése
commands-decrease-zoom = Zoom csökkentése
commands-reset-zoom = Visszaállítani a nagyítást
commands-toggle-toolbar-labels = Eszköztárcímkék be- és kikapcsolása
commands-toggle-menus-in-title-bar = Menüek váltása a címben
commands-switch-theme = Téma váltása
commands-switch-to-profile = Váltás a profilra
commands-keyboard-shortcuts = Billentyűparancsok
commands-preferences-options = A beállítások opciói
commands-settings = Beállítások
commands-activity-log = A tevékenység naplója
commands-logs = logok
commands-filter-the-left-panel = A bal oldali panel szűrése
commands-toggle-full-screen = Teljes képernyő
commands-global = Globális
commands-repository = Tároló
commands-terminal = Terminál
commands-open-a-repository-first = Nyissa meg először egy tárolót
commands-open-a-files-changes-first = A fájl módosításainak megnyitása először
commands-external-comparison-of-saved-commits-ranges = A mentett commitek, tartományok és stash külső összehasonlítása nem elérhető. Használja a programban lévő diffet ezen a kiválasztásra.
commands-there-is-no-favorite-repository = Nincs kedvenc adattár { $number }.
commands-editor-ide = { $group } szerkesztő ide
commands-open-repo-in = Tároló megnyitása ezzel: { $name }
commands-local-branch = A helyi fióktelep
commands-remote-branch = Távoli fióktelep
commands-tag = Címke
commands-current-choice = jelenlegi
commands-workspace = Munkaterület

commands-workspace-repositories =
    { $count ->
        [one] { $count } tároló
       *[other] { $count } tároló
    }

commands-local = Helyi
commands-remote = Távoli
commands-branches = Ágak
commands-tags = Címkék
commands-files = Fájlok
commands-search-for-commands-and-actions-e = Parancsok és műveletek keresése (pl. Tároló megnyitása)
commands-search-for-a-branch-to-checkout = Keresd meg egy ágat a checkout-hoz
commands-choose-the-source-branch = A forrás ág kiválasztása
commands-choose-the-target-branch-or-tag = Válaszd ki a cél ágat vagy címkét
commands-search-for-a-file-to-view = Keresse meg egy fájlt a történetének / blame-jének megtekintéséhez
commands-search-for-a-file-to-view-2 = Keresse meg egy fájlt, hogy lássa, ki tett mit (azaz a blame-jét)
commands-search-for-a-theme-to-switch = Téma keresése a váltáshoz
commands-search-for-a-profile-to-switch = Keressen egy profilt, amelyre váltani szeretne
commands-search-for-a-workspace-to-open = Keressen megnyitandó munkaterületet
commands-loading-files = Fájlok betöltése…
commands-no-matches = Nincs megezelés
commands-filter-shortcuts-f = Szűrő billentyűparancsok ({ $menu } + F)
commands-preview-default-for = Előnézet alapértelmezett a { $command }-hez
commands-reset = Visszaállítás
commands-press-keys = Nyomd meg kulcsszavakat…
commands-click-then-press-the-new-keys = Kattintson, majd nyomja meg az új billentyűket (az Esc megszakítja, a Backspace eltávolítja)
commands-same-scope-conflict = Azonos hatókörű konfliktus
commands-context-overlap = Kontextus átfedés
commands-available-throughout-gitcraft-including-its-text = Elérhető az egész GitCraft, beleértve a szövegmezőket.
commands-available-throughout-gitcraft-when-a-text = Elérhető az egész GitCraft, ha egy szövegmező nincs fókuszban.
commands-requires-an-open-repository-editor-shortcuts = Nyitott tároló szükséges. Ha a billentyűt a szerkesztő panelje kezeli, a szerkesztő gyorsbillentyűi élveznek elsőbbséget.
commands-controls-the-built-in-terminal-for = Vezérli az aktív tároló beépített terminálját.

commands-also-assigned-to =
    { $scope }
    { $hint }

    Ezt is feladatolt
    { $others }

commands-no-shortcut = Nincs atkot
commands-default = Alapértelmezett · { $shortcut }
commands-restore-default = Visszaállít a Defált
commands-cancel = Mégse
commands-default-also-assigned-to = Az alapértelmezett szintén hozzá van rendelve a { $overlaps }-hez
commands-built-in = Beépített
commands-select-a-graph-row = Válassz egy grafikon sorát
commands-stage-or-unstage-the-file-in = Előkészítsd vagy távolítsd el a fájlt a diffben
commands-save-file-edits = Fájlmódosítások mentése
commands-custom-shortcuts-need-ctrl-alt-or = Az egyéni billentyűparancsok használatához a Ctrl, Alt vagy a platformmódosító (vagy egy F billentyû) szükséges.
commands-arrow-keys-or-j-k = ↑ / ↓ vagy J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = Az első vagy az utolsó betöltött grafikonsor kijelölése
commands-clear-the-graph-selection-or-close = A diagram kijelölésének törlése vagy az aktív nézet bezárása
commands-commit-from-the-summary-or-description = Commit a összefoglalótól vagy a leírásból

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    A változtatások, amelyek { $file }-re kerülnek alkalmazásra (+ visszaállít egy sorral, - eltávolít egy sort)

    { $changes }

commands-discard-preview-limited = Rövidített előnézet. Az akció tartalmazza a teljes kiválasztást.
commands-select-the-line-in-the-file-editor = Válaszd ki a sort a fájlszerkesztőben, majd a következőt
commands-insert-a-line-below-or-above-in-the = Egy sor beszúrása a fájlszerkesztő alatt vagy felett
commands-indent-or-outdent-lines-in-the-file = Sorok behúzása vagy kihúzása a fájlszerkesztőben
commands-expand-or-shrink-the-selection-in-the = A kijelölés bővítése vagy zsugorítása a fájlszerkesztőben

commands-discard-inverse-with-mode =
    Ha ezeket a sorokat elvetjük a { $file }-es parancsban, akkor a következő fájlmód-változás is visszaáll.
    { $mode }

    Visszaállítandó (+) vagy eltávolítandó (-) sorok
    { $changes }
