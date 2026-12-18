commands-select-a-commit-before-creating-a = Selectează un Commit înainte de a crea un tag.
commands-git-signs-all-tags = Git semnează toate etichetele
commands-git-signs-annotated-tags = Git semnează etichete adnotate
commands-git-tag-signing-is-off = Semnarea etichetelor Git este dezactivată
commands-gits-default-key = Cheia implicită a Git

commands-commit-signing-on-open =
    Commit { $sha }
    { $summary }

    Semnare pe deschis · { $signing }

commands-the-local-branch-is-no-longer = Sucursala locală { $name } nu mai este disponibilă.
commands-has-no-upstream-branch-configured = { $name } nu are o ramură upstream configurată.
commands-the-upstream-is-missing-locally-fetch = { $upstream } upstream-ul este absent local. Fetch-e remotul sau actualizează upstream-ul ramurii.
commands-unresolved-gitlink-conflict = Conflict nerezolvat gitlink
commands-no-checkout = Fără checkout
commands-checkout-has-local-changes = Checkout are modificări locale
commands-checkout-is-clean = Checkout este curat
commands-checkout-status-unavailable = Status checkout indisponibil

commands-path-configured-url-recorded-in-parent =
    Calea { $file }
    URL configurat { $url }

    Înregistrat în HEAD-ul părinte { $recorded }
    Staged în indexul părinte { $staged }
    Checkoutat { $checked_out }
    { $status }

commands-submodule-details = Detalii despre submodul
commands-leave-empty-to-inspect-only = Lasă necompletat pentru a inspecta doar
commands-new-remote-url = Nou URL la distanță
commands-close = Închide
commands-review-url-change = Revizuirea modificării URL-ului
commands-git-will-also-synchronize-the-remote = Git va sincroniza și URL-ul la distanță pentru acest submodul înregistrat.
commands-git-will-use-the-new-url = Git va folosi noul URL data viitoare când submodulul va fi inițializat.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Curent
    { $url }

    Nou
    { $new_url }

    { $sync }
    Revizia înregistrată și fișierele de lucru rămân așa cum sunt.

commands-review-submodule-url-change = Revizuirea modificării URL-ului submodulului
commands-update-url = Actualizează adresa URL
commands-copied-to-clipboard = Copiat în clipboard

commands-name-already-exists =
    { $kind ->
        [branch] Sucursala { $name } există deja.
       *[tag] Eticheta { $name } există deja.
    }

commands-create-branch-2 = Creează o ramură
commands-create-branch-here = Creează sucursală aici
commands-branch-name = Numele ramurii
commands-create-annotated-tag = Creează etichetă anotată
commands-create-tag-2 = Creează etichetă
commands-reading-the-target-commit-and-tag = Citirea setărilor de semnătură a commit-ului țintă și a tag-ului…
commands-annotation-message = Mesaj de adnotare
commands-annotation-message-optional = Mesaj de adnotare (opțional)
commands-tag-name = Nume etichetă
commands-enter-an-annotation-message = Introduceţi un mesaj de adnotare.
commands-new-branch-name = Nume nou de sucursală
commands-rename = Redenumiți { $name }
commands-rename-2 = Redenumește
commands-create-branch-from-stash = Creează ramură din stash
commands-stash-changes-and-keep-staged = Creează un stash și păstrează modificările pregătite
commands-stash-untracked-files-only-2 = Salvează în stash doar fișierele neurmărite
commands-stash-changes = Stash modificări
commands-stash-title-optional = Titlu stash (opțional)
commands-set-an-upstream-branch-before-pulling = Setați o ramură în amonte înainte de tragere.
commands-choose-the-remote-branch-this-local = Alege ramura remotă de la care această ramură locală ar trebui să facă pull.
commands-choose-upstream = Alegeți în amonte
commands-set-an-upstream-branch = Setează o ramură upstream?
commands-compare-with-upstream = Compară cu upstream
commands-reading-the-local-and-upstream-branch = Citirea sfaturilor locale și a branch-urilor ascendente…
commands-fetch-a-remote-to-list-its = Fetch-uiește un remote pentru a lista ramurile sale.
commands-stop-tracking = Opriți urmărirea
commands-remote-branch-2 = Sucursală la distanță
commands-choose-an-upstream-for = Alege un amonte pentru { $branch }.
commands-authors = Autori
commands-name-or-email-one-per-line = Nume sau email, unul pe linie
commands-committer-date-from-utc = Data de la care a fost făcută confirmarea (UTC)
commands-committer-date-through-utc = Data commitor (UTC)
commands-file-or-folder-path = Calea către fișier sau folder
commands-changes-containing = Schimbări conținând
commands-added-or-removed-lines-matching-a = Linii adăugate sau eliminate care se potrivesc cu o expresie regulată
commands-added-or-removed-text = Text adăugat sau eliminat
commands-content-search = Căutare de conținut
commands-filter-commit-history = Filtrează istoricul de commit-uri
commands-search-the-selected-branches-across-their = Caută ramurile selectate în întreaga lor istorie, introducând un autor pe linie pentru a potrivi oricare dintre ele.
commands-save-filter = Salvați filtrul…
commands-enter-at-least-one-history-filter = Introduceți cel puțin un filtru de istoric înainte de salvare.
commands-saved-filters = Filtre salvate…
commands-apply-filters = Aplicați filtre
commands-filter-name = Nume filtru
commands-save-and-apply = Salvați și aplicați
commands-save-history-filter = Filtru istorie salvare
commands-enter-a-filter-name-of-1 = Introduceţi un nume de filtru de la 1 la 80 de caractere.
commands-that-name-already-exists-choose-another = Acest nume există deja. Alegeți un alt nume sau eliminați filtrul salvat.
commands-saved-filter = Filtru salvat
commands-filters-are-saved-for-this-repository = Filtrele sunt salvate pentru acest depozit.
commands-saved-history-filters = Filtrele istoricului salvat
commands-delete-saved-filter = Şterge filtrul salvat
commands-apply-filter = Aplicați filtru
commands-remote-details = Detalii la distanță· { $name }
commands-reading-remote-destinations = Citește destinații îndepărtate…
commands-fetch = Fetch
commands-tracking-branches = Urmărirea sucursalelor
commands-no-local-branches-track-this-remote = Nu există ramuri locale care urmăresc acest remote.
commands-current = Curent
commands-tracks = Piste
commands-missing-locally = Lipsește la nivel local
commands-edit-remote = Edită Remote
commands-fetch-url = URL Fetch
commands-name = Numele
commands-push-url = URL Push
commands-use-gits-configured-default = Folosește configurația implicită a Git
commands-save = Salvează
commands-enter-a-fetch-url = Introdu un URL Fetch.
commands-remove = Eliminați { $name }?
commands-remove-2 = Elimină
commands-the-remote-and-its-remote-tracking = Repozitoriul la distanță și ramurile sale de urmărire la distanță sunt eliminate din acest depozit, nimic de pe server nu se schimbă.
commands-create-a-new-branch-from = Crearea unei noi ramuri din { $start }
commands-create-this-as-a-new-branch = Creează aceasta ca o ramură nouă din commitul verificat
commands-folder-for-the-worktree = Director pentru worktree
commands-branch = Ramură
commands-existing-branch-or-a-new-branch = O ramură existentă sau un nume nou de ramură
commands-a-worktree-is-a-second-working = Un worktree este un al doilea folder de lucru pentru același Depozit, cu propria ramură selectată.
commands-create-worktree = Creează Worktree
commands-checking-the-folder-and-branch = Verificarea folderului și a ramurii…
commands-worktree-already-exists = Worktree-ul există deja
commands-edit-details = Editează detalii
commands-open-worktree = Deschide Worktree
commands-lock = Blocare
commands-lock-worktree = Blochează arbore de lucru
commands-message-optional = Mesaj (nu este obligatoriu):
commands-checking-the-folder-and-its-git = Verificarea folderului și a stării sale Git…
commands-review-worktree-removal = Revizuiește eliminarea worktree-ului
commands-could-not-check-worktree = Nu s-a putut verifica worktree-ul

