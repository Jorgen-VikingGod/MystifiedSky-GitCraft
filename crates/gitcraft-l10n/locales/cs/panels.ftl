panels-ai-notes = Poznámky AI ({ $count })
panels-local-branches = Místní větve
panels-remotes = Vzdálené repozitáře
panels-worktrees = Pracovní stromy
panels-stashes = Odložené změny
panels-patches = Záplaty
panels-pull-requests = Žádosti o sloučení
panels-issues = Požadavky
panels-teams-and-conflict-prevention = Týmy a prevence konfliktů
panels-tags = Štítky
panels-submodules = Submoduly
panels-sidebar-sections = Sekce postranního panelu
panels-choose-which-sections-appear-and-set = Vyberte, které sekce se mají zobrazit a nastavte jejich pořadí. Aktivní upozornění mohou sekci vrátit zpět.

panels-move-section =
    { $direction ->
        [up] Přesunout { $section } nahoru
       *[down] Přesunout { $section } dolů
    }

panels-reset-to-default = Obnovit na výchozí
panels-done = Hotovo
panels-collapse-panel-ctrl-j = Sbalit panel (Ctrl+J)
panels-agents = Agenti
panels-list = Seznam
panels-loading = Načítání…
panels-viewing = Zobrazení
panels-customize-sidebar-sections = Přizpůsobení sekcí postranního panelu
panels-filter-ctrl-alt-f = Filtr (Ctrl + Alt + f)
panels-clean-up-local-branches = Vyčistěte místní pobočky
panels-local-heading = Místní
panels-add-a-remote = Přidání dálkového ovladače
panels-remote-heading = Vzdálené
panels-fetch = Stáhnout { $remote }
panels-remote-details-for = Podrobnosti o dálkovém ovladači pro { $remote }
panels-open-remote = Otevřete dálkový ovladač: { $remote }
panels-hide-all-remote-branches = Skrýt všechny větve { $remote }
panels-show-all-remote-branches = Zobrazit všechny větve { $remote }
panels-remove = Odstranit { $remote }
panels-add-a-new-worktree = Přidat nový pracovní strom
panels-worktrees-heading = Pracovní stromy
panels-main-worktree = Hlavní pracovní strom
panels-open-worktree = Otevřít pracovní strom
panels-lock-worktree = Zablokovat pracovní strom
panels-unlock-worktree = Odblokovat pracovní strom
panels-remove-worktree = Odebrat pracovní strom
panels-remove-worktree-and-delete-branch = Odebrat pracovní strom a smazat větev…
panels-gitflow-settings = Nastavení Gitflow
panels-start-feature = Spustit funkci
panels-start-hotfix = Spustit hotfix
panels-start-release = Spustit verzi

panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] Klikněte pravým tlačítkem pro dokončení této funkce
        [release] Klikněte pravým tlačítkem pro dokončení této verze
       *[hotfix] Klikněte pravým tlačítkem pro dokončení tohoto hotfixu
    }

