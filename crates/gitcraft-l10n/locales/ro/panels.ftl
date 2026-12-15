panels-ai-notes = AI note ({ $count })
panels-local-branches = Ramuri locale
panels-remotes = Depozite la distanță
panels-worktrees = Arbori de lucru
panels-stashes = Stash-uri
panels-patches = Patch-uri
panels-pull-requests = Cereri de integrare
panels-issues = Probleme
panels-teams-and-conflict-prevention = Echipele și prevenirea conflictelor
panels-tags = Etichete
panels-submodules = Submodule
panels-sidebar-sections = Secțiuni din bara laterală
panels-choose-which-sections-appear-and-set = Alegeți secțiunile care apar și setați ordinea lor. Avertismentele active pot aduce înapoi o secțiune.

panels-move-section =
    { $direction ->
        [up] Mutaţi { $section } în sus
       *[down] Mutați { $section } în jos
    }

panels-reset-to-default = Resetare la valoarea implicită
panels-done = Făcut
panels-collapse-panel-ctrl-j = Colaps Panel (Ctrl+J)
panels-agents = Agenți
panels-list = Listă
panels-loading = Se încarcă…
panels-viewing = Vizualizare
panels-customize-sidebar-sections = Personalizați secțiunile barei laterale
panels-filter-ctrl-alt-f = Filtru (Ctrl + Alt + f)
panels-clean-up-local-branches = Curățați sucursalele locale
panels-local-heading = Local
panels-add-a-remote = Adăugarea unei telecomenzi
panels-remote-heading = La distanță
panels-fetch = Fetch { $remote }
panels-remote-details-for = Detalii la distanţă pentru { $remote }
panels-open-remote = Deschideți telecomanda: { $remote }
panels-hide-all-remote-branches = Ascunde toate cele { $remote } sucursale
panels-show-all-remote-branches = Arată toate cele { $remote } sucursale
panels-remove = Eliminați { $remote }
panels-add-a-new-worktree = Adaugă un arbore de lucru nou
panels-worktrees-heading = Arbori de lucru
panels-main-worktree = Arbore de lucru main
panels-open-worktree = Deschide arbore de lucru
panels-lock-worktree = Blochează arbore de lucru
panels-unlock-worktree = Dezblocă arbore de lucru
panels-remove-worktree = Elimină arbore de lucru
panels-remove-worktree-and-delete-branch = Elimină arbore de lucru și șterge ramura…
panels-gitflow-settings = Setările Gitflow
panels-start-feature = Începe Funcționalitate
panels-start-hotfix = Porniți remedierea rapidă
panels-start-release = Începe Lansare

panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] Click dreapta pentru a finaliza această funcționalitate
        [release] Click dreapta pentru a finaliza această versiune
       *[hotfix] Click dreapta pentru a finaliza acest hotfix
    }

