commands-select-a-commit-before-creating-a = Vyberte commit před vytvořením tagu.
commands-git-signs-all-tags = Git podepisuje všechny značky
commands-git-signs-annotated-tags = Git podepisuje anotované značky
commands-git-tag-signing-is-off = Podepisování tagů Git je vypnuto
commands-gits-default-key = Výchozí klíč Gitu

commands-commit-signing-on-open =
    Commit { $sha }
    { $summary }

    Podpis na otevřeném · { $signing }

commands-the-local-branch-is-no-longer = Místní pobočka { $name } již není k dispozici.
commands-has-no-upstream-branch-configured = { $name } nemá nastavenou žádnou upstreamovou větev.
commands-the-upstream-is-missing-locally-fetch = Upstream { $upstream } chybí lokálně. Stáhněte jeho vzdálenou verzi nebo aktualizujte upstream větve.
commands-unresolved-gitlink-conflict = Nevyřešený konflikt gitlink
commands-no-checkout = Žádný checkout
commands-checkout-has-local-changes = Checkout má lokální změny
commands-checkout-is-clean = Checkout je čistý
commands-checkout-status-unavailable = Stav checkoutu nedostupný

commands-path-configured-url-recorded-in-parent =
    Cesta { $file }
    Konfigurovaný URL { $url }

    Záznam v rodičovském HEAD { $recorded }
    Připravené soubory v rodičovském indexu { $staged }
    Zkontrolováno { $checked_out }
    { $status }

commands-submodule-details = Podrobnosti o submodulu
commands-leave-empty-to-inspect-only = Nechte prázdné pro kontrolu
commands-new-remote-url = Nová vzdálená adresa URL
commands-close = Zavřít
commands-review-url-change = Zkontrolovat změnu URL
commands-git-will-also-synchronize-the-remote = Git také synchronizuje vzdálenou URL adresu tohoto registrovaného submodulu.
commands-git-will-use-the-new-url = Git použije novou adresu URL při příští inicializaci tohoto submodulu.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Aktuální
    { $url }

    Nový
    { $new_url }

    { $sync }
    Záznam revize a pracovních souborů zůstávají nezměněny.

commands-review-submodule-url-change = Zkontrolujte změnu URL submodulu
commands-update-url = Aktualizovat adresu URL
commands-copied-to-clipboard = Kopírováno do schránky

commands-name-already-exists =
    { $kind ->
        [branch] Větev { $name } již existuje.
       *[tag] Tag { $name } již existuje.
    }

commands-create-branch-2 = Vytvořit větev
commands-create-branch-here = Vytvořit pobočku zde
commands-branch-name = Název větve
commands-create-annotated-tag = Vytvořit anotovaný tag
commands-create-tag-2 = Vytvořit tag
commands-reading-the-target-commit-and-tag = Čtení nastavení pro podpisy cílového commitu a tagu…
commands-annotation-message = Zpráva anotace
commands-annotation-message-optional = Anotační zpráva (volitelné)
commands-tag-name = Název tagu
commands-enter-an-annotation-message = Zadejte zprávu anotace.
commands-new-branch-name = Nový název pobočky
commands-rename = Přejmenovat { $name }
commands-rename-2 = Přejmenovat
commands-create-branch-from-stash = Vytvořte větev z odloženého
commands-stash-changes-and-keep-staged = Odložit změny a ponechat připravené změny
commands-stash-untracked-files-only-2 = Odložit jen nesledované soubory
commands-stash-changes = Odložit změny
commands-stash-title-optional = Název odložení (volitelné)
commands-set-an-upstream-branch-before-pulling = Nastavte před tažením větev proti proudu.
commands-choose-the-remote-branch-this-local = Vyberte vzdálenou větev, z které by tato lokální větev měla stáhnout.
commands-choose-upstream = Vybrat upstream
commands-set-an-upstream-branch = Nastavit upstream větev?
commands-compare-with-upstream = Porovnat s upstreamem
commands-reading-the-local-and-upstream-branch = Čtení lokálních a upstreamových tipů větví…
commands-fetch-a-remote-to-list-its = Stáhněte vzdálený, abyste viděli jeho větvě
commands-stop-tracking = Zastavit sledování
commands-remote-branch-2 = Vzdálená pobočka
commands-choose-an-upstream-for = Vyberte proti proudu pro { $branch }.
commands-authors = Autoři
commands-name-or-email-one-per-line = Jméno nebo e-mail, jeden na řádek
commands-committer-date-from-utc = Datum odevzdání od (UTC)
commands-committer-date-through-utc = Datum odevzdání (UTC)
commands-file-or-folder-path = Cesta k souboru nebo složce
commands-changes-containing = Změny obsahující
commands-added-or-removed-lines-matching-a = Přidané nebo odebrané řádky odpovídající regulárnímu výrazu
commands-added-or-removed-text = Přidaný nebo odebraný text
commands-content-search = Vyhledávání obsahu
commands-filter-commit-history = Filtrovat historii commitů
commands-search-the-selected-branches-across-their = Prohledá vybrané větve v celé jejich historii, zadáte-li jednoho autora na řádek, bude vyhledáno kterékoli z nich.
commands-save-filter = Uložit filtr…
commands-enter-at-least-one-history-filter = Před uložením zadejte alespoň jeden filtr historie.
commands-saved-filters = Uložené filtry…
commands-apply-filters = Použít filtry
commands-filter-name = Název filtru
commands-save-and-apply = Uložit a aplikovat
commands-save-history-filter = Filtr historie ukládání
commands-enter-a-filter-name-of-1 = Zadejte název filtru o délce 1 až 80 znaků.
commands-that-name-already-exists-choose-another = Tento název již existuje. Vyberte jiný název nebo odstraňte uložený filtr.
commands-saved-filter = Uložený filtr
commands-filters-are-saved-for-this-repository = Filtry jsou uloženy pro tento repozitář.
commands-saved-history-filters = Filtry uložené historie
commands-delete-saved-filter = Smazat uložený filtr
commands-apply-filter = Aplikovat filtr
commands-remote-details = Vzdálené detaily · { $name }
commands-reading-remote-destinations = Čtení vzdálených destinací…
commands-fetch = Stáhnout
commands-tracking-branches = Sledování větví
commands-no-local-branches-track-this-remote = Žádné místní pobočky nesledují tento vzdálený server.
commands-current = Aktuální
commands-tracks = sleduje
commands-missing-locally = Chybí lokálně
commands-edit-remote = Editovat vzdálený přístup
commands-fetch-url = URL
commands-name = Jméno
commands-push-url = Odeslat URL
commands-use-gits-configured-default = Použít Gitův nakonfigurovaný výchozí
commands-save = Uložit
commands-enter-a-fetch-url = Zadejte URL pro stažení
commands-remove = Odstranit { $name }?
commands-remove-2 = Odebrat
commands-the-remote-and-its-remote-tracking = Vzdálená větev a její vzdálené větve jsou z tohoto repozitáře odstraněny. Nic se na serveru nezmění.
commands-create-a-new-branch-from = Vytvoření nové větve z { $start }
commands-create-this-as-a-new-branch = Vytvořte tuto větev jako novou větev z vyžádané revize
commands-folder-for-the-worktree = Složka pro pracovní strom
commands-branch = Větev
commands-existing-branch-or-a-new-branch = existující větev, nebo nový název větve
commands-a-worktree-is-a-second-working = Pracovní strom je druhá pracovní složka pro ten samý repozitář s vlastní vybranou větou.
commands-create-worktree = Vytvořit pracovní strom
commands-checking-the-folder-and-branch = Kontrola adresáře a větve…
commands-worktree-already-exists = Worktree již existuje
commands-edit-details = Editovat podrobnosti
commands-open-worktree = Otevřít pracovní strom
commands-lock = Zablokovat
commands-lock-worktree = Zablokovat pracovní strom
commands-message-optional = Vaše zpráva (volitelné):
commands-checking-the-folder-and-its-git = Kontrola složky a jejího stavu v Git…
commands-review-worktree-removal = Zkontrolujte odstranění worktree
commands-could-not-check-worktree = Nelze ověřit pracovní strom

