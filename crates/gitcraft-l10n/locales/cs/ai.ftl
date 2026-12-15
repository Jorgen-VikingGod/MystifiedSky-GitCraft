ai-your-draft-changed-while-this-was =
    { "" }

    Váš koncept se změnil, zatímco byl generován.

ai-generated-commit-message = Generovaný text commitu
ai-use-generated-message = Použít generovanou zprávu
ai-the-ai-size-limit-was-reached = Byl dosažen limit velikosti AI. GitCraft připravil souhrn ze změněných souborů.

ai-your-stash-title-changed-while-this =
    { $text }

    Titul vašeho odložení se změnil, zatímco byl generován.

ai-generated-stash-title = Generovaný název stashu
ai-use-generated-title = Použít generovaný název

ai-generated-using-your-selected-ai-connection =
    { $text }

    Generováno pomocí vybraného připojení AI. Před použitím zkontrolujte výsledek.

ai-create-commits-button =
    { $count ->
        [one] Vytvořit { $count } Commit
        [few] Vytvořit { $count } Commity
       *[other] Vytvořit { $count } Commitů
    }

ai-create-commits-list =
    { $list }

    Můžete to vrátit zpět pomocí Zpět.

ai-create-commits-title =
    { $count ->
        [one] Vytvořit { $count } commit?
        [few] Vytvořit { $count } commity?
       *[other] Vytvořit { $count } commitů?
    }

ai-the-request-returned-no-error-details = Požadavek nevrátil žádné detaily chyby. Zkuste znovu nebo ověřte připojení v { core-ai-settings }.
ai-could-not-generate-a-commit-message = Nebyl možné vygenerovat zprávu pro commit. { $error }
ai-checking-which-files-to-share = Kontrola, které soubory sdílet…
ai-send-and-continue = Odeslat a pokračovat
ai-send-these-untracked-files-to-ai = Odeslat tyto nesledované soubory do AI?
ai-writing-a-commit-message = Psaní textu commitu…
ai-naming-the-stash = Název stashu…
ai-grouping-your-changes-into-commits = Grupování změn do commitů…
ai-review-commit-ai-context = Zkontrolujte kontext AI commitu
ai-close = Zavřít
ai-preset-name = Název přednastavení
ai-instructions = Návod k použití
ai-ai-instruction-preset = Přednastavená instrukce AI
ai-save-preset = Uložit přednastavení
ai-an-instruction-preset-already-has-that = Přednastavení instrukce již má tento název pro tuto funkci.
ai-delete-preset = Smazat Předvolby
ai-explain-again = Vysvětlit znovu
ai-explain = Vysvětlete: { $summary }
ai-explaining-the-commit = Vysvětlit commit…
ai-what-changes = Co { $branch } změní
ai-explaining = Vysvětlit { $branch }…
ai-no-branch-to-compare-with = Žádná pobočka, se kterou by se dalo porovnávat
ai-commit-or-stash-your-working-changes = Nejdříve commitujte nebo odložte vaše pracovní změny, takže se pouze tyto commity rekonstruují.

ai-recompose-commits-text =
    { $count ->
        [one] Nejnovější revize na této větvi je vrácena zpět (její změny zůstanou v pracovním adresáři) a znovu sestavována do nových revizí pomocí AI. Výsledek si můžete prohlédnout předtím, než je zapsán, a { app-undo } přinese původní revizi zpět.
        [few] Nejnovější { $count } revize na této větvi jsou vráceny zpět (jejich změny zůstávají v pracovním adresáři) a znovu sestavovány do nových revizí pomocí AI. Výsledek si můžete prohlédnout předtím, než je zapsán. { app-undo } vrátí původní revize zpět.
       *[other] { $count } nejnovějších revizí na této větvi je vráceno zpět (jejich změny zůstávají v pracovním adresáři) a znovu sestavováno do nových revizí pomocí AI. Výsledek si můžete prohlédnout předtím, než je zapsán. { app-undo } vrátí původní revize zpět.
    }

ai-recompose = Rekomponovat

ai-recompose-commits-title =
    { $count ->
        [one] Rekomponovat { $count } commit s AI?
        [few] Rekomponovat { $count } commity s AI?
       *[other] Rekomponovat { $count } commitů s AI?
    }

ai-explain-working-changes = Vysvětlete pracovní změny
ai-explaining-the-working-changes = Vysvětlení pracovních změn…
ai-merging-both-sides = Sloučení obou stran…
ai-writing-the-pull-request = Psaní pull requestu…