panels-finish = Finalizează { $branch }
panels-stop-tracking = Opriți urmărirea { $pattern }
panels-another-user = Un alt utilizator
panels-you = Tu...
panels-locked-by = Blocat de { $owner }
panels-unlock = Deblochează { $file } de telefoane
panels-force-unlock = Dezblocare forțată
panels-force-unlock-2 = Dezblocare forțată
panels-force-unlock-this-file = Forța de a debloca acest fișier?
panels-remove-the-git-lfs-lock-on = Eliminați blocarea Git LFS pe { $file }?
panels-could-not-verify-git-lfs-locks = Nu s-au putut verifica încuietorile Git LFS.
panels-no-patterns-tracked-yet-right-click = Nu sunt urmărite șabloane. Click dreapta pe un fișier pentru a urmări tipul său cu LFS.
panels-stashes-heading = Stash-uri
panels-patches-heading = PATCH-URI
panels-save-uncommitted-changes-as-a-patch = Salvați modificările necommise ca patch…
panels-apply-a-patch-file = Aplicarea unui fișier de corecție…
panels-share-a-private-patch = Partajarea unui fragment privat…
panels-teams-heading = Echipe
panels-checking-for-conflicts = Verificarea conflictelor…
panels-conflict-prevention-is-off-for-this = Prevenirea conflictelor este dezactivată pentru acest depozit.
panels-merge-target = Îmbină ținta { $target }
panels-last-checked = Ultima verificare  { $time }
panels-no-conflicts-in-the-committed-changes = Nu există conflicte în modificările efectuate.
panels-potential-conflicts-in-committed-changes-pick = Conflicturi potențiale în modificările commitate. Selectează un fișier pentru a compara ambele vârfuri.
panels-compare = Compară
panels-compare-with = Compara { $file } cu { $target }
panels-compare-2 = Compară { $file } produse
panels-tags-heading = Etichete
panels-add-submodule = Adaugă submodul
panels-submodules-heading = Submodule
panels-this-submodule-is-in-sync-with = Acest submodul este sincronizat cu depozitul tău.
panels-this-submodule-is-out-of-sync = Acest submodule nu este sincronizat cu depozitul tău.
panels-your-submodule-directory-has-not-been = Directorul dvs. de submodule nu a fost inițializat.
panels-this-submodule-has-a-conflict = Acest submodul are un conflict.
panels-inspect-submodule = Inspectează submodulul
panels-open-submodule = Deschide submodulul: { $path }
panels-initialize = Inițializează { $path }
panels-update = Actualizare { $path }
panels-delete-this-submodule = Șterge acest submodule
panels-remove-2 = Elimină
panels-remove-local-changes-must-be-committed = Șterge { $path }? Modificările locale trebuie să fie commitate, stashate sau backupate mai întâi.
panels-remove-this-submodule = Șterge acest submodule?
panels-upstream-gone = upstream lipsă
panels-hide-in-the-graph = Ascunde în grafic
panels-show-in-the-graph = Afișează în grafic
panels-the-upstream-branch-no-longer-exists = Ramura upstream { $upstream } nu mai există local. Fetch cu pruning sau stabilește un upstream nou.
panels-checked-out = Checkout
panels-double-click-to-open-its-worktree = Dublu-click pentru a deschide arborele de lucru
panels-double-click-to-check-out-and = Faceți dublu clic pentru a verifica și a avansa rapid ramura locală dacă este în urmă
panels-double-click-to-checkout = Dublu-click pentru a checkouta

panels-hide-all =
    { $what ->
        [local] Ascunde toate sucursalele locale
        [remote] Ascunde toate telecomenzile
       *[tag] Ascunde toate tag-urile
    }

panels-show-all =
    { $what ->
        [local] Arată toate sucursalele locale
        [remote] Afișează toate telecomenzile
       *[tag] Afișează toate etichetele
    }

panels-local = Local
panels-remote = La distanță
panels-pull-requests-2 = Cereri de integrare
panels-teams = Echipe
panels-expand-panel-ctrl-j = Extinde panoul (Ctrl+J)
panels-focus-section = Focus { $section } secțiune
panels-restore-sidebar-sections = Restaurarea secțiunilor barei laterale
panels-no-matching-files = Nu există fișiere corespunzătoare.
panels-this-folder-is-empty = Acest folder este gol.
panels-loading-files = Încărcare fișiere…
panels-all-changes = Toate modificările
panels-tracked-changes-only = Doar modificările urmărite
panels-keep-staged-changes = Păstrează modificările pregătite
panels-untracked-files-only = Doar fișiere neurmărite
panels-include-staged-unstaged-and-untracked-files = Include fișiere pregătite, nepregătite și neînregistrate.
panels-new-untracked-files-stay-in-the = Noile fișiere neurmărite rămân în folderul de lucru.
panels-stash-changes-and-new-files-while = Stash-uiește modificările și fișierele noi, păstrând modificările pregătite în loc.
panels-leave-tracked-edits-and-the-index = Lăsați modificările urmărite și indexul în loc.

