panels-ai-notes = AI note ({ $count })
panels-local-branches = Rami locali
panels-remotes = Remoti
panels-worktrees = Alberi di lavoro
panels-stashes = Stash
panels-patches = Patch
panels-pull-requests = Pull request
panels-issues = Segnalazioni
panels-teams-and-conflict-prevention = Team e prevenzione dei conflitti
panels-tags = Tag
panels-submodules = Sottomoduli
panels-sidebar-sections = Sezioni della sidebar
panels-choose-which-sections-appear-and-set = Scegli quali sezioni visualizzare e imposta il loro ordine. Gli avvisi attivi possono riportare una sezione.

panels-move-section =
    { $direction ->
        [up] Sposta { $section } verso l'alto
       *[down] Sposta { $section } verso il basso
    }

panels-reset-to-default = Ripristina Impostazioni Predefinite
panels-done = Fatto
panels-collapse-panel-ctrl-j = Riduci pannello (Ctrl+J)
panels-agents = Agenti
panels-list = Elenco
panels-loading = Caricamento in corso…
panels-viewing = Visualizzazione
panels-customize-sidebar-sections = Personalizza le sezioni della sidebar
panels-filter-ctrl-alt-f = Filtro (Ctrl + Alt + f)
panels-clean-up-local-branches = Ripulire i rami locali
panels-local-heading = Locale
panels-add-a-remote = Aggiungi un remoto
panels-remote-heading = Remoto
panels-fetch = Fetch { $remote }
panels-remote-details-for = Dettagli del remoto per { $remote }
panels-open-remote = Aprire il remoto: { $remote }
panels-hide-all-remote-branches = Nascondi tutti i { $remote } rami
panels-show-all-remote-branches = Mostra tutti i rami di { $remote }
panels-remove = Rimuovi { $remote }
panels-add-a-new-worktree = Aggiungi un nuovo worktree
panels-worktrees-heading = Alberi di lavoro
panels-main-worktree = Albero di lavoro main
panels-open-worktree = Apri Albero di lavoro
panels-lock-worktree = Blocca Albero di lavoro
panels-unlock-worktree = Sblocca Albero di lavoro
panels-remove-worktree = Rimuovi worktree
panels-remove-worktree-and-delete-branch = Rimuovere worktree ed eliminare ramo…
panels-gitflow-settings = Impostazioni di Gitflow
panels-start-feature = Avvia Funzionalità
panels-start-hotfix = Avvia Hotfix
panels-start-release = Inizia il rilascio

panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] Clicca con il tasto destro per finalizzare questa funzionalità
        [release] Clicca con il tasto destro per finalizzare questo rilascio
       *[hotfix] Clicca con il tasto destro per finalizzare questo hotfix
    }