commands-this-worktree-is-locked-unlock-it =
    Acest worktree este blocat. Dezblocează-l din meniul Worktrees înainte de a-l elimina.

    { $path }

commands-worktree-is-locked = Worktree-ul este blocat

commands-the-worktree-folder-is-missing-only =
    Folderul worktree este absent. Doar înregistrarea sa veche va fi eliminată.

    { $path }

commands-the-git-link-is-missing-the =
    Legătura Git lipsește. Folderul și fișierele sale vor fi păstrate.

    { $path }

commands-unresolved-conflicts = { " " }· Conflicte nerezolvate

commands-staged-unstaged-untracked-deleting-these-changes =
    Pregătite { $staged } · Nepregătite { $unstaged } · Neurmărite { $untracked }{ $conflicts }

    Ștergerea acestor modificări necesită o confirmare separată Force Remove.

commands-no-staged-unstaged-or-untracked-changes = Nu există modificări pregătite, nepregătite sau neînregistrate. Folderul și fișierele sale, inclusiv fișierele ignorate, vor fi șterse.
commands-remove-registration = Elimină Înregistrare
commands-remove-worktree = Eliminați Worktree
commands-remove-worktree-2 = Șterge worktree?

commands-the-branch-will-be-kept =
    { $intro }

    Ramura va fi păstrată.

commands-also-delete-the-branch = De asemenea, ștergeți ramura { $branch }
commands-also-delete-from-the-remote = Șterge și { $upstream } de pe remote.
commands-save-or-discard-open-editor-changes = Salvează sau aruncă în urmă modificările editorului deschis în worktree înainte de a-l elimina.

commands-local-branch-will-also-be-deleted =
    { "" }

    Sucursala locală { $branch } va fi, de asemenea, ștearsă.

commands-remote-branch-will-also-be-deleted = { " " }Sucursala la distanță { $remote_branch } va fi, de asemenea, ștearsă.

commands-this-worktree-has-local-changes-force =
    Acest worktree are modificări locale. Eliminarea forțată șterge permanent folderul și toate fișierele din:

    { $path }

    Modificările pregătite, modificările nepregătite, fișierele neînregistrate și fișierele ignorate din acest folder vor fi pierdute. Commit sau salvează orice dorești să păstrezi înainte de a continua.{ $branches }