panels-finish = Dokončit { $branch }
panels-stop-tracking = Zastavit sledování { $pattern }
panels-another-user = Jiný uživatel
panels-you = Vy
panels-locked-by = Zamčený od { $owner }
panels-unlock = Odemknout { $file }
panels-force-unlock = Silné odemčení
panels-force-unlock-2 = Silné odemčení
panels-force-unlock-this-file = Vynutit odemknutí tohoto souboru?
panels-remove-the-git-lfs-lock-on = Odstranit zámek Git LFS na { $file }?
panels-could-not-verify-git-lfs-locks = Nelze ověřit zámky Git LFS.
panels-no-patterns-tracked-yet-right-click = Zatím nejsou sledovány žádné vzory. Klikněte pravým tlačítkem na soubor, abyste ho sledovali pomocí LFS.
panels-stashes-heading = Odložené změny
panels-patches-heading = ZÁPLATY
panels-save-uncommitted-changes-as-a-patch = Uložení neodevzdaných změn jako záplaty…
panels-apply-a-patch-file = Použití souboru záplaty…
panels-share-a-private-patch = Sdílet soukromý patch…
panels-teams-heading = Týmy
panels-checking-for-conflicts = Kontrola konfliktů…
panels-conflict-prevention-is-off-for-this = Prevence konfliktů je pro tento repozitář vypnuta.
panels-merge-target = Merge target { $target }
panels-last-checked = Poslední kontrola { $time }
panels-no-conflicts-in-the-committed-changes = Žádné konflikty v odevzdaných změnách.
panels-potential-conflicts-in-committed-changes-pick = Potenciální konflikty v odevzdaných změnách. Vyberte soubor pro porovnání obou tipů.
panels-compare = Porovnat
panels-compare-with = Porovnat { $file } s { $target }
panels-compare-2 = Porovnat { $file } dílů
panels-tags-heading = Štítky
panels-add-submodule = Přidat submodul
panels-submodules-heading = Submoduly
panels-this-submodule-is-in-sync-with = Tento submodul je synchronizován s vaším repozitářem.
panels-this-submodule-is-out-of-sync = Tento submodul je mimo synchronizaci s vaším repozitářem.
panels-your-submodule-directory-has-not-been = Adresář podmodulů nebyl inicializován.
panels-this-submodule-has-a-conflict = Tento submodul má konflikt.
panels-inspect-submodule = Zkontrolovat submodule
panels-open-submodule = Otevřít submodul: { $path }
panels-initialize = Inicializovat { $path }
panels-update = Aktualizace { $path }
panels-delete-this-submodule = Smazat tento submodul
panels-remove-2 = Odebrat
panels-remove-local-changes-must-be-committed = Smazat { $path }? Lokální změny musí být nejprve commity, odloženy nebo zbackupovány.
panels-remove-this-submodule = Odstranit tento submodul?
panels-upstream-gone = Upstream zmizel
panels-hide-in-the-graph = Skrýt v grafu
panels-show-in-the-graph = Zobrazit v grafu
panels-the-upstream-branch-no-longer-exists = Upstream větev { $upstream } již lokálně neexistuje. Stáhněte s pruningem nebo nastavte novou upstream větev.
panels-checked-out = Zkontrolováno
panels-double-click-to-open-its-worktree = Double-click pro otevření jeho pracovního stromu
panels-double-click-to-check-out-and = Dvojklikněte pro checkout a fast-forward lokální větev, pokud je pozad.
panels-double-click-to-checkout = Dvojklikem k pokladně

panels-hide-all =
    { $what ->
        [local] Skrýt všechny lokální větve
        [remote] Skrýt všechny remote
       *[tag] Skrýt všechny tagy
    }

panels-show-all =
    { $what ->
        [local] Zobrazit všechny lokální větve
        [remote] Zobrazit všechny remote
       *[tag] Zobrazit všechny tagy
    }

panels-local = Místní
panels-remote = Vzdálené
panels-pull-requests-2 = Žádosti o sloučení
panels-teams = Týmy
panels-expand-panel-ctrl-j = Rozbalit panel (Ctrl+J)
panels-focus-section = Focus { $section } sekce
panels-restore-sidebar-sections = Obnovení sekcí postranního panelu
panels-no-matching-files = Nenalezeny žádné soubory.
panels-this-folder-is-empty = Tato složka je prázdná.
panels-loading-files = Načítání souborů…
panels-all-changes = Všechny změny
panels-tracked-changes-only = Pouze sledované změny
panels-keep-staged-changes = Ponechat připravené změny
panels-untracked-files-only = Pouze nesledované soubory
panels-include-staged-unstaged-and-untracked-files = Zahrnout připravené, nepřipravené a nesledované soubory.
panels-new-untracked-files-stay-in-the = Nové nesledované soubory zůstávají ve pracovním adresáři.
panels-stash-changes-and-new-files-while = Odložit změny a nové soubory, zatímco připravené změny zůstanou na místě.
panels-leave-tracked-edits-and-the-index = Zůstaňte sledované úpravy a index v místě.