panels-finish = Completa { $branch }
panels-stop-tracking = Smetti di tracciare { $pattern }
panels-another-user = Un altro utente
panels-you = Tu...
panels-locked-by = Bloccato da { $owner }
panels-unlock = Sbloccare il { $file }
panels-force-unlock = Forza lo sblocco
panels-force-unlock-2 = Forzare lo sblocco
panels-force-unlock-this-file = Forza sbloccare questo file?
panels-remove-the-git-lfs-lock-on = Rimuovere il blocco Git LFS su { $file }?
panels-could-not-verify-git-lfs-locks = Impossibile verificare i blocchi Git LFS.
panels-no-patterns-tracked-yet-right-click = Nessun pattern tracciato ancora. Clicca con il tasto destro su un file per traccarne il tipo con LFS.
panels-stashes-heading = Stash
panels-patches-heading = PATCH
panels-save-uncommitted-changes-as-a-patch = Salvare le modifiche non sottoposte a commit come patch…
panels-apply-a-patch-file = Applicazione di un file di patch…
panels-share-a-private-patch = Condividere una patch privata…
panels-teams-heading = TEAM
panels-checking-for-conflicts = Verifica conflitti…
panels-conflict-prevention-is-off-for-this = La prevenzione dei conflitti è disattivata per questo repository.
panels-merge-target = Obiettivo di Unisci { $target }
panels-last-checked = Ultimo controllo  { $time }
panels-no-conflicts-in-the-committed-changes = Nessun conflitto nelle modifiche già registrate con un commit.
panels-potential-conflicts-in-committed-changes-pick = Potenziali conflitti nelle modifiche effettuate. Scegli un file per confrontare entrambi i suggerimenti.
panels-compare = Confronta
panels-compare-with = Confronta { $file } con { $target }
panels-compare-2 = Confronta { $file } prodotti
panels-tags-heading = Tag
panels-add-submodule = Aggiungi sottomodulo
panels-submodules-heading = Sottomoduli
panels-this-submodule-is-in-sync-with = Questo sottomodulo è sincronizzato con il tuo repository.
panels-this-submodule-is-out-of-sync = Questo sottodiretto non è sincronizzato con il tuo Repository.
panels-your-submodule-directory-has-not-been = La directory dei sottomoduli non è stata inizializzata.
panels-this-submodule-has-a-conflict = Questo sottomodulo ha un conflitto.
panels-inspect-submodule = Ispeziona il sottomodulo
panels-open-submodule = Apri sottomodulo: { $path }
panels-initialize = Inizializzare { $path }
panels-update = Aggiornamento { $path }
panels-delete-this-submodule = Elimina questo sottomodulo
panels-remove-2 = Rimuovi
panels-remove-local-changes-must-be-committed = Rimuovi { $path }? Le modifiche locali devono essere prima sottoposte a commit, stashed o backup.
panels-remove-this-submodule = Rimuovi questo sottomodulo?
panels-upstream-gone = upstream perso
panels-hide-in-the-graph = Nascondi nel grafico
panels-show-in-the-graph = Mostra nel grafico
panels-the-upstream-branch-no-longer-exists = Il ramo upstream { $upstream } non esiste più localmente. Fetch con pruning o imposta un nuovo upstream.
panels-checked-out = Spostato
panels-double-click-to-open-its-worktree = Doppio click per aprire il suo Albero di lavoro
panels-double-click-to-check-out-and = Fare doppio clic per estrarre e avanzare rapidamente il ramo locale se è dietro
panels-double-click-to-checkout = Doppio clic per il checkout

panels-hide-all =
    { $what ->
        [local] Nascondi tutti i rami locali
        [remote] Nascondi tutti i remoti
       *[tag] Nascondi tutti i tag
    }

panels-show-all =
    { $what ->
        [local] Mostra tutti i rami locali
        [remote] Mostra tutti i remoti
       *[tag] Mostra tutti i tag
    }

panels-local = Locale
panels-remote = Remoto
panels-pull-requests-2 = Pull request
panels-teams = Team
panels-expand-panel-ctrl-j = Espandi il pannello (Ctrl+J)
panels-focus-section = Focus { $section } sezione
panels-restore-sidebar-sections = Ripristinare le sezioni della barra laterale
panels-no-matching-files = Nessun file corrispondente.
panels-this-folder-is-empty = Questa cartella è vuota.
panels-loading-files = Caricamento file…
panels-all-changes = Tutte le modifiche
panels-tracked-changes-only = Solo modifiche tracciate
panels-keep-staged-changes = Mantieni le modifiche nell’indice
panels-untracked-files-only = Solo file non tracciati
panels-include-staged-unstaged-and-untracked-files = Includi file nell'indice, file fuori dall'indice e file non tracciati.
panels-new-untracked-files-stay-in-the = I nuovi file non tracciati rimangono nella cartella di lavoro.
panels-stash-changes-and-new-files-while = Stash le modifiche e i nuovi file mantenendo le modifiche nell'indice in posizione.
panels-leave-tracked-edits-and-the-index = Lasciare le modifiche tracciate e l'indice al loro posto.

panels-a-file-with-staged-and-unstaged =
    { "" }
    Un file con modifiche nell'indice e fuori dall'indice appare in entrambi i conteggi.

panels-discard-summary =
    { $count ->
        [one] { $count } file interessato
       *[other] { $count } file interessati
    }

    Nell’indice  { $staged }
    Fuori dall’indice  { $unstaged }
    Non tracciati  { $untracked }{ $overlap }

    Usa Annulla o il backup di scarto nelle Azioni per recuperare i file.

panels-resolve-the-files-to-keep-the = Risolvere i file per mantenere le modifiche riapplicate.
panels-stash-pop-stopped-on-conflicts = Stash pop si è fermato sui conflitti
panels-stash-apply-stopped-on-conflicts = Stash applicare fermato sui conflitti
panels-resolve-the-files-on-the-new = Risolvere i file sul nuovo ramo.
panels-stash-branch-stopped-on-conflicts = Stash branch fermato sui conflitti
panels-pull-completed-with-autostash-conflicts = Pull completato con conflitti autostash
panels-the-upstream-changes-are-on-the = Le modifiche upstream sono sul ramo. Risolvere le modifiche locali che Git ha reapplicato.
panels-other-conflicts-remain = Altri conflitti rimangono
panels-stash-conflicts-resolved = Conflitti di Stash risolti