commands-this-worktree-is-locked-unlock-it =
    Tento pracovní strom je zablokovaný. Odblokujte jej z menu Worktrees před jeho odstraněním.

    { $path }

commands-worktree-is-locked = Worktree je zamčený

commands-the-worktree-folder-is-missing-only =
    Složka worktree chybí. Bude odstraněna pouze její zastaralá registrace.

    { $path }

commands-the-git-link-is-missing-the =
    Chybí odkaz na Git. Složka a soubory v ní budou zachované.

    { $path }

commands-unresolved-conflicts = { " " }· Nevyřešené konflikty

commands-staged-unstaged-untracked-deleting-these-changes =
    Připravené { $staged } · Nepřipravené { $unstaged } · Nesledované { $untracked }{ $conflicts }

    Smazání těchto změn vyžaduje zvláštní potvrzení Force Remove.

commands-no-staged-unstaged-or-untracked-changes = Žádné připravené, nepřipravené nebo nesledované změny. Složka a její soubory, včetně ignorovaných souborů, budou smazány.
commands-remove-registration = Odstranit registraci
commands-remove-worktree = Odebrat pracovní strom
commands-remove-worktree-2 = Odebrat pracovní strom?

commands-the-branch-will-be-kept =
    { $intro }

    Větev bude zachována.

commands-also-delete-the-branch = Také smazat větev { $branch }
commands-also-delete-from-the-remote = Také smazat { $upstream } z dálkového ovladače
commands-save-or-discard-open-editor-changes = Uložte nebo zanesete změny otevřeného redaktoru v pracovním stromu před jeho odstraněním.

commands-local-branch-will-also-be-deleted =
    { "" }

    Místní pobočka { $branch } bude také smazána.

commands-remote-branch-will-also-be-deleted = { " " }Vzdálená pobočka { $remote_branch } bude také smazána.

commands-this-worktree-has-local-changes-force =
    Tento pracovní strom obsahuje lokální změny. Silné odstranění trvale smazá složku a všechny soubory na:

    { $path }

    Připravené změny, nepřipravené změny, nesledované soubory a ignorované soubory v této složce budou ztraceny. Commitněte nebo zarezervujte cokoliv, co chcete zachovat, než budete pokračovat.{ $branches }