panels-a-file-with-staged-and-unstaged =
    { "" }
    Soubor s připravenými a nepřipravenými změnami se objeví v obou počítadlech.

panels-discard-summary =
    { $count ->
        [one] Ovlivněno { $count } soubor
        [few] Ovlivněno { $count } soubory
       *[other] Ovlivněno { $count } souborů
    }

    Připravené  { $staged }
    Nepřipravené  { $unstaged }
    Nesledované  { $untracked }{ $overlap }

    Použijte Undo nebo záložní kopii v Actions k obnově souborů.

panels-resolve-the-files-to-keep-the = Přeložte soubory, abyste zachovali znovu použité změny.
panels-stash-pop-stopped-on-conflicts = Stash zastaven na konflikty
panels-stash-apply-stopped-on-conflicts = Stash se použije na konflikty
panels-resolve-the-files-on-the-new = Vyřešte soubory na nové větvi.
panels-stash-branch-stopped-on-conflicts = Stash větev zastavila na konflikty
panels-pull-completed-with-autostash-conflicts = Pull dokončen s autostash konflikty
panels-the-upstream-changes-are-on-the = Upstream změny jsou na větvi. Vyřešte lokální změny, které Git znovu aplikoval.
panels-other-conflicts-remain = Další konflikty přetrvávají
panels-stash-conflicts-resolved = Konflikty v stashe vyřešeny

panels-recovery-summary =
    { $scope ->
        [stash] Cesty odložených · { $unresolved } neřešené · { $staged } připravené · { $unstaged } nepřipravené
       *[conflict] Cesty konfliktu · { $unresolved } neřešené · { $staged } připravené · { $unstaged } nepřipravené
    }

panels-retained-stash = Udržovaný stash · { $sha }· { $message }
panels-check-stashes-for-the-copy-git = Zkontrolujte Odložené pro kopii, kterou Git uložil po konfliktu.
panels-the-original-stash-is-absent-from = Originální odložení chybí ze seznamu odložených.

panels-review-resolved-stash-paths =
    { $count ->
        [one] Projděte { $count } vyřešenou cestu a jakékoli další aplikované změny před commitem nebo mazáním odložení.
        [few] Projděte { $count } vyřešené cesty a jakékoli další aplikované změny před commitem nebo mazáním odložení.
       *[other] Projděte { $count } vyřešených cest a jakékoli další aplikované změny před commitem nebo mazáním odložení.
    }

panels-review-stash = Recenze Stash
panels-dismiss = Odmítnout
panels-partially-staged = Částečně připraveno
panels-partially-staged-2 = { $path } (Částečně připraveno)

panels-partially-staged-this-file-has-staged =
    { "" }
    Částečně připraveno · Tento soubor má připravené a nepřipravené změny.

panels-collapse-all = Sbalit vše
panels-expand-all = Rozbalit vše

panels-file-changes-in-working-directory =
    { $count ->
        [one] { $count } změna souboru v pracovním adresáři
        [few] { $count } změny souborů v pracovním adresáři
       *[other] { $count } změn souborů v pracovním adresáři
    }