panels-recovery-summary =
    { $scope ->
        [stash] Percorsi Stash · { $unresolved } non risolti · { $staged } nell'indice · { $unstaged } fuori dall'indice
       *[conflict] Percorsi Conflitto · { $unresolved } non risolti · { $staged } nell'indice · { $unstaged } fuori dall'indice
    }

panels-retained-stash = Stash mantenuto · { $sha }· { $message }
panels-check-stashes-for-the-copy-git = Controllare Stashes per la copia Git salvata dopo il conflitto.
panels-the-original-stash-is-absent-from = Il stash originale è assente dalla lista corrente.

panels-review-resolved-stash-paths =
    { $count ->
        [one] Rivedi { $count } percorso risolto e qualsiasi altra modifica riapplicata prima di eseguire il commit o eliminare lo stash.
       *[other] Rivedi i { $count } percorsi risolti e qualsiasi altra modifica riapplicata prima di eseguire il commit o eliminare lo stash.
    }

panels-review-stash = Recensione di Stash
panels-dismiss = Chiudi
panels-partially-staged = Parzialmente nell’indice
panels-partially-staged-2 = { $path } (Parzialmente nell’indice)

panels-partially-staged-this-file-has-staged =
    { "" }
    Parzialmente in indice · Questo file ha modifiche in indice e fuori indice.

panels-collapse-all = Riduci tutto
panels-expand-all = Espandi tutto

panels-file-changes-in-working-directory =
    { $count ->
        [one] { $count } file di modifica nella directory di lavoro
       *[other] { $count } modifiche di file nella directory di lavoro
    }

panels-view-changes = Visualizza le modifiche
panels-back-to-history = Torna alla Storia
panels-move-to-bottom = Spostare al fondo
panels-move-to-right = Spostare a destra
panels-recompose-with-ai = Ricostruisci con AI
panels-sorted-by-path-click-to-sort = Ordinati per percorso (clicca per ordinare per stato)
panels-sorted-by-status-click-to-sort = Ordinati per stato (clicca per ordinare per percorso)
panels-path = Percorso
panels-tree = Albero
panels-resolve-the-conflicts-or-abort-the = Risolvi i conflitti o annulla l'operazione prima di scartare le modifiche.
panels-checking-discard = Controllare le modifiche da scartare…
panels-review-discard = Scarta revisione
panels-discard-all = Scarta tutto
panels-discard-all-changes = Eliminare tutte le modifiche?
panels-cannot-preview-discard = Impossibile anteprima scartata
panels-check-again = Controlla di nuovo
panels-close = Chiudi
panels-pulled-branch = Ramo tirato
panels-stashed-local-changes = Cambiamenti locali stashati
panels-current-changes = Le modifiche attuali
panels-stashed-changes = Modifiche nello stash
panels-discard-all-changes-2 = Scarta tutte le modifiche

panels-file-changes-on-branch =
    { $count ->
        [one] { $count } file di cambio su
       *[other] { $count } file cambiano su
    }

panels-compose-commits-with-ai = Comporre commit con AI
panels-conflicts-in-progress = Conflitti in corso

panels-file-conflicts-were-found =
    { $count ->
        [one] È stato trovato un conflitto di file
       *[other] Sono stati trovati { $count } conflitti di file
    }