commands-force-remove = Eliminare Forțată
commands-force-remove-worktree = Șterge forțat worktree?
commands-path = Cale
commands-remote-url = URL la distanță
commands-reading-revisions-and-working-tree = Citirea reviziilor și a arborelui de lucru…
commands-initialize-gitflow = Inițializează Gitflow
commands-update-gitflow-config = Actualizare Gitflow Config
commands-main-master = Main/Master
commands-develop = Dezvoltare
commands-feature-prefix = Prefixul de caracteristică
commands-release-prefix = Prefix release
commands-hotfix-prefix = Prefixul de remediere rapidă
commands-version-tag-prefix = Prefixul etichetei de versiune
commands-changing-these-prefixes-will-cause-any = Schimbarea acestor prefixe va face ca orice ramuri existente cu prefixe diferite să fie ignorate de Gitflow.

commands-gitflow-name =
    { $kind ->
        [feature] Numele caracteristicii
        [release] Versiunea de lansare
       *[hotfix] Versiune de remediere rapidă
    }

commands-gitflow-start =
    { $kind ->
        [feature] Începe Funcționalitate
        [release] Începe Lansare
       *[hotfix] Începe Hotfix
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] Finalizează Funcționalitate· { $name }
        [release] Finalizează Lansare· { $name }
       *[hotfix] Finalizează Hotfix· { $name }
    }

commands-delete-branch = Ștergeți o ramură
commands-tag-message = Mesaj tag
commands-tag-message-2 = Mesaj tag
commands-review-finish = Finalizează Revizuire
commands-gitflow-finish-unavailable = Terminare Gitflow indisponibilă
commands-review-gitflow-finish = Revizuirea Gitflow finish · { $name }

commands-source =
    Sursa· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    Anterior fuzionat în { $branch }

commands-merge-into =
    { "" }

    Fuzionează în { $branch }
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] Finalizează Funcționalitate
        [release] Finalizează Lansare
       *[hotfix] Finalizează Hotfix
    }

commands-reuse-tag-at =
    { "" }
    Reutilizați eticheta { $tag } la { $existing }

commands-create-annotated-tag-on-the-merge =
    { "" }
    Creează un tag anotat { $tag } pe rezultatul merge-ului.

commands-delete-the-source-branch-after-the =
    { "" }

    Ștergeți ramura sursă după ce fuziunile au reușit.

commands-keep-the-source-branch =
    { "" }

    Păstrați ramura sursă.