panels-view-changes = Zobrazit změny
panels-back-to-history = Zpět na Historii
panels-move-to-bottom = Posun dolů
panels-move-to-right = Přesunout doprava
panels-recompose-with-ai = Rekonstruovat s AI
panels-sorted-by-path-click-to-sort = Seřazeno podle cesty (kliknutím seřadíte podle stavu)
panels-sorted-by-status-click-to-sort = Seřazeno podle stavu (kliknutím seřadíte podle cesty)
panels-path = Cesta
panels-tree = Strom
panels-resolve-the-conflicts-or-abort-the = Před zahodením změn vyřešte konflikty nebo operaci zrušte.
panels-checking-discard = Zkontroluji změny pro odhození…
panels-review-discard = Zrušit přehled
panels-discard-all = Zahodit vše
panels-discard-all-changes = Zahodit všechny změny?
panels-cannot-preview-discard = Nelze zobrazit zrušení
panels-check-again = Zkontrolujte znovu
panels-close = Zavřít
panels-pulled-branch = Vytažená větev
panels-stashed-local-changes = Odložené lokální změny
panels-current-changes = Aktuální změny
panels-stashed-changes = Odložené změny
panels-discard-all-changes-2 = Zahodit všechny změny

panels-file-changes-on-branch =
    { $count ->
        [one] { $count } změna souboru na
        [few] { $count } změny souboru na
       *[other] { $count } změn souboru na
    }

panels-compose-commits-with-ai = Vytváření revizí s AI
panels-conflicts-in-progress = Konflikty v průběhu

panels-file-conflicts-were-found =
    { $count ->
        [one] Byl nalezen konflikt souborů
        [few] Byly nalezeny { $count } konflikty souborů
       *[other] Bylo nalezeno { $count } konfliktů souborů
    }

panels-conflicted-files = Konfliktní soubory ({ $count })
panels-mark-all-resolved = Označit vše jako vyřešené
panels-current = Aktuální
panels-incoming = Příchozí
panels-take-current = Použít aktuální verzi ({ $branch })
panels-take-incoming = Použít příchozí verzi ({ $branch })
panels-open-in-the-merge-tool = Otevření v nástroji pro sloučení
panels-mark-resolved = Označit jako vyřešené
panels-filter-changed-files = Filtr změněných souborů
panels-clear = Vyčistit
panels-files-shown-of-total = { $label } ({ $shown } z { $total })
panels-unstaged-files = Nepřipravené soubory
panels-stage-all-including-hidden = Připravit všechny změny, včetně souborů skrytých filtry
panels-stage-all = Připravit vše
panels-stage-all-changes = Připravit vše
panels-no-unstaged-changes = Žádné nepřipravené změny
panels-no-unstaged-files-match-the-filter = Žádné nepřipravené soubory odpovídají filtru
panels-working-directory-clean = Pracovní adresář čistý
panels-stage-file = Připravit soubor
panels-staged-files = Připravené soubory
panels-unstage-all-including-hidden = Odebrat z indexu všechny změny včetně souborů skrytých filtrem
panels-unstage-all = Zrušit přípravu všech
panels-unstage-all-changes = Zrušit přípravu všech
panels-unstage-file = Zrušit přípravu souboru
panels-no-staged-files-match-the-filter = Žádné připravené soubory odpovídají filtru
panels-commit = Commit
panels-patch = Patch
panels-stash = Odložit
panels-amend-previous-commit-option = Změnit předchozí commit
panels-generate-a-commit-message-with-ai = Generovat zprávu pro commit pomocí AI
panels-review-ai-context = Recenze AI Context…
panels-could-not-generate-a-commit-message = Nebyl možné vygenerovat zprávu pro commit. { $error }
panels-copy-error = Chyba kopírování
panels-ai-settings = Nastavení AI
panels-share-your-uncommitted-changes-as-a = Sdílejte své nezkomitované změny jako soubor .patch, bez odesílání větvě. Neodsledované soubory musí být nejprve připraveny. Kdokoli může použít GitCraft nebo git apply.
panels-stash-title = Název stashe
panels-name-the-stash-with-ai = Název stashe pomocí AI
panels-commit-options = Možnosti pro commit
panels-compose-with-ai = Rekonstruovat s AI
panels-split-your-changes-into-focused-commits = Rozdělte své změny na zaměřené commity s pomocí AI
panels-explain-the-working-changes-with-ai = Vysvětlete pracovní změny s AI
panels-unavailable = Nedostupné
panels-git-default-key = Výchozí klíč Git
panels-off = Vypnuto
panels-author = Autor · { $author }
panels-this-amend-keeps-as-the-author = Tento amend zachovává { $author } jako autora.
panels-signing = Podpisování · { $signing }