panels-a-file-with-staged-and-unstaged =
    { "" }
    Un fișier cu modificări pregătite și nepregătite apare în ambele numere.

panels-discard-summary =
    { $count ->
        [one] { $count } fișier afectat
        [few] { $count } fișiere afectate
       *[other] { $count } de fișiere afectate
    }

    Pregătite  { $staged }
    Nepregătite  { $unstaged }
    Neurmărite  { $untracked }{ $overlap }

    Folosește Undo sau backup-ul descartat în Actions pentru a recupera fișierele.

panels-resolve-the-files-to-keep-the = Rezolvați fișierele pentru a păstra modificările reaplicate.
panels-stash-pop-stopped-on-conflicts = Stash pop oprit pe conflicte
panels-stash-apply-stopped-on-conflicts = Stash apply oprit pe conflicte
panels-resolve-the-files-on-the-new = Rezolvați fișierele de pe noua ramură.
panels-stash-branch-stopped-on-conflicts = Ramura Stash a fost oprită pe conflicte
panels-pull-completed-with-autostash-conflicts = Trageți finalizat cu conflicte autostash
panels-the-upstream-changes-are-on-the = Modificările din amonte sunt pe ramificație. Rezolvă modificările locale pe care Git le-a reaplicat.
panels-other-conflicts-remain = Alte conflicte rămân
panels-stash-conflicts-resolved = Stash conflicte rezolvate

panels-recovery-summary =
    { $scope ->
        [stash] Stash-uri de căi · { $unresolved } neînresolve · { $staged } pregătite · { $unstaged } nepregătite
       *[conflict] Căi de conflict · { $unresolved } nerezolvat · { $staged } pregătite · { $unstaged } nepregătite
    }

panels-retained-stash = Stash menținut · { $sha }· { $message }
panels-check-stashes-for-the-copy-git = Verificați Stashes pentru copia Git salvată după conflict.
panels-the-original-stash-is-absent-from = Stash-ul original este absent din lista curentă de stashuri.

panels-review-resolved-stash-paths =
    { $count ->
        [one] Revizuiește { $count } cale rezolvată și orice alte modificări reapliquite înainte de a face commit sau de a șterge stash-ul.
        [few] Revizuiește { $count } căi rezolvate și orice alte modificări reapliquite înainte de a face commit sau de a șterge stash-ul.
       *[other] Revizuiește { $count } căi rezolvate și orice alte modificări reapliquite înainte de a face commit sau de a șterge stash-ul.
    }

panels-review-stash = Recenzie despre Stash
panels-dismiss = Ignoră
panels-partially-staged = Pregătit parțial
panels-partially-staged-2 = { $path } (Pregătit parțial)

panels-partially-staged-this-file-has-staged =
    { "" }
    Parțial pregătit · Acest fișier are modificări pregătite și nepregătite.

panels-collapse-all = Colapsă tot
panels-expand-all = Extinde toate

panels-file-changes-in-working-directory =
    { $count ->
        [one] { $count } schimbare de fișier în directorul de lucru
        [few] { $count } modificări de fișiere în directorul de lucru
       *[other] { $count } de modificări de fișiere în directorul de lucru
    }

panels-view-changes = Afișează modificări
panels-back-to-history = Înapoi la Istorie
panels-move-to-bottom = Mutare la partea de jos
panels-move-to-right = Mutați la dreapta
panels-recompose-with-ai = Reconstituie cu AI
panels-sorted-by-path-click-to-sort = Sortate după cale (click pentru a sorta după stare)
panels-sorted-by-status-click-to-sort = Sortate după stare (click pentru a sorta după cale)
panels-path = Cale
panels-tree = Arbore
panels-resolve-the-conflicts-or-abort-the = Rezolvă conflictele sau abortează operațiunea înainte de a arunca în discert modificările.
panels-checking-discard = Verificarea modificărilor de eliminat…
panels-review-discard = Verifică modificările la care renunți
panels-discard-all = Renunță la toate modificările
panels-discard-all-changes = Se elimină toate modificările?
panels-cannot-preview-discard = Nu se pot previzualiza modificările la care renunți
panels-check-again = Verificați din nou
panels-close = Închide
panels-pulled-branch = Ramură pullată
panels-stashed-local-changes = Modificări locale stashate
panels-current-changes = Modificări curente
panels-stashed-changes = Modificări salvate în stash
panels-discard-all-changes-2 = Renunță la toate modificările