panels-conflicted-files = File in conflitto ({ $count })
panels-mark-all-resolved = Segna tutto come risolto
panels-current = Attuale
panels-incoming = In arrivo
panels-take-current = Usa versione corrente ({ $branch })
panels-take-incoming = Usa versione in arrivo ({ $branch })
panels-open-in-the-merge-tool = Aprire nello strumento di unione
panels-mark-resolved = Marca risolto
panels-filter-changed-files = Filtra file modificati
panels-clear = Cancella
panels-files-shown-of-total = { $label } ({ $shown } di { $total })
panels-unstaged-files = File fuori dall’indice
panels-stage-all-including-hidden = Eseguire il stage di tutte le modifiche, inclusi i file nascosti dal filtro
panels-stage-all = Aggiungi tutto all’indice
panels-stage-all-changes = Aggiungi tutto all’indice
panels-no-unstaged-changes = Nessun file fuori dall'indice
panels-no-unstaged-files-match-the-filter = Nessun file fuori dall'indice corrisponde al filtro
panels-working-directory-clean = Directory di lavoro pulita
panels-stage-file = Aggiungi file all’indice
panels-staged-files = File nell’indice
panels-unstage-all-including-hidden = Rimuovi dall'indice tutte le modifiche, inclusi i file nascosti dal filtro
panels-unstage-all = Rimuovi tutto dall’indice
panels-unstage-all-changes = Rimuovi tutto dall’indice
panels-unstage-file = Rimuovi file dall’indice
panels-no-staged-files-match-the-filter = Nessun file nell'indice corrisponde al filtro
panels-commit = Commit
panels-patch = Patch
panels-stash = Stash
panels-amend-previous-commit-option = Modificare il commit precedente
panels-generate-a-commit-message-with-ai = Generare un messaggio di commit con AI
panels-review-ai-context = Revisione AI Context…
panels-could-not-generate-a-commit-message = Impossibile generare un messaggio di commit. { $error }
panels-copy-error = Errore di copia
panels-ai-settings = Impostazioni di AI
panels-share-your-uncommitted-changes-as-a = Condividi le modifiche non ancora sottoposte a commit come file .patch, senza inviare un branch. I file non tracciati devono essere prima messi in stage, e chiunque può applicarli con GitCraft o git apply.
panels-stash-title = Titolo Stash
panels-name-the-stash-with-ai = Nomina lo stash con AI
panels-commit-options = Opzioni di commit
panels-compose-with-ai = Componi con l'IA
panels-split-your-changes-into-focused-commits = Dividi le tue modifiche in commit focalizzati con AI
panels-explain-the-working-changes-with-ai = Spiegare i cambiamenti di lavoro con l'IA
panels-unavailable = Non disponibile
panels-git-default-key = Chiave predefinita di Git
panels-off = Spento
panels-author = Autore · { $author } recensioni
panels-this-amend-keeps-as-the-author = Questo amend mantiene { $author } come autore.
panels-signing = Firma · { $signing }

panels-effective-git-signing-configuration-for-this =
    Configurazione efficace della firma Git per questo worktree
    { $signing }

panels-reading-git-identity = Lettura dell'identità Git…
panels-push-after-committing = Push dopo il commit
panels-co-authors = Coautori:
panels-adds-a-co-authored-by-line = Aggiunge una riga Co-authored-by per ogni persona (separa più nomi con virgole)
panels-name-email = Nome <email>, …
panels-skip-git-hooks = Saltare gli hooks Git
panels-add-a-signed-off-by-trailer = Aggiungere un trailer Signed-off-by usando la tua identità Git
panels-sign-off-dco = Aggiungi attestazione di origine (DCO, Signed-off-by)
panels-amend-message-only = Modifica solo il messaggio
panels-staged-unstaged-stay = { $staged } in indice · { $unstaged } fuori indice rimangono
panels-commit-includes-the-staged-changes-unstaged = Il Commit include le modifiche in indice. Le modifiche fuori indice e i file non tracciati rimangono nella cartella di lavoro.
panels-scope = Ambito
panels-waiting-for-git = Aspettando Git
panels-no-tracked-changes-for-a-patch = Nessun cambiamento tracciato per una patch
panels-save-patch = Salva patch
panels-no-changes-in-this-scope = Nessun cambiamento in questo ambito

panels-stash-changes-to-files =
    { $count ->
        [one] Stash Modifiche a { $count } File
       *[other] Stash Cambia a { $count } File
    }

panels-resolve-conflicts-to-commit =
    { $count ->
        [one] Risolvi { $count } Conflitto per Commit
       *[other] Risolvi { $count } Conflitti per Commit
    }

panels-commit-and-merge = Commit e Merge
panels-no-changes-to-commit = Nessun cambiamento da commettere
panels-stage-files-to-commit = Stagia File per Commit
panels-type-a-message-to-commit = Inserisci un Messaggio per Commit
panels-amend-previous-commit = Modifica commit precedente
panels-amend-previous-commit-and-push = Modificare il commit e il push precedenti

panels-commit-changes-to-files =
    { $count ->
        [one] Commit delle modifiche a { $count } file
       *[other] Commit delle modifiche a { $count } file
    }

panels-commit-changes-to-files-and-push =
    { $count ->
        [one] Commit delle modifiche a { $count } file e push
       *[other] Commit delle modifiche a { $count } file e push
    }