panels-effective-git-signing-configuration-for-this =
    Efektivní konfigurace Git podpisu pro tento pracovní strom
    { $signing }

panels-reading-git-identity = Čtení identity Git…
panels-push-after-committing = Push po commitu
panels-co-authors = Spoluautoři:
panels-adds-a-co-authored-by-line = Přidá řádek Co-authored-by pro každou osobu (více osob oddělte čárkami)
panels-name-email = Jméno <email>,…
panels-skip-git-hooks = Přeskočit Git háky
panels-add-a-signed-off-by-trailer = Přidání traileru Signed-off-by pomocí vaší identity Git
panels-sign-off-dco = Přidat potvrzení původu (DCO, Signed-off-by)
panels-amend-message-only = Pouze změnit zprávu
panels-staged-unstaged-stay = { $staged } připraveno · { $unstaged } nepřipravené zůstávají
panels-commit-includes-the-staged-changes-unstaged = Commit zahrnuje připravené změny. Nepřipravené úpravy a neodsledované soubory zůstávají v pracovním adresáři.
panels-scope = Rozsah působnosti
panels-waiting-for-git = Čekání na Git
panels-no-tracked-changes-for-a-patch = Žádné sledované změny pro záplatu
panels-save-patch = Uložit patch
panels-no-changes-in-this-scope = Žádné změny v tomto rozsahu

panels-stash-changes-to-files =
    { $count ->
        [one] Stash Změny na { $count } soubor
        [few] Stash Změny na { $count } soubory
       *[other] Stash změny na { $count } souborů
    }

panels-resolve-conflicts-to-commit =
    { $count ->
        [one] Vyřešit { $count } konflikt pro commit
        [few] Vyřešit { $count } konflikty pro commit
       *[other] Vyřešit { $count } konfliktů pro commit
    }

panels-commit-and-merge = Commit a Sloučit
panels-no-changes-to-commit = Žádné změny k odevzdání
panels-stage-files-to-commit = Připravit soubory k commitu
panels-type-a-message-to-commit = Zadat zprávu pro commit
panels-amend-previous-commit = Změnit předchozí commit
panels-amend-previous-commit-and-push = Změnit předchozí commit a Odeslat

panels-commit-changes-to-files =
    { $count ->
        [one] Odevzdat změny do { $count } souboru
        [few] Odevzdat změny do { $count } souborů
       *[other] Odevzdat změny do { $count } souborů
    }

panels-commit-changes-to-files-and-push =
    { $count ->
        [one] Commit změny do { $count } souboru a odeslat
        [few] Commit změny do { $count } souborů a odeslat
       *[other] Commit změny do { $count } souborů a odeslat
    }