panels-file-changes-on-branch =
    { $count ->
        [one] { $count } schimbare de fișier pe
        [few] { $count } modificări de fișiere pe
       *[other] { $count } de modificări de fișiere pe
    }

panels-compose-commits-with-ai = Compuneți commit-uri cu AI
panels-conflicts-in-progress = Conflicte în desfășurare

panels-file-conflicts-were-found =
    { $count ->
        [one] A fost găsit un conflict de fișiere
        [few] Au fost găsite { $count } conflicte de fișiere
       *[other] Au fost găsite { $count } conflicte de fișiere
    }

panels-conflicted-files = Fișiere conflictuale ({ $count })
panels-mark-all-resolved = Marcați toate ca rezolvate
panels-current = Curent
panels-incoming = Intrând
panels-take-current = Folosește versiunea curentă ({ $branch })
panels-take-incoming = Folosește versiunea primită ({ $branch })
panels-open-in-the-merge-tool = Deschiderea în instrumentul de îmbinare
panels-mark-resolved = Marcat rezolvat
panels-filter-changed-files = Filtrați fișierele modificate
panels-clear = Clar
panels-files-shown-of-total = { $label } ({ $shown } din { $total })
panels-unstaged-files = Fișiere nepregătite
panels-stage-all-including-hidden = Pregătește toate modificările, inclusiv fișierele ascunse de filtr.
panels-stage-all = Pregătește tot
panels-stage-all-changes = Pregătește tot
panels-no-unstaged-changes = Fără modificări nepregătite
panels-no-unstaged-files-match-the-filter = Fără fișiere nepregătite care se potrivesc cu filtrul
panels-working-directory-clean = Directorul de lucru curat
panels-stage-file = Pregătește fișierul
panels-staged-files = Fișiere pregătite
panels-unstage-all-including-hidden = Nepregătește toate modificările, inclusiv fișierele ascunse de filtr.
panels-unstage-all = Anulează pregătirea tuturor
panels-unstage-all-changes = Anulează pregătirea tuturor
panels-unstage-file = Anulează pregătirea fișierului
panels-no-staged-files-match-the-filter = Fără fișiere pregătite care se potrivesc cu filtrul
panels-commit = Commit
panels-patch = Patch
panels-stash = Stash
panels-amend-previous-commit-option = Modifică commit-ul anterior
panels-generate-a-commit-message-with-ai = Generarea unui mesaj de commit cu AI
panels-review-ai-context = Revizuirea AI Context…
panels-could-not-generate-a-commit-message = Nu s-a putut genera un mesaj de commit. { $error }
panels-copy-error = Eroare de copiere
panels-ai-settings = Setări AI
panels-share-your-uncommitted-changes-as-a = Partajează modificările necomitetate ca un fișier .patch, fără a face push pe o ramură. Fișierele neînregistrate trebuie pregătite întâi. Oricine poate aplica folosind GitCraft sau git apply.
panels-stash-title = Titlu stash
panels-name-the-stash-with-ai = Numește stash-ul cu AI
panels-commit-options = Opțiuni de commit
panels-compose-with-ai = Compuneți cu AI
panels-split-your-changes-into-focused-commits = Împarte modificările în commit-uri focalizate cu AI
panels-explain-the-working-changes-with-ai = Explicați schimbările de lucru cu AI
panels-unavailable = Indisponibil
panels-git-default-key = Cheie implicită Git
panels-off = Oprit
panels-author = Autor · { $author } de articole
panels-this-amend-keeps-as-the-author = Acest amend păstrează { $author } ca autor.
panels-signing = Semnând · { $signing } de vizionări