panels-wait-for-the-running-commit-to = Attendere che il commit in esecuzione finisca prima di eseguire di nuovo il commit.
panels-resolve-and-stage-every-conflicted-file = Risolvi e metti in indice ogni file in conflitto prima di committare.
panels-amend-a-published-commit = Modificare un commit pubblicato?
panels-this-commit-is-already-on-its = Questo Commit è già sul ramo upstream. Modificarlo cambia il suo ID e potrebbe richiedere un force push.
panels-amend-commit = Modifica commit
panels-filter-visible-files = Filtrare i file visibili
panels-retry-folder-load = Riprova caricamento cartella
panels-submodule-at = Sottomodulo a { $commit }
panels-this-path-contains-bytes-outside-utf = Questo percorso contiene byte al di fuori di UTF-8 e non può essere aperto.
panels-loading-commit = Caricamento del commit…
panels-commit-label = Commit:
panels-copy-commit-sha = Copia commit sha
panels-close-esc = Chiudere (Esc)
panels-explain-this-commit-with-ai = Spiega questo commit con AI
panels-verified-signature = Firma verificata
panels-bad-signature = Firma errata
panels-valid-signature-unknown-trust = Firma valida, attendibilità sconosciuta
panels-expired-signature = Firma scaduta
panels-signature-key-expired = Chiave di firma scaduta
panels-signature-key-revoked = Chiave di firma revocata
panels-signature-could-not-be-checked = La firma non è stata verificata
panels-authored-date = autore { $date }
panels-based-on = Basato su
panels-parent = Genitore
panels-more-parents = +{ $count } di più
panels-compare-with-2 = Confronta con
panels-parent-2 = Genitori { $number } · { $sha }
panels-delete-reviewed-stash = Elimina Stash Revisionato
panels-delete-the-saved-copy-after-reviewing = Eliminare la copia salvata dopo aver esaminato i file
panels-resolve-the-conflicts-first = Risolvere prima i conflitti
panels-modified-count = { $count } modificati
panels-added-count = + { $count } aggiunti
panels-deleted-count = − { $count } soppresso
panels-files = File
panels-include-unchanged-files = Includi i file non modificati
panels-browse-every-file-in-this-commit = Sfoglia ogni file in questo commit, inclusi i file che non sono stati modificati
panels-loading-files-2 = Caricamento file…
panels-no-file-changes-to-show = Nessuna modifica da mostrare.
panels-the-stash-or-conflict-state-changed = Lo stato di stash o conflitto è cambiato. Rivedilo prima di eliminarlo.
panels-delete-the-saved-stash-after-reviewing = Eliminare lo stash salvato { $sha } ({ $message }) dopo aver esaminato i file riapplicati?
panels-delete-reviewed-stash-2 = Eliminare lo stash recensito?
panels-delete-stash = Eliminare Stash
panels-resolve-the-current-conflicts-before-deleting = Risolvi i conflitti attuali prima di eliminare lo stash salvato.
panels-compare-with-upstream = Confronta con upstream
panels-viewing-diff-between-a-commit-and = Visualizzare le differenze tra un commit e il WIP
panels-combined-changes = Modifiche combinate
panels-viewing-diff-between-2-commits = Visualizzazione diff tra 2 commit
panels-close-comparison-esc = Chiudi confronto (Esc)
panels-from = Da
panels-to = A
panels-working-directory = Directory di lavoro
panels-copy = Copia { $sha }
panels-the-upstream-is-a-local-branch = L'a monte è un ramo locale.
panels-comparison-uses-a-snapshot-of-fetch = Il confronto utilizza uno snapshot di { $remote }. Stato del Fetch quando è stata richiesta: { $status }
panels-swap-endpoints = Scambia gli endpoint

panels-files-changed =
    { $count ->
        [one] { $count } file modificato
       *[other] { $count } file modificati
    }

panels-clear-selection-esc = Cancellare la selezione (Esc)
panels-selected-commit-actions = Azioni di commit selezionate
panels-interactive-rebase = Rebase Interattivo

panels-drop-commits =
    { $count ->
        [one] Rimuovi { $count } commit
       *[other] Rimuovi { $count } commit
    }

panels-commits-selected =
    { $count ->
        [one] { $count } commit selezionato
       *[other] { $count } commit selezionati
    }

panels-select-consecutive-commits-to-see-their = Selezionare commit consecutivi per vedere le loro modifiche combinate.
panels-commit-summary = Riepilogo del commit
panels-description = Descrizione
panels-no-spelling-suggestions = Nessun suggerimento di ortografia
