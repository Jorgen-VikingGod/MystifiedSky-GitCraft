ai-your-draft-changed-while-this-was =
    { "" }

    A szkicke változott, miközben ez generálódott.

ai-generated-commit-message = Generált commit üzenet
ai-use-generated-message = Használja a generált üzenetet
ai-the-ai-size-limit-was-reached = Elérték az AI méretkorláta. A GitCraft összefoglalót készített a változott fájlokból.

ai-your-stash-title-changed-while-this =
    { $text }

    A stash címöd változott, mikor ez generálódott.

ai-generated-stash-title = Generált stash cím
ai-use-generated-title = Generált cím használata

ai-generated-using-your-selected-ai-connection =
    { $text }

    A kiválasztott AI kapcsolat használatával generált. Használat előtt ellenőrizze az eredményt.

ai-create-commits-button =
    { $count ->
        [one] { $count } Commit létrehozása
       *[other] { $count } Commit létrehozása
    }

ai-create-commits-list =
    { $list }

    A commitok létrehozását a „{ app-undo }” paranccsal visszavonhatja.

ai-create-commits-title =
    { $count ->
        [one] { $count } commit létrehozása?
       *[other] { $count } commit létrehozása?
    }

ai-the-request-returned-no-error-details = A kérés nem adott vissza hibainformációt. Próbálkozzon újra, vagy tesztelje a kapcsolatot a { core-ai-settings }-es számmal.
ai-could-not-generate-a-commit-message = Nem sikerült generálni a commit üzenetet. { $error }
ai-checking-which-files-to-share = Megvizsgálja, hogy mely fájlokat kell megosztani.…
ai-send-and-continue = Küldés és folytatás
ai-send-these-untracked-files-to-ai = Elküldi ezeket a nem követett fájlokat az MI-nek?
ai-writing-a-commit-message = Commit üzenet írása…
ai-naming-the-stash = Stash megnevezése…
ai-grouping-your-changes-into-commits = A változtatások csoportosítása commit-okba…
ai-review-commit-ai-context = Commit AI kontextusának áttekintése
ai-close = Bezárás
ai-preset-name = Előbeállítás neve
ai-instructions = Használati utasítás
ai-ai-instruction-preset = AI utasítás előbeállítás
ai-save-preset = Preset mentése
ai-an-instruction-preset-already-has-that = Egy utasításkészlet már rendelkezik ezzel a névvel ehhez a funkcióhoz.
ai-delete-preset = Előbeállítást törlés
ai-explain-again = Magyarázd el újra
ai-explain = Magyarázza el: { $summary }
ai-explaining-the-commit = Commit magyarázata…
ai-what-changes = Mit változtat a { $branch }
ai-explaining = { $branch } magyarázata…
ai-no-branch-to-compare-with = Nincs összehasonlítható ág
ai-commit-or-stash-your-working-changes = Commiteld vagy stasheld először a munkavégzések, hogy csak ezek a commitek legyenek újraépítve.

ai-recompose-commits-text =
    { $count ->
        [one] A legújabb commit ezen az ágon vissza lesz vonva (a változások a munkakönyvtárban maradnak), és újra össze lesz állítva új commitekbe az AI-val, az eredményt megtekintheted, mielőtt befejeznéd, és az { app-undo } visszahozza az eredeti commitet.
       *[other] A { $count } legújabb commit ezen az ágon vissza lesz vonva (a változtatások a munkakönyvtárban maradnak), és újra össze lesz állítva új commit-okká az AI-val, az eredményt megtekintheted, mielőtt befejeznéd, és a Visszavonás visszahozza az eredeti commit-okat.
    }

ai-recompose = Összeépítés

ai-recompose-commits-title =
    { $count ->
        [one] { $count } commit újraépítése AI-val?
       *[other] { $count } commit újraépítése AI-val?
    }

ai-explain-working-changes = Magyarázza el a munkamódosításokat
ai-explaining-the-working-changes = Magyarázza meg a munkaváltásokat.…
ai-merging-both-sides = Mindkét oldal egyesítése…
ai-writing-the-pull-request = A pull kérés írása…