panels-effective-git-signing-configuration-for-this =
    Configurarea semnăturii Git eficientă pentru acest worktree
    { $signing }

panels-reading-git-identity = Citirea identității Git…
panels-push-after-committing = Push după commit
panels-co-authors = Coautori:
panels-adds-a-co-authored-by-line = Adaugă un rând Co-authored-by pentru fiecare persoană (separă numele prin virgule)
panels-name-email = Nume <email>, …
panels-skip-git-hooks = Sări peste cârlige Git
panels-add-a-signed-off-by-trailer = Adaugă un trailer Signed-off-by folosind identitatea ta Git
panels-sign-off-dco = Adaugă declarația de origine (DCO, Signed-off-by)
panels-amend-message-only = Modifică doar mesajul
panels-staged-unstaged-stay = { $staged } fișiere pregătite · { $unstaged } fișiere nepregătite rămân
panels-commit-includes-the-staged-changes-unstaged = Commit-ul include modificările pregătite. Editările nepregătite și fișierele neînregistrate rămân în folderul de lucru.
panels-scope = Domeniul de aplicare
panels-waiting-for-git = Așteptarea pentru Git
panels-no-tracked-changes-for-a-patch = Fără modificări urmărite pentru un patch
panels-save-patch = Salvează patch-ul
panels-no-changes-in-this-scope = Nu există modificări în acest domeniu

panels-stash-changes-to-files =
    { $count ->
        [one] Stash Modificări în { $count } Fișier
        [few] Stash Modificări în { $count } Fișiere
       *[other] Stash Modificări în { $count } de Fișiere
    }

panels-resolve-conflicts-to-commit =
    { $count ->
        [one] Rezolvă { $count } Conflict pentru Commit
        [few] Rezolvă { $count } Conflict-uri pentru Commit
       *[other] Rezolvă { $count } de Conflict-uri pentru Commit
    }

panels-commit-and-merge = Commit și Îmbină
panels-no-changes-to-commit = Fără Modificări pentru Commit
panels-stage-files-to-commit = Pregătește Fișiere pentru Commit
panels-type-a-message-to-commit = Introdu un Mesaj pentru Commit
panels-amend-previous-commit = Modificați Commiterea anterioară
panels-amend-previous-commit-and-push = Modificarea Commit-ului și Push-ului anterior

panels-commit-changes-to-files =
    { $count ->
        [one] Commite modificări la { $count } fișier
        [few] Commite modificări la { $count } fișiere
       *[other] Commite modificări la { $count } de fișiere
    }

panels-commit-changes-to-files-and-push =
    { $count ->
        [one] Commite modificările la { $count } fișier și împinge
        [few] Commite modificări la { $count } fișiere și împinge
       *[other] Commite modificări la { $count } de fișiere și împinge
    }