commands-force-remove = Silné odstranění
commands-force-remove-worktree = Silně odebrat pracovní strom?
commands-path = Cesta
commands-remote-url = Vzdálená adresa URL
commands-reading-revisions-and-working-tree = Čtení revizí a pracovní strom…
commands-initialize-gitflow = Inicializovat Gitflow
commands-update-gitflow-config = Aktualizace konfigurace Gitflow
commands-main-master = Main/Master
commands-develop = Rozvíjet
commands-feature-prefix = Předpona funkce
commands-release-prefix = Předpona verze
commands-hotfix-prefix = Prefix opravy hotfix
commands-version-tag-prefix = Verze Tag prefix
commands-changing-these-prefixes-will-cause-any = Změna těchto prefixů způsobí, že Gitflow bude ignorovat všechny stávající větve s jinými prefixy.

commands-gitflow-name =
    { $kind ->
        [feature] Název funkce
        [release] Verze vydání
       *[hotfix] Verze hotfixu
    }

commands-gitflow-start =
    { $kind ->
        [feature] Spustit funkci
        [release] Spustit verzi
       *[hotfix] Spustit hotfix
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] Finish Feature· { $name }
        [release] Finish Release· { $name }
       *[hotfix] Finish Hotfix· { $name }
    }

commands-delete-branch = Smazat větev
commands-tag-message = Zpráva pro tag
commands-tag-message-2 = Zpráva pro tag
commands-review-finish = Dokončit revizi
commands-gitflow-finish-unavailable = Dokončení Gitflow není k dispozici
commands-review-gitflow-finish = Gitflow dokončení revize· { $name }

commands-source =
    Zdroj· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    Dříve sloučen do { $branch }

commands-merge-into =
    { "" }

    Sloučit se do { $branch }
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] Dokončit funkci
        [release] Dokončit vydání
       *[hotfix] Dokončit hotfix
    }

commands-reuse-tag-at =
    { "" }
    Znovu použít značku { $tag } na { $existing }

commands-create-annotated-tag-on-the-merge =
    { "" }
    Vytvořte anotovaný tag { $tag } na výsledek sloučení.

commands-delete-the-source-branch-after-the =
    { "" }

    Po úspěšném sloučení smažte zdrojovou větev.

commands-keep-the-source-branch =
    { "" }

    Ponechte si zdrojovou větev.

