ai-your-draft-changed-while-this-was =
    { "" }

    Schița dvs. s-a schimbat în timp ce aceasta a fost generată.

ai-generated-commit-message = Mesaj de commit generat
ai-use-generated-message = Folosește mesajul generat
ai-the-ai-size-limit-was-reached = Limita de dimensiune a AI a fost atinsă. GitCraft a pregătit un rezumat din fișierele modificate.

ai-your-stash-title-changed-while-this =
    { $text }

    Titlul stash-ului tău s-a schimbat în timp ce acesta a fost generat.

ai-generated-stash-title = Titlul stash-ului generat
ai-use-generated-title = Folosește titlul generat

ai-generated-using-your-selected-ai-connection =
    { $text }

    Generat folosind conexiunea AI selectată. Revizuiți rezultatul înainte de a-l utiliza.

ai-create-commits-button =
    { $count ->
        [one] Creează { $count } Commit
        [few] Creează { $count } Commit-uri
       *[other] Creează { $count } de Commit-uri
    }

ai-create-commits-list =
    { $list }

    Puteți anula acest lucru cu { app-undo }.

ai-create-commits-title =
    { $count ->
        [one] Creați { $count } commit?
        [few] Creați { $count } commit-uri?
       *[other] Creați { $count } de commit-uri?
    }

ai-the-request-returned-no-error-details = Cererea nu a returnat detalii de eroare. Încearcă din nou sau testează conexiunea în { core-ai-settings }.
ai-could-not-generate-a-commit-message = Nu s-a putut genera un mesaj de commit. { $error }
ai-checking-which-files-to-share = Verificarea fișierelor de partajat…
ai-send-and-continue = Trimite și continuă
ai-send-these-untracked-files-to-ai = Trimite aceste fișiere neurmărite la AI?
ai-writing-a-commit-message = Scrierea unui mesaj de commit…
ai-naming-the-stash = Numește stash-ul…
ai-grouping-your-changes-into-commits = Gruparea modificărilor tale în commit-uri…
ai-review-commit-ai-context = Revizuiți contextul AI de commit
ai-close = Închide
ai-preset-name = Nume presetat
ai-instructions = Instrucțiuni
ai-ai-instruction-preset = Presetare instrucțiune AI
ai-save-preset = Salvare presetare
ai-an-instruction-preset-already-has-that = O presetare de instrucțiuni are deja acest nume pentru această caracteristică.
ai-delete-preset = Șterge presetare
ai-explain-again = Explică din nou
ai-explain = Explicaţi: { $summary }
ai-explaining-the-commit = Explica commit-ul…
ai-what-changes = Ce schimbări aduce { $branch }
ai-explaining = Explica { $branch }…
ai-no-branch-to-compare-with = Nici o ramură cu care să se compare
ai-commit-or-stash-your-working-changes = Commiteți sau stash-ați modificările de lucru mai întâi, astfel încât doar aceste commit-uri sunt recompilate.

ai-recompose-commits-text =
    { $count ->
        [one] Ultimul commit de pe această ramură va fi anulat. Modificările rămân în folderul de lucru, iar AI le va reorganiza în commituri noi. Poți verifica rezultatul înainte de a le crea. După creare, folosește „{ app-undo }” o dată pentru a anula noile commituri și încă o dată pentru a restabili commitul original.
        [few] Cele mai recente { $count } commituri de pe această ramură vor fi anulate. Modificările rămân în folderul de lucru, iar AI le va reorganiza în commituri noi. Poți verifica rezultatul înainte de a le crea. După creare, folosește „{ app-undo }” o dată pentru a anula noile commituri și încă o dată pentru a restabili commiturile originale.
       *[other] Cele mai recente { $count } de commituri de pe această ramură vor fi anulate. Modificările rămân în folderul de lucru, iar AI le va reorganiza în commituri noi. Poți verifica rezultatul înainte de a le crea. După creare, folosește „{ app-undo }” o dată pentru a anula noile commituri și încă o dată pentru a restabili commiturile originale.
    }

ai-recompose = Recompune

ai-recompose-commits-title =
    { $count ->
        [one] Recompuneți { $count } commit cu AI?
        [few] Recompoziția a { $count } commit-uri cu AI?
       *[other] Recompoziția a { $count } de commit-uri cu AI?
    }

ai-explain-working-changes = Explicați modificările de lucru
ai-explaining-the-working-changes = Explicarea modificărilor de lucru…
ai-merging-both-sides = Îmbinarea ambelor părți…
ai-writing-the-pull-request = Scrierea cererii de pull…