panels-wait-for-the-running-commit-to = Počkejte, než se spuštěná revize dokončí, a teprve pak proveďte další revizi.
panels-resolve-and-stage-every-conflicted-file = Vyřešte a připravte každý konfliktní soubor před commitem.
panels-amend-a-published-commit = Upravit publikovaný commit?
panels-this-commit-is-already-on-its = Tento commit je již na jeho upstream větvi. Oprava ho mění jeho ID a může vyžadovat force push.
panels-amend-commit = Upravit commit
panels-filter-visible-files = Filtrování viditelných souborů
panels-retry-folder-load = Zkuste načíst složku znovu
panels-submodule-at = Submodul na { $commit }
panels-this-path-contains-bytes-outside-utf = Tato cesta obsahuje bajty mimo UTF-8 a nelze ji otevřít.
panels-loading-commit = Načítání commitu…
panels-commit-label = Commit:
panels-copy-commit-sha = Kopírovat commit sha
panels-close-esc = Zavřít (Esc)
panels-explain-this-commit-with-ai = Vysvětlete tento commit pomocí AI
panels-verified-signature = Ověřený podpis
panels-bad-signature = Špatný podpis
panels-valid-signature-unknown-trust = Platný podpis, neznámá důvěryhodnost
panels-expired-signature = Platnost podpisu vypršela
panels-signature-key-expired = Platnost podpisového klíče vypršela
panels-signature-key-revoked = Podpisový klíč odvolán
panels-signature-could-not-be-checked = Podpis nebyl možné ověřit
panels-authored-date = Autorováno { $date }
panels-based-on = Na základě
panels-parent = Rodiče
panels-more-parents = +{ $count } dalších
panels-compare-with-2 = Porovnat s
panels-parent-2 = Rodičovská { $number } · { $sha }
panels-delete-reviewed-stash = Odstranit recenzovaný Stash
panels-delete-the-saved-copy-after-reviewing = Odstranění uložené kopie po kontrole jejích souborů
panels-resolve-the-conflicts-first = Nejprve vyřešte konflikty
panels-modified-count = { $count } upraveno
panels-added-count = + { $count } přidáno
panels-deleted-count = − { $count } zrušeno
panels-files = Soubory
panels-include-unchanged-files = Zahrnout nezměněné soubory
panels-browse-every-file-in-this-commit = Prohlédněte každý soubor v tomto commitu, včetně souborů, které nezměnil
panels-loading-files-2 = Načítání souborů…
panels-no-file-changes-to-show = Žádné změny souborů k zobrazení.
panels-the-stash-or-conflict-state-changed = Změnil se stav stashu nebo konfliktu. Zkontrolujte ho znovu před odstraněním.
panels-delete-the-saved-stash-after-reviewing = Smazat uložený stash { $sha } ({ $message }) po přezkoumání znovu použitých souborů?
panels-delete-reviewed-stash-2 = Smazat recenzovaný stash?
panels-delete-stash = Odstranit Stash
panels-resolve-the-current-conflicts-before-deleting = Řešte aktuální konflikty před smazáním uloženého stashu.
panels-compare-with-upstream = Porovnat s upstreamem
panels-viewing-diff-between-a-commit-and = Zobrazení diffu mezi commitem a WIP
panels-combined-changes = Kombinované změny
panels-viewing-diff-between-2-commits = Zobrazení diffu mezi 2 commity
panels-close-comparison-esc = Zavřít porovnání (Esc)
panels-from = Od
panels-to = Do
panels-working-directory = Pracovní adresář
panels-copy = Kopírovat { $sha }
panels-the-upstream-is-a-local-branch = Upstream je místní větev.
panels-comparison-uses-a-snapshot-of-fetch = Porovnání používá snímek { $remote }. Stav stažení, když byl požadován: { $status }
panels-swap-endpoints = Prohodit strany porovnání

panels-files-changed =
    { $count ->
        [one] { $count } soubor změněn
        [few] { $count } soubory změněny
       *[other] { $count } souborů změněno
    }

panels-clear-selection-esc = Vymazání výběru (Esc)
panels-selected-commit-actions = Vybrané akce odevzdání
panels-interactive-rebase = Interaktivní Rebase

panels-drop-commits =
    { $count ->
        [one] Odstranit { $count } commit
        [few] Odstranit { $count } commity
       *[other] Odstranit { $count } commity
    }

panels-commits-selected =
    { $count ->
        [one] Vybrán { $count } commit
        [few] Vybráno { $count } commity
       *[other] Vybráno { $count } commity
    }

panels-select-consecutive-commits-to-see-their = Vyberte související commity pro zobrazení jejich kombinovaných změn.
panels-commit-summary = Shrnutí commitu
panels-description = Popis
panels-no-spelling-suggestions = Žádné návrhy pravopisu