commands-optimize-local-git-data-rebuild-the = Optimizați datele Git locale, reconstruiți graficul de commit sau curățați ramurile de urmărire la distanță învechite.
commands-run-garbage-collection = Rulați colectarea gunoiului
commands-run-git-garbage-collection = Rulați colectarea de gunoi Git?
commands-git-may-remove-unreachable-objects-according = Git poate elimina obiecte inaccesibile în funcție de expirarea configurată, dar ramurile numite, etichetele și intrările din stash rămân disponibile.
commands-run-maintenance = Rulați întreținerea
commands-write-commit-graph = Scrieți graficul de commit
commands-fetch-and-prune-remotes = Fetch și tăiere remoti
commands-add-a-remote-before-fetching-history = Adăugați o telecomandă înainte de a prelua istoricul.
commands-fetch-500-more-commits = Fetch 500 de commituri mai multe
commands-fetch-all-history = Fetchă toată istoricul
commands-download-filtered-objects = Descărcați obiecte filtrate
commands-this-repository-already-has-complete-history = Acest depozit are deja istoric complet.
commands-choose-how-much-to-download-full = Alegeți cât de mult să descărcați. Istoricul complet sau obiectele filtrate pot fi mari.
commands-no-discarded-changes-to-recover = Nu există modificări abandonate de recuperat.
commands-backup = Copie de rezervă
commands-recover-discarded-changes = Recuperare modificări arse
commands-restores-the-files-and-staging-from = Restaurează fișierele și starea indexului din această copie de siguranță. Dacă modificările curente se suprapun, Git poate refuza restaurarea sau poate raporta conflicte.
commands-restore = Restaurare
commands-after = După
commands-before = Înainte
commands-compare = Compară
commands-compare-two-versions-of-a-series = Compară două versiuni ale unei serii de commit-uri, cum ar fi înainte și după o rebase.
commands-no-commits-to-compare = Nu există commit-uri de comparat.
commands-compare-commit-ranges-2 = Compară intervalele de commit: { $before } → { $after }
commands-search-the-last-200-entries = Caută ultimele 200 de intrări
commands-pattern-for-example-psd-or-assets = Model (de exemplu *.psd sau assets/**)
commands-track = Piste
commands-track-with-git-lfs = Urmăriți cu Git LFS
commands-checking-the-local-cache = Verificarea cache-ului local…
commands-git-lfs-cache = Cache-ul Git LFS
commands-git-lfs-found-no-cached-objects = Git LFS nu a găsit obiecte cacheate eligibile pentru curățare.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
        [one] Git LFS a găsit { $count } obiect cached totalizând { $size }.
        [few] Git LFS a găsit { $count } obiecte stocate totalând { $size }.
       *[other] Git LFS a găsit { $count } de obiecte stocate totalând { $size }.
    }
    Reviziile mai vechi pot necesita descărcarea acestor fișiere din nou.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } nu are un endpoint Git LFS batch pentru a verifica aceste backup-uri. Cache-ul poate fi revizuit aici.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    Înainte de a curăța cache-ul, Git LFS verifică dacă fiecare candidat este backupat pe { $remote }. Dacă verificarea eșuează, curățarea se oprește.

commands-review-git-lfs-cache-cleanup-2 = Revizuiți curățarea cache-ului Git LFS
commands-verify-and-prune = Verifică și tăiește
commands-more-actions = Mai multe acțiuni
commands-reset-to-this-commit = Resetează { $branch } la acest commit
commands-soft-keep-all-changes = Soft - păstrează toate modificările
commands-mixed-keep-working-copy-but-reset = Mixt - păstrați copia de lucru dar resetați indexul
commands-hard-discard-all-changes = Greu - renunță la toate modificările
commands-reset-to-this-commit-2 = Resetează { $branch } la acest commit?
commands-hard-reset-throws-away-all-uncommitted = Resetarea hard elimină toate modificările neincluse într-un commit. Anularea poate readuce ramura la poziția anterioară, dar nu poate recupera modificările eliminate.
commands-reset-hard = Resetare greu
commands-fast-forward-to = Fast-forward { $branch } la { $to }
commands-merge-into-2 = Îmbinați { $branch } în { $into }
commands-rebase-onto = Rebase { $branch } pe { $onto }
commands-push-2 = Push { $branch }
commands-move-to-without-a-merge-commit = Mutați { $branch } la { $to } fără un commit de îmbinare.
commands-merge-into-git-fast-forwards-when = Îmbină { $branch } în { $into }. Git face fast-forward când este posibil.
commands-replay-s-commits-on-top-of = Replay-ul commit-urilor { $branch } în sus deasupra { $onto }.
commands-send-to-its-configured-push-destination = Trimite { $branch } către destinația de push configurată.
commands-runs-in = { " " }Rulează în { $worktree }.
commands-checks-out-in-this-worktree = { " " }Checkout { $branch } în acest worktree.
commands-updates-the-current-worktree = { " " }Actualizează worktree-ul curent.
commands-one-of-the-selected-refs-is = Una dintre referințele selectate nu mai este disponibilă.
commands-one-of-the-selected-branches-changed = Una dintre ramurile selectate s-a schimbat. Revizuiți ramurile curente și încercați din nou.
commands-check-out-or-first-to-merge = Verificați mai întâi { $target } sau { $source } pentru a le îmbina sau a le rebase.
commands-start-a-pull-request-from-into = Începe o cerere de integrare din { $source } în { $into }
commands-open-the-pull-request-form-with = Deschide formularul de cerere de pull cu aceste ramuri selectate.
commands-branch-actions-2 = Acțiuni Ramură…
commands-checkout-2 = Comută la { $name }
commands-open-worktree-for = Deschide worktree pentru { $name }
commands-squash-merge-into = Squash fuzionează { $branch } în { $into }
commands-interactive-rebase-onto = Rebase interactiv { $branch } pe { $onto }
commands-push-3 = Push { $name }
commands-compare-with-upstream-2 = Compară cu amonte · { $upstream }
commands-pull-fast-forward-only = Trage { $name } (numai pentru derulare rapidă înainte)
commands-start-a-pull-request-from = Începeți o cerere de pull de la { $name }
commands-the-hosting-service = Serviciul de găzduire
commands-view-pull-request-on = Vezi cererea de pull #{ $number } din { $host }
commands-copy-link-for-pull-request = Copiază link-ul pentru solicitarea de pull #{ $number }
commands-explain-branch-changes-preview = Explică modificările ramurii cu AI (previzualizare)
commands-set-upstream-now-deleted = Setează în amonte (acum { $upstream }, șters)
commands-set-upstream-now = Setează în amonte (acum { $upstream })
commands-create-worktree-from = Creează worktree din { $name }
commands-rename-commit = Redenumește commitul
commands-create-tag-here = Creează tag aici
commands-remove-worktree-and-delete = Șterge worktree și șterge { $name }…
commands-delete = Ștergeți { $name }
commands-delete-2 = Ștergeți { $n }?
commands-delete-3 = Șterge
commands-the-branch-label-is-removed-you = Eticheta ramurii este eliminată. Puteți anula acest lucru cu { app-undo }.
commands-delete-and = Se elimină { $branch } și { $upstream }…
commands-delete-and-2 = Ștergeți { $branch } și { $upstream }?
commands-the-local-branch-is-removed-undo = Ramura locală este eliminată ({ app-undo } o restaurează) și { $upstream } este șters pe serverul la distanță pentru toată lumea.
commands-delete-both = Ștergeți ambele
commands-delete-from-the-remote = Ștergeți { $branch } de la telecomandă?
commands-this-removes-the-branch-on-the = Aceasta elimină ramura de pe serverul la distanță pentru toată lumea.
commands-hide-in-the-graph = Ascunde în grafic
commands-show-in-the-graph = Afișează în grafic
commands-solo = Solo
commands-stop-soloing-this-branch = Opriți soloing această ramură
commands-pin-to-left = Fixează în Stânga
commands-unpin-from-left = Dezfixează din Stânga
commands-stop-soloing-all-branches = Opriți soloing toate ramurile
commands-copy-branch-name = Copiază numele sucursalei
commands-copy-commit-sha = Copiază commit sha
commands-copy-link-to-branch = Copiază linkul la branch
commands-checkout-the-commit-at = Checkout commit-ul la { $name }
commands-stop-solo = Oprește-te Solo
commands-show-annotation = Afișează adnotarea
commands-this-tag-has-no-annotation = Această etichetă nu are adnotare.
commands-push-to-remote = Împingeţi { $name } la telecomandă
commands-delete-from-remote = Șterge { $name } din remote
commands-delete-from = Ștergeți { $tag } din { $remote }?
commands-delete-remote-tag = Șterge Tag Remote
commands-this-deletes-the-tag-on-the = Acest lucru șterge tag-ul de pe remote pentru toți. Tag-ul tău local este păstrat.
commands-delete-locally = Șterge { $name } local
commands-copy-tag-name = Copiază numele etichetei
commands-copy-link-to-this-tag = Copiază linkul către această etichetă
commands-cherry-pick-commit = Aplică selectiv commitul
commands-revert-commit = Inversează modificările din commit
commands-relative-to-parent = Relație la părinte { $number }: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } în raport cu părintele { $number }?
commands-cherry-pick-merge-against-parent = Aplicați modificările de îmbinare în comparație cu părintele { $number } ({ $parent }).
commands-revert-merge-against-parent = Anulați modificările de îmbinare în comparație cu părintele { $number } ({ $parent }).
commands-cherry-pick = Cherry Pick joc:
commands-revert = Revert
commands-bisect = Bisectare
commands-mark-this-commit-good = Marca acest commit ca bun
commands-mark-this-commit-bad = Marcați acest commit ca fiind rău
commands-skip-this-commit = Sari peste această commit
commands-start-bisect-here-bad = Începeți bisect aici (rău)
commands-known-good-commit-branch-or-tag = Commit, branch sau tag cunoscut-bine
commands-start-bisect = Începe bisect

commands-squash-commits =
    { $count ->
        [one] Combină { $count } commit
        [few] Combină { $count } commits
       *[other] Combină { $count } commits
    }

commands-cherry-pick-commits =
    { $count ->
        [one] Aplică modificările de la { $count } commit
        [few] Aplică modificările de la { $count } commits
       *[other] Aplică modificările de la { $count } commits
    }

commands-checkout-branch = Sucursala de checkout
commands-checkout-this-commit-detached-head = Checkout acest commit (detached HEAD)
commands-this-commit = Acest commit
commands-create-worktree-from-2 = Creează worktree din
commands-create-annotated-tag-here = Creează un tag anotat aici
commands-copy-commit-message = Copiază mesajul de commit
commands-copy-link-to-this-commit = Copiază linkul către acest commit
commands-create-fixup-commit-for-this-commit = Creează un fixup commit pentru acest commit
commands-commit-the-currently-staged-changes-as = Commit-ul modificărilor curent pregătite ca o corectură pentru „{ $summary }”?
commands-create-fixup = Creează un Fixup
commands-create-fixup-commit = Creează fixup commit
commands-rebase-onto-this-commit = Rebase { $branch } pe acest commit
commands-edit-commit-history = Editează istoricul de commit
commands-create-patch-from-commit = Creează patch-uri din commit
commands-share-a-private-patch = Partajarea unui fragment privat
commands-push-and-start-a-pull-request = Push { $branch } și începe o cerere de integrare
commands-compare-commit-against-working-directory = Compară commit-ul cu directorul de lucru
commands-copy-branch-name-2 = Copiază numele sucursalei: { $name }
commands-pin-to-left-2 = Fixează în Stânga: { $name }
commands-unpin-from-left-2 = Decuplează { $name } de la stânga
commands-solo-2 = Solo: { $name }
commands-select-a-commit-on-the-checked = Selectează o commit pe ramura checked-out

commands-interactive-rebase-children-of =
    { $count ->
        [one] Interactive Rebase { $count } copil din { $sha }
        [few] Interactive Rebase { $count } copii din { $sha }
       *[other] Interactive Rebase { $count } copii din { $sha }
    }

commands-interactive-rebase-from-here = Interactive Rebase { $branch } de aici

commands-recompose-commits-with-ai =
    { $count ->
        [one] Recompoziți { $count } commit de aici cu AI
        [few] Recompoziți { $count } commit-uri de aici cu AI
       *[other] Recompoziți { $count } de commit-uri de aici cu AI
    }

commands-squash-into-the-commit-below = Squash în commit-ul de mai jos
commands-drop-commit = Elimină commit-ul
commands-move-commit-up = Mută commit-ul în sus
commands-move-commit-down = Mută commit-ul în jos
commands-apply-stash = Aplicați Stash
commands-create-branch-from-stash-2 = Creează ramură din stash…
commands-edit-stash-message = Editează mesajul stash
commands-stash-message = Mesaj stash
commands-delete-stash = Șterge Stash
commands-delete-this-stash = Șterge acest stash?
commands-copy-stash-sha = Copiază stash-ul
commands-apply-stashed-file = Aplică fișierul stash-at
commands-restore-file-from-this-commit = Restaurează fișierul din această commit
commands-replace-in-the-working-folder-with = Înlocuiți { $file } în folderul de lucru cu versiunea sa din { $sha }? Modificările sale curente sunt păstrate ca o copie de rezervă pe care o puteți restaura din Acțiuni.
commands-restore-this-file = Restaurați acest fișier?
commands-unstage = Anulează pregătirea
commands-stage = Pregătește
commands-stash-file = Stash fișier
commands-discard-changes = Dispune modificări
commands-discard-unstaged-changes-to-the-rename = Aruncă modificările nepregătite din { $file }? Renumarea va rămâne pregătită. Poți anula acest lucru.
commands-discard-all-changes-to-you-can = Discard toate modificările din { $file }? Poți anula acest lucru.
commands-discard = Renunță la modificări
commands-discard-changes-2 = Dispune modificările?
commands-ignore-this-file = Ignoră acest fișier
commands-ignore-all-files-in = Ignoră toate fișierele din "{ $folder }"
commands-ignore-all-files-with-extension = Ignoră toate fișierele cu extensia { $extension }
commands-ignore = Ignoră
commands-ignore-and-stop-tracking = Ignoră și oprește urmărirea
commands-track-files-with-git-lfs = Urmăriți { $extension } de fișiere cu Git LFS
commands-create-patch-from-file-changes = Creați patch-uri din modificările de fișiere
commands-delete-file = Șterge fișierul
commands-delete-file-2 = Șterge fișierul
commands-delete-this-file = Ștergeți acest fișier?
commands-permanently-delete-from-the-working-directory = Ștergi definitiv { $file } din directorul de lucru? Conținutul nepregătit sau neurmărit se va pierde. Modificările pregătite se păstrează.
commands-lock-file = Blochează fișierul
commands-unlock-file = Deblocare fișier
commands-track-this-extension-and-require-a = Urmărește această extensie și ceră un blocare
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Deschide în instrumentul de comparare extern
commands-open-in-external-merge-tool = Deschide în instrumentul de îmbinare extern
commands-copy-file-path = Copiază calea fișierului

commands-stage-files =
    { $count ->
        [one] Stage { $count } fișier
        [few] Stage { $count } fișiere
       *[other] Stage { $count } fișiere
    }

commands-unstage-files =
    { $count ->
        [one] Dezstage { $count } fișier
        [few] Dezstage { $count } fișiere
       *[other] Dezstage { $count } fișiere
    }

commands-stash-files =
    { $count ->
        [one] Stash { $count } fișier
        [few] Stash { $count } fișiere
       *[other] Stash { $count } fișiere
    }

commands-discard-changes-to-files =
    { $count ->
        [one] Arunca modificările la { $count } fișier
        [few] Aruncă modificările la { $count } fișiere
       *[other] Arunca modificările la { $count } de fișiere
    }

commands-discard-all-changes-to-files =
    { $count ->
        [one] Discard toate modificările din { $count } fișier? Poți anula acest lucru.
        [few] Discard toate modificările din { $count } fișiere? Poți anula acest lucru.
       *[other] Discard toate modificările din { $count } de fișiere? Poți anula acest lucru.
    }

commands-delete-files =
    { $count ->
        [one] Ștergeți { $count } fișier
        [few] Ștergeți { $count } fișiere
       *[other] Șterge { $count } de fișiere
    }

commands-delete-these-files = Ștergeți aceste fișiere?

commands-permanently-delete-files =
    { $count ->
        [one] Ștergeți definitiv { $count } fișier din directorul de lucru?
        [few] Să ștergeți definitiv { $count } fișiere din directorul de lucru?
       *[other] Să ștergeți definitiv { $count } de fișiere din directorul de lucru?
    }

commands-delete-files-2 = Șterge Fișiere
commands-copy-file-paths = Copierea căilor de fișiere
commands-copy-file-contents-to-clipboard = Copierea conținutului fișierului în clipboard
commands-open-in = Deschide în { $editor }
commands-open-file-in-default-program = Deschide fișierul în programul implicit
commands-file-history-2 = Istoricul de fișiere
commands-containing-folder-history = Conţine istoricul folderelor
commands-repo-actions = Acțiuni Depozit
commands-navigation = Navigare
commands-command-palette = Paleta de comenzi
commands-ui = UI
commands-fetch-all = Preia tot
commands-pull = Pull
commands-push = Push
commands-create-branch = Creează o ramură
commands-checkout = Comută
commands-switch-branch = Schimbă ramură
commands-branch-actions = Acțiuni Ramură
commands-merge-rebase-fast-forward-compare-branches = Îmbină rebase fast-forward compară ramurile drag and drop
commands-create-tag = Creează Tag
commands-stash = Stash
commands-stash-and-keep-staged-changes = Creează un stash și păstrează modificările pregătite
commands-stash-untracked-files-only = Salvează în stash doar fișierele neurmărite
commands-pop-stash = Stash pop
commands-stage-all-changes = Pregătește tot
commands-unstage-all-changes = Anulează pregătirea tuturor
commands-discard-all-changes = Renunță la toate modificările
commands-reset-hard-all = Resetează toate
commands-undo = Anulează acțiunea
commands-redo = Refă
commands-focus-commit-message = Mesaj de commit Focus
commands-view-working-directory-changes-wip = Vizualizarea modificărilor din directorul de lucru wip
commands-search-commits = Caută commituri
commands-review-commit-ai-context = Revizuirea Commit AI Context
commands-file-history = Istoricul de fișiere
commands-history = Istoric
commands-blame = Blame
commands-open-repo-in-vs-code = Deschideți depozitul în VS Code
commands-command-line-console = Consolă de linie de comandă
commands-open-external-terminal = Deschide terminalul extern
commands-folder-explorer-finder = Explorator fișier
commands-open-in-file-manager = Deschide în Managerul de fișiere
commands-open-in-external-diff-merge-tool = Deschide în instrumentul extern de comparare/îmbinare
commands-configure-gitflow = Configurează Gitflow
commands-configure-lfs = Configurare lfs
commands-initialize-lfs-on-this-repo = Inițializare LFS pe acest depozit
commands-prune-lfs-storage = Prune lfs de stocare
commands-review-git-lfs-cache-cleanup = Revizuiți Git LFS Cache Cleanup
commands-configure-commit-signing = Configurarea semnării de comitere
commands-gpg-ssh-accounts-identity = Identitatea conturilor gpg ssh
commands-add-remote = Adaugă depozit la distanță
commands-set-upstream = Setează în amonte
commands-add-a-new-worktree = Adaugă un arbore de lucru nou
commands-add-submodule = Adaugă submodul
commands-compare-commit-ranges = Compară intervalele de commit
commands-repository-maintenance = Mentenanță Depozit
commands-go-to-head = Mergi la HEAD
commands-go-to-line = Mergi la Line
commands-next-change = Următoarea schimbare
commands-previous-change = Modificare anterioară
commands-fetch-more-repository-history = Fetchă mai mult istoria depozitului
commands-recover-commits-from-reflog = Recuperarea commit-urilor din reflog
commands-clean-up-local-branches = Curățați sucursalele locale
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello conectare
commands-integrations = Integrări
commands-sparse-checkout = Checkout dispersat
commands-new-tab = Filă nouă
commands-close-tab = Închide fila
commands-reopen-closed-tab = Redeschide fila închisă
commands-open-tabs-list = Lista filelor deschise
commands-jump-to-the-next-open-tab = Salt la fila următoare deschisă
commands-jump-to-the-previous-open-tab = Salt la fila deschisă anterioară
commands-move-tab-left = Mută fila la stânga
commands-reorder-rearrange = Reordonare
commands-move-tab-right = Mută fila la dreapta
commands-select-tab-1 = Selectează fila 1
commands-select-tab-2 = Selectează fila 2
commands-select-tab-3 = Selectează fila 3
commands-select-tab-4 = Selectează fila 4
commands-select-tab-5 = Selectează fila 5
commands-select-tab-6 = Selectează fila 6
commands-select-tab-7 = Selectează fila 7
commands-select-tab-8 = Selectează fila 8
commands-select-tab-9 = Selectează fila 9
commands-open-repo = Deschide depozitul
commands-search-for-a-repository-to-open = Caută un depozit pentru a deschide
commands-clone-repo = Clonează depozitul
commands-init-repo = Creează un depozit
commands-initialize-create = Inițializează creează
commands-open-workspaces = Spații de lucru deschise
commands-manage-workspaces = Gestionați spațiile de lucru
commands-workspace-group-repositories-create-delete-expor = Grup de spațiu de lucru repository creează șterge export
commands-open-repo-management = Deschide Management Depozit
commands-repositories-favorites-recent-fetch-all-pull = Depozite favorite recente fetch toate pull toate
commands-open-favorite-repo-1 = Deschide Depozit Favorit 1
commands-open-favorite-repo-2 = Deschide Depozit Favorit 2
commands-open-favorite-repo-3 = Deschide Depozit Favorit 3
commands-open-favorite-repo-4 = Deschide Depozit Favorit 4
commands-open-favorite-repo-5 = Deschide Depozit Favorit 5
commands-open-favorite-repo-6 = Deschide Depozit Favorit 6
commands-open-favorite-repo-7 = Deschide depozitul preferat 7
commands-open-favorite-repo-8 = Deschide depozitul preferat 8
commands-open-favorite-repo-9 = Deschide depozitul preferat 9
commands-toggle-command-palette = Comutare paletă de comenzi
commands-toggle-left-panel = Comutare panou stânga
commands-toggle-commit-details-panel = Comutarea panoului de detalii Commit
commands-in-app-terminal-command-line-console = Consolă de linie de comandă în terminalul aplicației
commands-toggle-terminal-panel = Comutare panou terminal
commands-new-terminal-tab = Filă nouă Terminal
commands-close-terminal-tab = Închide fila Terminal
commands-next-terminal-tab = Următoarea filă Terminal
commands-previous-terminal-tab = Fila terminalului anterior
commands-select-terminal-tab-1 = Selectează fila Terminal 1
commands-select-terminal-tab-2 = Selectează fila Terminal 2
commands-select-terminal-tab-3 = Selectează fila Terminal 3
commands-select-terminal-tab-4 = Selectați fila Terminal 4
commands-select-terminal-tab-5 = Selectează fila Terminal 5
commands-select-terminal-tab-6 = Selectați fila Terminal 6
commands-select-terminal-tab-7 = Selectați fila Terminal 7
commands-select-terminal-tab-8 = Selectează fila Terminal 8
commands-select-terminal-tab-9 = Selectează fila Terminal 9
commands-increase-zoom = Crește zoom-ul
commands-decrease-zoom = Redu Zoom
commands-reset-zoom = Resetează mărirea imaginii
commands-toggle-toolbar-labels = Comutare etichete pentru bara de instrumente
commands-toggle-menus-in-title-bar = Comutarea meniurilor în bara de titlu
commands-switch-theme = Comutare temă
commands-switch-to-profile = Comutare la profil
commands-keyboard-shortcuts = Comenzi rapide de la tastatură
commands-preferences-options = Opțiuni de preferințe
commands-settings = Setări
commands-activity-log = Jurnal de activitate
commands-logs = loguri
commands-filter-the-left-panel = Filtrați panoul din stânga
commands-toggle-full-screen = Comutare pe ecran complet
commands-global = Global
commands-repository = Depozit
commands-terminal = Terminal
commands-open-a-repository-first = Deschide un Depozit
commands-open-a-files-changes-first = Deschideți mai întâi modificările unui fișier
commands-external-comparison-of-saved-commits-ranges = Compararea externă a commit-urilor salvate, rangurilor și stash-urilor nu este disponibilă. Folosește diferența în aplicație pentru această selecție.
commands-there-is-no-favorite-repository = Nu există un depozit favorit { $number }.
commands-editor-ide = { $group } editori de idei
commands-open-repo-in = Deschide Depozit în { $name }
commands-local-branch = Sucursala locală
commands-remote-branch = Sucursala la distanță
commands-tag = Etichetă
commands-current-choice = curent
commands-workspace = Spațiu de lucru

commands-workspace-repositories =
    { $count ->
        [one] { $count } Depozit
        [few] { $count } Depozite
       *[other] { $count } de depozite
    }

commands-local = Local
commands-remote = La distanță
commands-branches = Ramuri
commands-tags = Etichete
commands-files = Fișiere
commands-search-for-commands-and-actions-e = Caută comenzi și acțiuni (de exemplu, Deschide depozitul)
commands-search-for-a-branch-to-checkout = Caută o ramură pentru checkout
commands-choose-the-source-branch = Alegeți ramura sursă
commands-choose-the-target-branch-or-tag = Alegeți ramura sau eticheta țintă
commands-search-for-a-file-to-view = Caută un fișier pentru a vedea istoricul / blame
commands-search-for-a-file-to-view-2 = Caută un fișier pentru a vedea cine a făcut ce (adică blame-ul său)
commands-search-for-a-theme-to-switch = Căutați o temă la care să comutați
commands-search-for-a-profile-to-switch = Căutaţi un profil la care să comutaţi
commands-search-for-a-workspace-to-open = Căutați un spațiu de lucru de deschis
commands-loading-files = Încărcare fișiere…
commands-no-matches = Nu există meciuri
commands-filter-shortcuts-f = Scurtături de filtrare ({ $menu } + F)
commands-preview-default-for = Previzualizare implicită pentru { $command }
commands-reset = Resetează
commands-press-keys = Apasă taste…
commands-click-then-press-the-new-keys = Click, apoi apasă tastele noi (Esc anulează, Backspace șterge)
commands-same-scope-conflict = Conflict de același domeniu
commands-context-overlap = Suprapunere context
commands-available-throughout-gitcraft-including-its-text = Disponibil în GitCraft, inclusiv câmpurile sale de text.
commands-available-throughout-gitcraft-when-a-text = Disponibil în GitCraft atunci când un câmp de text nu are focalizare.
commands-requires-an-open-repository-editor-shortcuts = Necesită un depozit deschis. Comenzile rapide ale editorului au prioritate atunci când panoul lor se ocupă de cheie.
commands-controls-the-built-in-terminal-for = Controlează terminalul integrat pentru depozitul activ.

commands-also-assigned-to =
    { $scope }
    { $hint }

    De asemenea alocat
    { $others }

commands-no-shortcut = Fără scurtături
commands-default = În mod implicit · { $shortcut }
commands-restore-default = Restaurare la valoarea implicită
commands-cancel = Anulează
commands-default-also-assigned-to = Implicit, de asemenea, atribuit la { $overlaps }
commands-built-in = Încorporat
commands-select-a-graph-row = Selectarea unui rând de diagramă
commands-stage-or-unstage-the-file-in = Pregătește sau nepregătește fișierul din diff
commands-save-file-edits = Salvarea editărilor de fișiere
commands-custom-shortcuts-need-ctrl-alt-or = Scurtăturile personalizate necesită Ctrl, Alt sau modificatorul de platformă (sau o tastă F).
commands-arrow-keys-or-j-k = ↑ / ↓ sau J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = Selectarea primului sau ultimului rând de grafic încărcat
commands-clear-the-graph-selection-or-close = Golirea selecției graficului sau închiderea vizualizării active
commands-commit-from-the-summary-or-description = Commiterea din rezumat sau descriere

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    Modificări care vor fi aplicate la { $file } (+ restabilește o linie, - elimină o linie)

    { $changes }

commands-discard-preview-limited = Previzualizarea scurtată. Acțiunea include întreaga selecție.
commands-select-the-line-in-the-file-editor = Selectați linia în editorul de fișiere, apoi următoarea
commands-insert-a-line-below-or-above-in-the = Inserarea unei linii deasupra sau dedesubtul editorului de fișiere
commands-indent-or-outdent-lines-in-the-file = Indentarea sau indentarea liniilor în editorul de fișiere
commands-expand-or-shrink-the-selection-in-the = Extinderea sau restrângerea selecției în editorul de fișiere

commands-discard-inverse-with-mode =
    Eliminarea acestor linii în { $file } inversează și următoarea schimbare a modului de fișier.
    { $mode }

    Linii de restaurat (+) sau eliminat (-)
    { $changes }