commands-optimize-local-git-data-rebuild-the = Optimalizujte místní data systému Git, přestavte graf revizí nebo vyčistěte zastaralé větve vzdáleného sledování.
commands-run-garbage-collection = Spusťte sběr odpadků
commands-run-git-garbage-collection = Spustit Git garbage collection?
commands-git-may-remove-unreachable-objects-according = Git může odstranit nedostupné objekty podle nastaveného expirace. Názevové větve, značky a položky stashu zůstávají dostupné.
commands-run-maintenance = Spustit údržbu
commands-write-commit-graph = Zapsat commit graf
commands-fetch-and-prune-remotes = Stáhnout a vyčistit vzdálené
commands-add-a-remote-before-fetching-history = Přidejte vzdálený před načtením historie.
commands-fetch-500-more-commits = Stáhnout dalších 500 commitů
commands-fetch-all-history = Stáhnout celou historii
commands-download-filtered-objects = Stáhnout filtrované objekty
commands-this-repository-already-has-complete-history = Tento repozitář již má kompletní historii.
commands-choose-how-much-to-download-full = Vyberte, kolik stáhnout. Celou historii nebo filtrované objekty mohou být velké.
commands-no-discarded-changes-to-recover = Žádné zahozené změny k obnovení.
commands-backup = Zálohování
commands-recover-discarded-changes = Obnovení zahodených změn
commands-restores-the-files-and-staging-from = Obnovuje soubory a připravené soubory z tohoto zálohy. Pokud se vaše aktuální změny překrývají, Git může obnovu odmítnout nebo hlásit konflikty.
commands-restore = Obnovit
commands-after = Po
commands-before = Před
commands-compare = Porovnat
commands-compare-two-versions-of-a-series = Porovnává dvě verze řady commitů, například před a po rebase.
commands-no-commits-to-compare = Žádné commity k porovnání.
commands-compare-commit-ranges-2 = Porovnat rozmezí commitů: { $before } → { $after }
commands-search-the-last-200-entries = Prohledat posledních 200 záznamů
commands-pattern-for-example-psd-or-assets = Vzor (např. *.psd nebo assets/**)
commands-track = Sledovat
commands-track-with-git-lfs = Sledování s Git LFS
commands-checking-the-local-cache = Kontrola místní mezipaměti…
commands-git-lfs-cache = Cache Git LFS
commands-git-lfs-found-no-cached-objects = Git LFS nenašel žádné cache objekty pro údržbu.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
        [one] Git LFS našel { $count } cacheovaný objekt celkem velikosti { $size }.
        [few] Nalezeno { $count } cachelovaných objektů Git LFS celkově o velikosti { $size }.
       *[other] Nalezeno { $count } cachelovaných objektů celkově o velikosti { $size }.
    }
    Starší revize mohou vyžadovat opětovné stáhnutí těchto souborů.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } nemá žádný Git LFS batch endpoint pro ověření těchto záloh. Cache lze zkontrolovat zde.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    Před vyčištěním cache Git LFS ověří, že každý kandidát je zálohován na { $remote }. Pokud ověření selže, údržba se zastaví.

commands-review-git-lfs-cache-cleanup-2 = Přezkoumat Git LFS vyčištění mezipaměti
commands-verify-and-prune = Ověřit a odstranit
commands-more-actions = Více akcí
commands-reset-to-this-commit = Resetovat { $branch } na tento commit
commands-soft-keep-all-changes = Soft - zachovat všechny změny
commands-mixed-keep-working-copy-but-reset = Smíšené - ponechat pracovní kopii, ale resetovat index
commands-hard-discard-all-changes = Hard - zahodit všechny změny
commands-reset-to-this-commit-2 = Resetovat { $branch } na tento commit?
commands-hard-reset-throws-away-all-uncommitted = Tvrdý reset zahodí všechny změny nezahrnuté do commitu. Akce Zpět může vrátit větev na původní místo, ale nedokáže obnovit zahozené změny.
commands-reset-hard = Tvrdý reset
commands-fast-forward-to = Rychlý posun vpřed { $branch } až { $to }
commands-merge-into-2 = Sloučit { $branch } do { $into }
commands-rebase-onto = Rebase { $branch } na { $onto }
commands-push-2 = Odeslat { $branch }
commands-move-to-without-a-merge-commit = Přesun { $branch } na { $to } bez commitu sloučení.
commands-merge-into-git-fast-forwards-when = Sloučit { $branch } do { $into }. Git rychle vpřed, pokud je to možné.
commands-replay-s-commits-on-top-of = Přehrát { $branch }'s commits na vrcholu { $onto }.
commands-send-to-its-configured-push-destination = Odeslat { $branch } na jeho nakonfigurovaném cíli push.
commands-runs-in = { " " }Běží v { $worktree }.
commands-checks-out-in-this-worktree = { " " }Připravuje { $branch } v tomto pracovním stromu.
commands-updates-the-current-worktree = { " " }Aktualizuje aktuální pracovní strom.
commands-one-of-the-selected-refs-is = Jeden z vybraných referenčních zdrojů již není k dispozici.
commands-one-of-the-selected-branches-changed = Jedna z vybraných větví se změnila. Zkontrolujte aktuální větve a zkuste to znovu.
commands-check-out-or-first-to-merge = Nejdříve check out { $target } nebo { $source } pro sloučení nebo rebase.
commands-start-a-pull-request-from-into = Zahájení pull requestu z { $source } do { $into }
commands-open-the-pull-request-form-with = Otevřete formulář pro žádost o sloučení s vybranými větvemi.
commands-branch-actions-2 = Akce větve…
commands-checkout-2 = Přepnout na { $name }
commands-open-worktree-for = Otevřít worktree pro { $name }
commands-squash-merge-into = Squash sloučení { $branch } do { $into }
commands-interactive-rebase-onto = Interaktivní Rebase { $branch } na { $onto }
commands-push-3 = Odeslat { $name }
commands-compare-with-upstream-2 = Srovnejte s předchozím · { $upstream }
commands-pull-fast-forward-only = Pull { $name } (pouze rychlý posun vpřed)
commands-start-a-pull-request-from = Zahájení pull requestu z { $name }
commands-the-hosting-service = Hostingová služba
commands-view-pull-request-on = Zobrazit pull request #{ $number } na { $host }
commands-copy-link-for-pull-request = Zkopírovat odkaz pro pull request #{ $number }
commands-explain-branch-changes-preview = Vysvětlit změny větve pomocí AI (náhled)
commands-set-upstream-now-deleted = Nastavit proti proudu (nyní { $upstream }, smazáno)
commands-set-upstream-now = Nastavit proti proudu (nyní { $upstream })
commands-create-worktree-from = Vytvořit worktree z { $name }
commands-rename-commit = Přesměrovat commit
commands-create-tag-here = Vytvořit tag zde
commands-remove-worktree-and-delete = Odebrat pracovní strom a smazat { $name }…
commands-delete = Smazat { $name }
commands-delete-2 = Smazat { $n }?
commands-delete-3 = Smazat
commands-the-branch-label-is-removed-you = Popisek větve je odstraněn. Můžete to vrátit zpět pomocí Zpět.
commands-delete-and = Odstranit { $branch } i { $upstream }…
commands-delete-and-2 = Smazat { $branch } a { $upstream }?
commands-the-local-branch-is-removed-undo = Místní větev je odstraněna ({ app-undo } ji obnoví) a { $upstream } je odstranění na vzdáleném serveru pro všechny.
commands-delete-both = Smazat obojí
commands-delete-from-the-remote = Smazat { $branch } z dálkového ovladače?
commands-this-removes-the-branch-on-the = Tímto se odstraní větev na vzdáleném serveru pro všechny.
commands-hide-in-the-graph = Skrýt v grafu
commands-show-in-the-graph = Zobrazit v grafu
commands-solo = Solo
commands-stop-soloing-this-branch = Přestaňte sólovat tuto větev
commands-pin-to-left = Připnout doleva
commands-unpin-from-left = Odpojit z Izquierda
commands-stop-soloing-all-branches = Přestaňte sólovat všechny větve
commands-copy-branch-name = Zkopírovat název pobočky
commands-copy-commit-sha = Kopírovat commit sha
commands-copy-link-to-branch = Zkopírovat odkaz na pobočku
commands-checkout-the-commit-at = Checkout commitu v { $name }
commands-stop-solo = Zastavit Solo
commands-show-annotation = Zobrazit anotaci
commands-this-tag-has-no-annotation = Tato značka nemá anotaci.
commands-push-to-remote = Zatlačte { $name } na dálkové ovládání
commands-delete-from-remote = Smazat { $name } z vzdáleného úložiště
commands-delete-from = Smazat { $tag } z { $remote }?
commands-delete-remote-tag = Odstranit vzdálenou značku
commands-this-deletes-the-tag-on-the = Toto smazá tag na vzdáleném pro všechny. Tvůj lokální tag zůstává.
commands-delete-locally = Odstranit { $name } lokálně
commands-copy-tag-name = Kopírovat název tagu
commands-copy-link-to-this-tag = Zkopírovat odkaz na tento štítek
commands-cherry-pick-commit = Použít vybraný commit
commands-revert-commit = Vrátit změny commitu
commands-relative-to-parent = Vztah k rodičovské { $number }: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } vztažený k rodičovskému { $number }?
commands-cherry-pick-merge-against-parent = Použijte změny sloučení ve srovnání s nadřazeným { $number } ({ $parent }).
commands-revert-merge-against-parent = Zrušit změny sloučení oproti rodičovské { $number } ({ $parent }).
commands-cherry-pick = Cherry Pick
commands-revert = Revert
commands-bisect = Bisect
commands-mark-this-commit-good = Označit tento commit jako dobrý
commands-mark-this-commit-bad = Označit tento commit jako špatný
commands-skip-this-commit = Přeskočit tento commit
commands-start-bisect-here-bad = Začněte zde (špatně)
commands-known-good-commit-branch-or-tag = Známý-dobrý commit, větev nebo značka
commands-start-bisect = Začít bisect

commands-squash-commits =
    { $count ->
        [one] Kombinovat { $count } commit
        [few] Squash { $count } commity
       *[other] Squash { $count } commitů
    }

commands-cherry-pick-commits =
    { $count ->
        [one] Aplikovat změny z { $count } commitu
        [few] Cherry pick { $count } commity
       *[other] Cherry pick { $count } commitů
    }

commands-checkout-branch = Přepnout na větev
commands-checkout-this-commit-detached-head = Přepnout na tento commit (detached HEAD)
commands-this-commit = Tento commit
commands-create-worktree-from-2 = Vytvořit worktree z
commands-create-annotated-tag-here = Vytvořit anotovaný tag zde
commands-copy-commit-message = Kopírovat zprávu commitu
commands-copy-link-to-this-commit = Kopírovat odkaz na tento commit
commands-create-fixup-commit-for-this-commit = Vytvořit fixup commit pro tuto revizi
commands-commit-the-currently-staged-changes-as = Commituje aktuálně připravené změny jako fixup pro „{ $summary }“?
commands-create-fixup = Vytvořit Fixup
commands-create-fixup-commit = Vytvořit fixup commit
commands-rebase-onto-this-commit = Rebase { $branch } na tento commit
commands-edit-commit-history = Upravit historii commitů
commands-create-patch-from-commit = Vytvoření záplaty z commitu
commands-share-a-private-patch = Sdílet soukromý patch
commands-push-and-start-a-pull-request = Odeslat { $branch } a zahájit žádost o sloučení.
commands-compare-commit-against-working-directory = Porovnání commitu s pracovním adresářem
commands-copy-branch-name-2 = Zkopírovat název pobočky: { $name }
commands-pin-to-left-2 = Připnout doleva: { $name }
commands-unpin-from-left-2 = Odšroubovat { $name } zleva
commands-solo-2 = Solo: { $name }
commands-select-a-commit-on-the-checked = Vyberte revizi na vyžádané větvi

commands-interactive-rebase-children-of =
    { $count ->
        [one] Interaktivní Rebase { $count } dítě z { $sha }
        [few] Interaktivní Rebase { $count } děti z { $sha }
       *[other] Interaktivní Rebase { $count } dětí z { $sha }
    }

commands-interactive-rebase-from-here = Interactive Rebase { $branch } odtud

commands-recompose-commits-with-ai =
    { $count ->
        [one] Rekomponovat { $count } commit zde s AI
        [few] Rekomponovat { $count } commitů zde s AI
       *[other] Rekomponujte { $count } commitů zde pomocí AI.
    }

commands-squash-into-the-commit-below = Skušovat do commitu níže
commands-drop-commit = Odstranit commit
commands-move-commit-up = Přesunout commit nahoru
commands-move-commit-down = Přesunout commit dolů
commands-apply-stash = Aplikovat Stash
commands-create-branch-from-stash-2 = Vytvořte větev z odloženého…
commands-edit-stash-message = Upravit stash zprávu
commands-stash-message = Stash zpráva
commands-delete-stash = Odstranit Stash
commands-delete-this-stash = Smazat tento stash?
commands-copy-stash-sha = Kopírovat sha stashu
commands-apply-stashed-file = Aplikovat stashed soubor
commands-restore-file-from-this-commit = Obnovit soubor z tohoto commitu
commands-replace-in-the-working-folder-with = Nahraďte { $file } v pracovní složce jeho verzí z { $sha }?Jeho aktuální změny jsou uchovávány jako záloha, kterou můžete obnovit z Akce.
commands-restore-this-file = Obnovit tento soubor?
commands-unstage = Zrušit přípravu
commands-stage = Připravit
commands-stash-file = Stashovat soubor
commands-discard-changes = Zahodit změny
commands-discard-unstaged-changes-to-the-rename = Odmítnutí nepřipravených změn pro { $file }? Přesun zůstane připravený. Tato akce lze zrušit.
commands-discard-all-changes-to-you-can = Zahodit všechny změny na { $file }? Můžete to vrátit zpět.
commands-discard = Zahodit
commands-discard-changes-2 = Zahodit změny?
commands-ignore-this-file = Ignorovat tento soubor
commands-ignore-all-files-in = Ignorovat všechny soubory v "{ $folder }"
commands-ignore-all-files-with-extension = Ignorovat všechny soubory s příponou { $extension }
commands-ignore = Ignorovat
commands-ignore-and-stop-tracking = Ignorovat a zastavit sledování
commands-track-files-with-git-lfs = Sledování { $extension } souborů pomocí systému Git LFS
commands-create-patch-from-file-changes = Vytvoření záplaty ze změn souboru
commands-delete-file = Smazat soubor
commands-delete-file-2 = Smazat soubor
commands-delete-this-file = Smazat tento soubor?
commands-permanently-delete-from-the-working-directory = Trvale smazat { $file } z pracovního adresáře? Nepřipravený nebo nesledovaný obsah bude ztracen. Připravené změny zůstanou zachovány.
commands-lock-file = Zamknout soubor
commands-unlock-file = Odemknout soubor
commands-track-this-extension-and-require-a = Sledujte tuto rozšíření a vyžadujte zámek.
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Otevřít v nástroji Externí rozdíly
commands-open-in-external-merge-tool = Otevřít v nástroji pro externí sloučení
commands-copy-file-path = Kopírovat cestu k souboru

commands-stage-files =
    { $count ->
        [one] Připravit { $count } soubor
        [few] Připravit { $count } soubory
       *[other] Připravit { $count } souborů
    }

commands-unstage-files =
    { $count ->
        [one] Odstaged { $count } soubor
        [few] Odstaged { $count } soubory
       *[other] Odstaged { $count } souborů
    }

commands-stash-files =
    { $count ->
        [one] Stashovat { $count } soubor
        [few] Odložit { $count } soubory
       *[other] Odložit { $count } souborů
    }

commands-discard-changes-to-files =
    { $count ->
        [one] Zahodit změny v { $count } souboru
        [few] Zahodit změny ve { $count } souborech
       *[other] Zahodit změny { $count } souborů
    }

commands-discard-all-changes-to-files =
    { $count ->
        [one] Odmítnutí všech změn pro { $count } soubor? Tato akce lze zrušit.
        [few] Odmítnutí všech změn pro { $count } soubory? Tato akce lze zrušit.
       *[other] Odmítnutí všech změn pro { $count } souborů? Tato akce lze zrušit.
    }

commands-delete-files =
    { $count ->
        [one] Smazat { $count } soubor
        [few] Smazat { $count } soubory
       *[other] Smazat { $count } souborů
    }

commands-delete-these-files = Smazat tyto soubory?

commands-permanently-delete-files =
    { $count ->
        [one] Trvale smazat { $count } soubor z pracovního adresáře?
        [few] Trvale smazat { $count } soubory z pracovního adresáře?
       *[other] Trvale smazat { $count } souborů z pracovního adresáře?
    }

commands-delete-files-2 = Smazat soubory
commands-copy-file-paths = Kopírování cest k souborům
commands-copy-file-contents-to-clipboard = Kopírování obsahu souboru do schránky
commands-open-in = Otevřít v { $editor }
commands-open-file-in-default-program = Otevření souboru ve výchozím programu
commands-file-history-2 = Historie souborů
commands-containing-folder-history = Obsahující historii složek
commands-repo-actions = Akce úložiště
commands-navigation = Navigace
commands-command-palette = Paleta příkazů
commands-ui = UI
commands-fetch-all = Stáhnout vše
commands-pull = Stáhnout a sloučit
commands-push = Odeslat
commands-create-branch = Vytvořit větev
commands-checkout = Přepnout
commands-switch-branch = Přepnout větev
commands-branch-actions = Akce větve
commands-merge-rebase-fast-forward-compare-branches = merge rebase rychlý posun vpřed porovnat větve drag drop
commands-create-tag = Vytvořit značku
commands-stash = Odložit
commands-stash-and-keep-staged-changes = Odložit změny a ponechat připravené změny
commands-stash-untracked-files-only = Odložit jen nesledované soubory
commands-pop-stash = Stash pop
commands-stage-all-changes = Připravit vše
commands-unstage-all-changes = Zrušit přípravu všech
commands-discard-all-changes = Zahodit všechny změny
commands-reset-hard-all = reset hard obnovit vše
commands-undo = Zpět
commands-redo = Znovu
commands-focus-commit-message = Zaměřit na zprávu o commitu
commands-view-working-directory-changes-wip = Zobrazit změny pracovního adresáře wip
commands-search-commits = Hledat commity
commands-review-commit-ai-context = Zkontrolovat Commit AI Context
commands-file-history = Historie souborů
commands-history = Historie
commands-blame = Blame
commands-open-repo-in-vs-code = Otevřete repozitář ve VS Code
commands-command-line-console = Konzola příkazového řádku
commands-open-external-terminal = Otevřete externí terminál
commands-folder-explorer-finder = Průzkumník složek Finder
commands-open-in-file-manager = Otevřít ve Správci souborů
commands-open-in-external-diff-merge-tool = Otevřít v externím nástroji pro rozdíly/sloučení
commands-configure-gitflow = Konfigurace Gitflow
commands-configure-lfs = Konfigurace lfs
commands-initialize-lfs-on-this-repo = Inicializovat LFS na tomto repozitáři
commands-prune-lfs-storage = Prune lfs skladování
commands-review-git-lfs-cache-cleanup = Recenze Git LFS Cache Cleanup
commands-configure-commit-signing = Konfigurace podpisu commitu
commands-gpg-ssh-accounts-identity = gpg ssh identity účtů
commands-add-remote = Přidat vzdálený repozitář
commands-set-upstream = Nastavit proti proudu
commands-add-a-new-worktree = Přidat nový pracovní strom
commands-add-submodule = Přidat submodul
commands-compare-commit-ranges = Porovnat rozmezí commitů
commands-repository-maintenance = Údržba repozitáře
commands-go-to-head = Přejít na HEAD
commands-go-to-line = Přejít na Line
commands-next-change = Další změna
commands-previous-change = Předchozí změna
commands-fetch-more-repository-history = Stáhnout více historie repozitáře
commands-recover-commits-from-reflog = Obnovit commity z reflogu
commands-clean-up-local-branches = Vyčistěte místní pobočky
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello připojit
commands-integrations = Integrace
commands-sparse-checkout = Sparse Checkout
commands-new-tab = Nová karta
commands-close-tab = Zavřít kartu
commands-reopen-closed-tab = Znovu otevřít zavřený panel
commands-open-tabs-list = Seznam otevřených panelů
commands-jump-to-the-next-open-tab = Přechod na další otevřenou kartu
commands-jump-to-the-previous-open-tab = Přechod na předchozí otevřenou kartu
commands-move-tab-left = Přesunout kartu doleva
commands-reorder-rearrange = Přesunout
commands-move-tab-right = Přesunout kartu doprava
commands-select-tab-1 = Vybrat kartu 1
commands-select-tab-2 = Vybrat kartu 2
commands-select-tab-3 = Vybrat kartu 3
commands-select-tab-4 = Vybrat kartu 4
commands-select-tab-5 = Vybrat kartu 5
commands-select-tab-6 = Vybrat kartu 6
commands-select-tab-7 = Vyberte kartu 7
commands-select-tab-8 = Vyberte kartu 8
commands-select-tab-9 = Vyberte kartu 9
commands-open-repo = Otevřít repozitář
commands-search-for-a-repository-to-open = Vyhledejte repozitář k otevření
commands-clone-repo = Klonovat repozitář
commands-init-repo = Vytvořit repozitář
commands-initialize-create = inicialize create
commands-open-workspaces = Otevřené pracovní prostory
commands-manage-workspaces = Správa pracovních prostorů
commands-workspace-group-repositories-create-delete-expor = Pracovní stromy group repositories vytvořit mazat export
commands-open-repo-management = Správa otevřených repozitářů
commands-repositories-favorites-recent-fetch-all-pull = Repozitáře oblíbené nedávné stáhnout všechny stáhnout
commands-open-favorite-repo-1 = Otevřete oblíbený repozitář 1
commands-open-favorite-repo-2 = Otevřít oblíbený repozitář 2
commands-open-favorite-repo-3 = Otevřete oblíbený repozitář 3
commands-open-favorite-repo-4 = Otevřete oblíbený repozitář 4
commands-open-favorite-repo-5 = Otevřete oblíbený repozitář 5
commands-open-favorite-repo-6 = Otevřete oblíbený repozitář 6
commands-open-favorite-repo-7 = Otevřete oblíbený repozitář 7
commands-open-favorite-repo-8 = Otevřete oblíbený repozitář 8
commands-open-favorite-repo-9 = Otevřete oblíbený repozitář 9
commands-toggle-command-palette = Přepnout paletu příkazů
commands-toggle-left-panel = Přepnout levý panel
commands-toggle-commit-details-panel = Přepnout panel detailů commitu
commands-in-app-terminal-command-line-console = Konzola příkazového řádku v aplikaci
commands-toggle-terminal-panel = Přepnout panel terminálu
commands-new-terminal-tab = Nová karta Terminál
commands-close-terminal-tab = Zavřít kartu Terminál
commands-next-terminal-tab = Další karta Terminál
commands-previous-terminal-tab = Předchozí karta Terminál
commands-select-terminal-tab-1 = Vyberte kartu Terminál 1
commands-select-terminal-tab-2 = Vyberte kartu Terminál 2
commands-select-terminal-tab-3 = Vyberte kartu Terminál 3
commands-select-terminal-tab-4 = Vyberte kartu Terminál 4
commands-select-terminal-tab-5 = Vyberte kartu Terminál 5
commands-select-terminal-tab-6 = Vyberte kartu Terminál 6
commands-select-terminal-tab-7 = Vyberte kartu Terminál 7
commands-select-terminal-tab-8 = Vyberte kartu Terminál 8
commands-select-terminal-tab-9 = Vyberte kartu Terminál 9
commands-increase-zoom = Zvýšit zoom
commands-decrease-zoom = Snížit zoom
commands-reset-zoom = Obnovit zoom
commands-toggle-toolbar-labels = Přepnout štítky panelu nástrojů
commands-toggle-menus-in-title-bar = Přepínání nabídek v záhlaví
commands-switch-theme = Přepnout téma
commands-switch-to-profile = Přepnout na profil
commands-keyboard-shortcuts = Klávesové zkratky
commands-preferences-options = Možnosti předvoleb
commands-settings = Nastavení
commands-activity-log = Protokol o aktivitě
commands-logs = Logy
commands-filter-the-left-panel = Filtrování levého panelu
commands-toggle-full-screen = Přepnout na celou obrazovku
commands-global = Globální
commands-repository = Repozitář
commands-terminal = Terminál
commands-open-a-repository-first = Nejprve otevřete repozitář
commands-open-a-files-changes-first = Nejprve otevřít změny souboru
commands-external-comparison-of-saved-commits-ranges = Externí porovnání uložených commitů, rozsahů a stashů není k dispozici. Použij in-app diff pro tuto volbu.
commands-there-is-no-favorite-repository = Neexistuje žádný oblíbený repozitář { $number }.
commands-editor-ide = { $group } editor vývojové prostředí IDE
commands-open-repo-in = Otevřít repozitář v { $name }
commands-local-branch = Místní pobočka
commands-remote-branch = Vzdálená pobočka
commands-tag = Štítek
commands-current-choice = aktuální
commands-workspace = Pracovní prostor

commands-workspace-repositories =
    { $count ->
        [one] { $count } repozitář
        [few] { $count } repozitáře
       *[other] { $count } repozitářů
    }

commands-local = Místní
commands-remote = Vzdálené
commands-branches = Větve
commands-tags = Štítky
commands-files = Soubory
commands-search-for-commands-and-actions-e = Hledat příkazy a akce (např. Otevřít repozitář)
commands-search-for-a-branch-to-checkout = Vyhledejte pobočku k pokladně
commands-choose-the-source-branch = Vyberte zdrojovou větev
commands-choose-the-target-branch-or-tag = Vyberte cílovou větev nebo značku
commands-search-for-a-file-to-view = Hledej soubor pro zobrazení jeho historie / blame
commands-search-for-a-file-to-view-2 = Hledej soubor pro zobrazení, kdo co udělal (tj. jeho blame)
commands-search-for-a-theme-to-switch = Vyhledejte motiv, na který chcete přepnout
commands-search-for-a-profile-to-switch = Vyhledejte profil, na který chcete přepnout
commands-search-for-a-workspace-to-open = Vyhledejte pracovní prostor, který chcete otevřít
commands-loading-files = Načítání souborů…
commands-no-matches = Nebyly nalezeny žádné shody
commands-filter-shortcuts-f = Filtrování zkratek ({ $menu } + F)
commands-preview-default-for = Výchozí náhled pro { $command }
commands-reset = Resetovat
commands-press-keys = Stisknout klávesy…
commands-click-then-press-the-new-keys = Klikněte a stiskněte nové klávesy (Esc zruší, Backspace odstraní)
commands-same-scope-conflict = Konflikt stejného rozsahu
commands-context-overlap = Překrývání kontextu
commands-available-throughout-gitcraft-including-its-text = K dispozici v celém GitCraft, včetně jeho textových polí.
commands-available-throughout-gitcraft-when-a-text = K dispozici v celém GitCraft, když textové pole nemá fokus.
commands-requires-an-open-repository-editor-shortcuts = Vyžaduje otevřený repozitář. zkratky editoru mají přednost, pokud je panel zodpovídá klávesu.
commands-controls-the-built-in-terminal-for = Ovládá vestavěný terminál pro aktivní repozitář.

commands-also-assigned-to =
    { $scope }
    { $hint }

    Také přiřazeno k
    { $others }

commands-no-shortcut = Žádná zkratka
commands-default = Výchozí · { $shortcut }
commands-restore-default = Obnovit výchozí
commands-cancel = Zrušit
commands-default-also-assigned-to = Výchozí také přiřazeno k { $overlaps }
commands-built-in = Vestavěný
commands-select-a-graph-row = Výběr řádku grafu
commands-stage-or-unstage-the-file-in = Připravit nebo odipravit soubor v diffu
commands-save-file-edits = Uložení úprav souboru
commands-custom-shortcuts-need-ctrl-alt-or = Vlastní zkratky vyžadují klávesy Ctrl, Alt nebo modifikátor platformy (nebo klávesu F).
commands-arrow-keys-or-j-k = ↑ / ↓ nebo J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = Výběr prvního nebo posledního načteného řádku grafu
commands-clear-the-graph-selection-or-close = Vyčistit výběr grafu nebo zavřít aktivní zobrazení
commands-commit-from-the-summary-or-description = Commit z shrnutí nebo popisu

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    Změny, které budou aplikovány na { $file } (+ obnoví řádek, - odstraní řádek)

    { $changes }

commands-discard-preview-limited = Náhled zkrácen. Akce zahrnuje celý výběr.
commands-select-the-line-in-the-file-editor = Vyberte řádek v editoru souborů, pak další
commands-insert-a-line-below-or-above-in-the = Vložení řádku pod nebo nad v editoru souborů
commands-indent-or-outdent-lines-in-the-file = Odsazení nebo odsazení řádků v editoru souborů
commands-expand-or-shrink-the-selection-in-the = Rozšíření nebo zmenšení výběru v editoru souborů

commands-discard-inverse-with-mode =
    Zahození těchto řádků v { $file } také vrátí následující změnu režimu souboru.
    { $mode }

    Řádky k obnovení (+) nebo odstranění (-)
    { $changes }