panels-wait-for-the-running-commit-to = Așteptați ca commit-ul să se termine înainte de a-l face din nou.
panels-resolve-and-stage-every-conflicted-file = Rezolvați și pregătiți fiecare fișier în conflict înainte de a face un commit.
panels-amend-a-published-commit = Modificarea unui commit publicat?
panels-this-commit-is-already-on-its = Acest commit se află deja pe ramura sa upstream. Modificarea acestuia schimbă ID-ul și poate necesita un force push.
panels-amend-commit = Modifică ultimul commit
panels-filter-visible-files = Filtrați fișierele vizibile
panels-retry-folder-load = Reîncercare încărcare folder
panels-submodule-at = Submodul la { $commit }
panels-this-path-contains-bytes-outside-utf = Această cale conține octeți în afara UTF-8 și nu poate fi deschisă.
panels-loading-commit = Încărcare commit…
panels-commit-label = Commit:
panels-copy-commit-sha = Copiază commit sha
panels-close-esc = Închidere (Esc)
panels-explain-this-commit-with-ai = Explicați acest commit cu AI
panels-verified-signature = Semnătură verificată
panels-bad-signature = Semnătură incorectă
panels-valid-signature-unknown-trust = Semnătură validă, încredere necunoscută
panels-expired-signature = Semnătură expirată
panels-signature-key-expired = Cheia de semnătură a expirat
panels-signature-key-revoked = Cheie de semnătură revocată
panels-signature-could-not-be-checked = Semnătura nu a putut fi verificată
panels-authored-date = Autorizat { $date }
panels-based-on = Bazat pe
panels-parent = Părinte
panels-more-parents = +{ $count } mai mult
panels-compare-with-2 = Compară cu
panels-parent-2 = Părintele { $number } · { $sha }
panels-delete-reviewed-stash = Ștergeți recenzia Stash
panels-delete-the-saved-copy-after-reviewing = Ștergeți copia salvată după revizuirea fișierelor sale
panels-resolve-the-conflicts-first = Rezolvați mai întâi conflictele
panels-modified-count = { $count } modificate
panels-added-count = + { $count } adăugate
panels-deleted-count = − { $count } eliminat
panels-files = Fișiere
panels-include-unchanged-files = Include fișiere neschimbate
panels-browse-every-file-in-this-commit = Răsfoiește fiecare fișier din această commit, inclusiv fișierele pe care nu le-a modificat
panels-loading-files-2 = Încărcare fișiere…
panels-no-file-changes-to-show = Nu există modificări de afișat.
panels-the-stash-or-conflict-state-changed = Starea de stash sau conflict s-a schimbat. Revizuiți-o din nou înainte de ștergere.
panels-delete-the-saved-stash-after-reviewing = Ștergeți stash-ul salvat { $sha } ({ $message }) după revizuirea fișierelor reaplicate?
panels-delete-reviewed-stash-2 = Ștergeți stash-ul revizuit?
panels-delete-stash = Șterge Stash
panels-resolve-the-current-conflicts-before-deleting = Rezolva conflictele curente înainte de a șterge stash salvat.
panels-compare-with-upstream = Compară cu upstream
panels-viewing-diff-between-a-commit-and = Vizualizarea diferențelor dintre un commit și WIP
panels-combined-changes = Modificări combinate
panels-viewing-diff-between-2-commits = Vizualizarea diferențelor dintre 2 commit-uri
panels-close-comparison-esc = Închide comparația (Esc)
panels-from = De la
panels-to = La
panels-working-directory = Directoriu de lucru
panels-copy = Copie { $sha }
panels-the-upstream-is-a-local-branch = În amonte este o ramură locală.
panels-comparison-uses-a-snapshot-of-fetch = Compararea folosește un snapshot al { $remote }. Starea Fetch când a fost cerut: { $status }
panels-swap-endpoints = Schimbare puncte de acces

panels-files-changed =
    { $count ->
        [one] { $count } fișier modificat
        [few] { $count } fișiere modificate
       *[other] { $count } fișiere schimbate
    }

panels-clear-selection-esc = Golirea selecției (Esc)
panels-selected-commit-actions = Acțiuni de commit selectate
panels-interactive-rebase = Rebase interactivă

panels-drop-commits =
    { $count ->
        [one] Elimină { $count } commit
        [few] Elimină { $count } commit-uri
       *[other] Elimină { $count } de commit-uri
    }

panels-commits-selected =
    { $count ->
        [one] { $count } commit selectat
        [few] { $count } commit-uri selectate
       *[other] { $count } commit-uri selectate
    }

panels-select-consecutive-commits-to-see-their = Selectează commit-uri consecutive pentru a vedea modificările lor combinate.
panels-commit-summary = Rezumatul de commit
panels-description = Descriere
panels-no-spelling-suggestions = Fără sugestii de ortografie
