commands-select-a-commit-before-creating-a = Selezionare un commit prima di creare un tag.
commands-git-signs-all-tags = Git firma tutti i tag
commands-git-signs-annotated-tags = Git firma i tag annotati
commands-git-tag-signing-is-off = La firma dei tag Git è disattivata
commands-gits-default-key = La chiave predefinita di Git

commands-commit-signing-on-open =
    Commit { $sha }
    { $summary }

    Firma su open · { $signing }

commands-the-local-branch-is-no-longer = Il ramo locale { $name } non è più disponibile.
commands-has-no-upstream-branch-configured = { $name } non ha un ramo upstream configurato.
commands-the-upstream-is-missing-locally-fetch = L'{ $upstream } upstream è mancante localmente. Fetch il suo remoto o aggiorna l'upstream del ramo.
commands-unresolved-gitlink-conflict = Conflitto gitlink non risolto
commands-no-checkout = Nessun checkout disponibile
commands-checkout-has-local-changes = Il checkout ha modifiche locali
commands-checkout-is-clean = Il checkout è pulito
commands-checkout-status-unavailable = Stato checkout non disponibile

commands-path-configured-url-recorded-in-parent =
    Percorso { $file }
    URL configurato { $url }

    Registrato in HEAD genitore { $recorded }
    Staged nell'indice genitore { $staged }
    Checkout { $checked_out }
    { $status }

commands-submodule-details = Dettagli del sottomodulo
commands-leave-empty-to-inspect-only = Lasciare vuoto per ispezionare solo
commands-new-remote-url = Nuovo URL remoto
commands-close = Chiudi
commands-review-url-change = Revisione URL Change
commands-git-will-also-synchronize-the-remote = Git sincronizzerà anche l'URL remoto per questo sottomodulo registrato.
commands-git-will-use-the-new-url = Git userà il nuovo URL la prossima volta che questo sottomodulo verrà inizializzato.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Corrente
    { $url }

    Nuovo
    { $new_url }

    { $sync }
    La revisione registrata e i file di lavoro rimangono invariati.

commands-review-submodule-url-change = Revisione del cambiamento dell'URL del sottomodulo
commands-update-url = Aggiornare l'URL
commands-copied-to-clipboard = Copiato negli appunti

commands-name-already-exists =
    { $kind ->
        [branch] Il ramo { $name } esiste già.
       *[tag] Il tag { $name } esiste già.
    }

commands-create-branch-2 = Crea ramo
commands-create-branch-here = Crea un ramo qui
commands-branch-name = Nome del ramo
commands-create-annotated-tag = Creare tag annotato
commands-create-tag-2 = Crea tag
commands-reading-the-target-commit-and-tag = Lettura delle impostazioni di commit e tag signing di destinazione…
commands-annotation-message = Messaggio di annotazione
commands-annotation-message-optional = Messaggio di annotazione (opzionale)
commands-tag-name = Nome tag
commands-enter-an-annotation-message = Immettere un messaggio di annotazione.
commands-new-branch-name = Nuovo nome del ramo
commands-rename = Rinomina { $name }
commands-rename-2 = Rinomina
commands-create-branch-from-stash = Creare un ramo da stash
commands-stash-changes-and-keep-staged = Crea uno stash mantenendo le modifiche nell’indice
commands-stash-untracked-files-only-2 = Metti nello stash solo i file non tracciati
commands-stash-changes = Stash delle modifiche
commands-stash-title-optional = Titolo stash (opzionale)
commands-set-an-upstream-branch-before-pulling = Impostare un ramo a monte prima di tirare.
commands-choose-the-remote-branch-this-local = Scegliere il ramo remoto da cui questo ramo locale dovrebbe effettuare il pull.
commands-choose-upstream = Scegliere a monte
commands-set-an-upstream-branch = Imposta un ramo upstream?
commands-compare-with-upstream = Confronta con upstream
commands-reading-the-local-and-upstream-branch = Leggere i suggerimenti del ramo locale e upstream…
commands-fetch-a-remote-to-list-its = Fetch un remoto per elencare i suoi rami.
commands-stop-tracking = Smetti di tracciare
commands-remote-branch-2 = Filiale remota
commands-choose-an-upstream-for = Scegli un a monte per { $branch }.
commands-authors = Autori
commands-name-or-email-one-per-line = Nome o email, uno per riga
commands-committer-date-from-utc = Data di commit da (UTC)
commands-committer-date-through-utc = Data del committer (UTC)
commands-file-or-folder-path = Percorso di un file o di una cartella
commands-changes-containing = Modifiche contenenti
commands-added-or-removed-lines-matching-a = Righe aggiunte o rimosse che corrispondono a un'espressione regolare
commands-added-or-removed-text = Testo aggiunto o rimosso
commands-content-search = Ricerca di contenuti
commands-filter-commit-history = Filtra commit history
commands-search-the-selected-branches-across-their = Cerca i rami selezionati nella loro intera storia, inserendo un autore per riga per trovare corrispondenza con uno di essi.
commands-save-filter = Salva il filtro…
commands-enter-at-least-one-history-filter = Inserire almeno un filtro di cronologia prima di salvare.
commands-saved-filters = Filtri salvati…
commands-apply-filters = Applica i filtri
commands-filter-name = Nome del filtro
commands-save-and-apply = Salvare e applicare
commands-save-history-filter = Salvare la cronologia
commands-enter-a-filter-name-of-1 = Immettere un nome filtro da 1 a 80 caratteri.
commands-that-name-already-exists-choose-another = Questo nome esiste già. Scegli un altro nome o rimuovi il filtro salvato.
commands-saved-filter = Filtro salvato
commands-filters-are-saved-for-this-repository = I filtri vengono salvati per questo repository.
commands-saved-history-filters = Filtri della cronologia salvata
commands-delete-saved-filter = Eliminare il filtro salvato
commands-apply-filter = Applicare il filtro
commands-remote-details = Dettagli remoti · { $name }
commands-reading-remote-destinations = Lettura delle destinazioni remote…
commands-fetch = Fetch
commands-tracking-branches = Rami di tracciamento
commands-no-local-branches-track-this-remote = Nessun ramo locale traccia questo remoto.
commands-current = Attuale
commands-tracks = traccia
commands-missing-locally = Mancante localmente
commands-edit-remote = Modificare il remoto
commands-fetch-url = URL Fetch
commands-name = Nome
commands-push-url = URL di push
commands-use-gits-configured-default = Usare il default configurato da Git
commands-save = Salva
commands-enter-a-fetch-url = Inserisci un URL Fetch.
commands-remove = Rimuovere il { $name }?
commands-remove-2 = Rimuovi
commands-the-remote-and-its-remote-tracking = Il repository remoto e i suoi rami di tracciamento remoto vengono rimossi da questo repository.
commands-create-a-new-branch-from = Creare un nuovo ramo da { $start }
commands-create-this-as-a-new-branch = Creare questo come un nuovo ramo dal commit checked-out
commands-folder-for-the-worktree = Cartella per l'albero di lavoro
commands-branch = Ramo
commands-existing-branch-or-a-new-branch = Un ramo esistente o un nuovo nome di ramo
commands-a-worktree-is-a-second-working = Un worktree è una seconda cartella di lavoro per lo stesso repository, con il proprio ramo checked out.
commands-create-worktree = Crea Albero di lavoro
commands-checking-the-folder-and-branch = Controllare la cartella e il ramo…
commands-worktree-already-exists = Worktree esiste già
commands-edit-details = Modifica dettagli
commands-open-worktree = Apri Albero di lavoro
commands-lock = Blocco
commands-lock-worktree = Blocca Albero di lavoro
commands-message-optional = Messaggio (opzionale):
commands-checking-the-folder-and-its-git = Controllare la cartella e il suo stato Git…
commands-review-worktree-removal = Rivedere la rimozione del worktree
commands-could-not-check-worktree = Impossibile controllare worktree

commands-this-worktree-is-locked-unlock-it =
    Questo worktree è bloccato. Sbloccalo dal menu Worktrees prima di rimuoverlo.

    { $path }

commands-worktree-is-locked = Worktree bloccato

commands-the-worktree-folder-is-missing-only =
    La cartella del worktree è mancante. Verrà rimossa solo la sua registrazione obsoleta.

    { $path }

commands-the-git-link-is-missing-the =
    Il collegamento Git è mancante. La cartella e i suoi file verranno mantenuti.

    { $path }

commands-unresolved-conflicts = { " " }· Conflitti irrisolti

commands-staged-unstaged-untracked-deleting-these-changes =
    Nell’indice { $staged } · Fuori dall’indice { $unstaged } · Non tracciati { $untracked }{ $conflicts }

    La cancellazione di queste modifiche richiede una conferma di Force Remove separata.

commands-no-staged-unstaged-or-untracked-changes = Nessun cambiamento nell'indice, fuori dall'indice o non tracciato. La cartella e i suoi file, inclusi i file ignorati, verranno eliminati.
commands-remove-registration = Rimuovi la registrazione
commands-remove-worktree = Rimuovi Worktree
commands-remove-worktree-2 = Rimuovere worktree?

commands-the-branch-will-be-kept =
    { $intro }

    Il ramo verrà mantenuto.

commands-also-delete-the-branch = Eliminare anche il ramo { $branch }
commands-also-delete-from-the-remote = Cancellare anche { $upstream } dal remoto
commands-save-or-discard-open-editor-changes = Salva o scarta le modifiche dell'editor aperte nell'albero di lavoro prima di rimuoverlo.

commands-local-branch-will-also-be-deleted =
    { "" }

    Anche il ramo locale { $branch } verrà eliminato.

commands-remote-branch-will-also-be-deleted = { " " }Anche il ramo remoto { $remote_branch } verrà eliminato.

commands-this-worktree-has-local-changes-force =
    Questo albero di lavoro ha modifiche locali. La rimozione forzata elimina permanentemente la cartella e tutti i file in:

    { $path }

    Le modifiche nell'indice, le modifiche fuori dall'indice, i file non tracciati e i file ignorati in questa cartella verranno persi. Commit o salva tutto ciò che vuoi mantenere prima di continuare.{ $branches }

commands-force-remove = Forza Rimuovi
commands-force-remove-worktree = Rimuovere worktree forzatamente?
commands-path = Percorso
commands-remote-url = URL remoto
commands-reading-revisions-and-working-tree = Lettura delle revisioni e albero di lavoro…
commands-initialize-gitflow = Inizializza Gitflow
commands-update-gitflow-config = Aggiorna Config Gitflow
commands-main-master = Main / Master
commands-develop = Develop
commands-feature-prefix = Prefisso della caratteristica
commands-release-prefix = Prefisso di rilascio
commands-hotfix-prefix = Prefisso dell'hotfix
commands-version-tag-prefix = Versione Tag prefisso
commands-changing-these-prefixes-will-cause-any = Cambiare questi prefissi causerà l'ignoramento da parte di Gitflow di qualsiasi ramo esistente con prefissi diversi.

commands-gitflow-name =
    { $kind ->
        [feature] Nome della funzionalità
        [release] Versione di rilascio
       *[hotfix] Versione di hotfix
    }

commands-gitflow-start =
    { $kind ->
        [feature] Avvia Funzionalità
        [release] Avvia Release
       *[hotfix] Avvia Hotfix
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] Completa Feature· { $name }
        [release] Completa Release· { $name }
       *[hotfix] Completa Hotfix· { $name }
    }

commands-delete-branch = Elimina ramo
commands-tag-message = Tag messaggio
commands-tag-message-2 = messaggio tag
commands-review-finish = Revisione Fine
commands-gitflow-finish-unavailable = Gitflow finish non disponibile
commands-review-gitflow-finish = Revisione Gitflow finish · { $name }

commands-source =
    Fonte· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    In precedenza fusa con { $branch }

commands-merge-into =
    { "" }

    Unisci in { $branch }
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] Completa Feature
        [release] Completa Release
       *[hotfix] Completa Hotfix
    }

commands-reuse-tag-at =
    { "" }
    Riutilizzare il tag { $tag } a { $existing }

commands-create-annotated-tag-on-the-merge =
    { "" }
    Creare il tag annotato { $tag } sul risultato dell'unione.

commands-delete-the-source-branch-after-the =
    { "" }

    Eliminare il ramo sorgente dopo che le fusioni sono riuscite.

commands-keep-the-source-branch =
    { "" }

    Mantieni il ramo sorgente.

commands-optimize-local-git-data-rebuild-the = Ottimizza i dati Git locali, ricostruisci il grafico dei commit o ripulisci i rami obsoleti di tracciamento remoto.
commands-run-garbage-collection = Esegui raccolta rifiuti
commands-run-git-garbage-collection = Eseguire la raccolta dei rifiuti di Git?
commands-git-may-remove-unreachable-objects-according = Git può rimuovere oggetti irraggiungibili in base alla scadenza configurata. Rami nominati, tag e voci stash rimangono disponibili.
commands-run-maintenance = Esegui manutenzione
commands-write-commit-graph = Scrivere il commit graph
commands-fetch-and-prune-remotes = Fetch e pulisci remote
commands-add-a-remote-before-fetching-history = Aggiungere un remoto prima di recuperare la cronologia.
commands-fetch-500-more-commits = Fetch 500 commit in più
commands-fetch-all-history = Fetch tutta la cronologia
commands-download-filtered-objects = Scarica oggetti filtrati
commands-this-repository-already-has-complete-history = Questo repository ha già una cronologia completa.
commands-choose-how-much-to-download-full = La cronologia completa o gli oggetti filtrati possono essere di grandi dimensioni.
commands-no-discarded-changes-to-recover = Nessuna modifica scartata da recuperare.
commands-backup = Backup
commands-recover-discarded-changes = Recupera le modifiche scartate
commands-restores-the-files-and-staging-from = Ripristina i file e lo staging da questo backup. Se le tue modifiche attuali si sovrappongono, Git potrebbe rifiutare il ripristino o segnalare conflitti.
commands-restore = Ripristina
commands-after = Dopo
commands-before = Prima
commands-compare = Confronta
commands-compare-two-versions-of-a-series = Confronta due versioni di una serie di commit, come prima e dopo un rebase.
commands-no-commits-to-compare = Nessun commit da confrontare.
commands-compare-commit-ranges-2 = Confronta gli intervalli di commit: { $before } → { $after }
commands-search-the-last-200-entries = Cerca negli ultimi 200 articoli
commands-pattern-for-example-psd-or-assets = Pattern (ad esempio *.psd o assets/**)
commands-track = Traccia
commands-track-with-git-lfs = Traccia con Git LFS
commands-checking-the-local-cache = Controllare la cache locale…
commands-git-lfs-cache = Cache di Git LFS
commands-git-lfs-found-no-cached-objects = Git LFS non ha trovato oggetti in cache idonei per la pulizia.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
        [one] Git LFS trovato { $count } oggetto in cache per un totale di { $size }.
       *[other] Git LFS trovato { $count } oggetti in cache per un totale di { $size }.
    }
    Revisioni precedenti potrebbero aver bisogno di scaricare nuovamente questi file.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } non ha un endpoint batch Git LFS per verificare questi backup. La cache può essere rivista qui.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    Prima di svuotare la cache, Git LFS verifica che ogni candidato sia salvato su { $remote }. Se la verifica fallisce, la pulizia si interrompe.

commands-review-git-lfs-cache-cleanup-2 = Rivedere la pulizia della cache Git LFS
commands-verify-and-prune = Verifica e pulizia
commands-more-actions = Più azioni
commands-reset-to-this-commit = Resetta { $branch } a questo commit
commands-soft-keep-all-changes = Soft - conserva tutte le modifiche
commands-mixed-keep-working-copy-but-reset = Misto - mantenere la copia di lavoro ma reimpostare l'indice
commands-hard-discard-all-changes = Difficile - scarta tutte le modifiche
commands-reset-to-this-commit-2 = Reset { $branch } a questo commit?
commands-hard-reset-throws-away-all-uncommitted = Il reset hard elimina tutte le modifiche non incluse in un commit. Annulla può riportare il ramo alla posizione precedente, ma non recupera le modifiche scartate.
commands-reset-hard = Esegui reset hard
commands-fast-forward-to = Avanti veloce { $branch } a { $to }
commands-merge-into-2 = Unisci { $branch } in { $into }
commands-rebase-onto = Rebase { $branch } su { $onto }
commands-push-2 = Push { $branch }
commands-move-to-without-a-merge-commit = Spostare { $branch } a { $to } senza un commit di fusione.
commands-merge-into-git-fast-forwards-when = Unire { $branch } in { $into }. Git avanza velocemente quando possibile.
commands-replay-s-commits-on-top-of = Riproduci i commit di { $branch } sopra { $onto }.
commands-send-to-its-configured-push-destination = Invia { $branch } alla sua destinazione push configurata.
commands-runs-in = { " " }Corre nel { $worktree }.
commands-checks-out-in-this-worktree = { " " }Checkout { $branch } in questo worktree.
commands-updates-the-current-worktree = { " " }Aggiorna il worktree corrente.
commands-one-of-the-selected-refs-is = Uno dei refs selezionati non è più disponibile.
commands-one-of-the-selected-branches-changed = Uno dei rami selezionati è cambiato. Controlla i rami correnti e riprova.
commands-check-out-or-first-to-merge = Check out { $target } o { $source } prima di unire o ribasare.
commands-start-a-pull-request-from-into = Avviare una richiesta di pull da { $source } a { $into }
commands-open-the-pull-request-form-with = Aprire il modulo di richiesta di pull con questi rami selezionati.
commands-branch-actions-2 = Azioni Ramo…
commands-checkout-2 = Esegui checkout di { $name }
commands-open-worktree-for = Apri worktree per { $name }
commands-squash-merge-into = Squash merge { $branch } in { $into }
commands-interactive-rebase-onto = Rebase interattivo { $branch } su { $onto }
commands-push-3 = Push { $name }
commands-compare-with-upstream-2 = Confronta con upstream · { $upstream }
commands-pull-fast-forward-only = Tirare { $name } (solo avanzamento rapido)
commands-start-a-pull-request-from = Avviare una richiesta di pull da { $name }
commands-the-hosting-service = Il servizio di hosting
commands-view-pull-request-on = Visualizza la richiesta di pull #{ $number } su { $host }
commands-copy-link-for-pull-request = Copia link per la richiesta di pull #{ $number }
commands-explain-branch-changes-preview = Spiega le modifiche del ramo con l'IA (anteprima)
commands-set-upstream-now-deleted = Imposta Upstream (ora { $upstream }, cancellato)
commands-set-upstream-now = Imposta Upstream ({ $upstream })
commands-create-worktree-from = Creare worktree da { $name }
commands-rename-commit = Rinomina commit
commands-create-tag-here = Crea tag qui
commands-remove-worktree-and-delete = Rimuovi worktree e elimina { $name }…
commands-delete = Cancellare { $name }
commands-delete-2 = Eliminare { $n }?
commands-delete-3 = Elimina
commands-the-branch-label-is-removed-you = L'etichetta del ramo viene rimossa. Puoi annullare questa operazione con Annulla.
commands-delete-and = Cancellare { $branch } e { $upstream }…
commands-delete-and-2 = Cancellare { $branch } e { $upstream }?
commands-the-local-branch-is-removed-undo = Il ramo locale viene rimosso (Annulla lo ripristina) e { $upstream } viene eliminato sul server remoto per tutti.
commands-delete-both = Elimina entrambi
commands-delete-from-the-remote = Eliminare { $branch } dal remoto?
commands-this-removes-the-branch-on-the = Questo rimuove il ramo sul server remoto per tutti.
commands-hide-in-the-graph = Nascondi nel grafico
commands-show-in-the-graph = Mostra nel grafico
commands-solo = Solo
commands-stop-soloing-this-branch = Smetti di soloing questo ramo
commands-pin-to-left = Pin a sinistra
commands-unpin-from-left = Rimuovi da Sinistra
commands-stop-soloing-all-branches = Smettere di soloing tutti i rami
commands-copy-branch-name = Copia nome del ramo
commands-copy-commit-sha = Copia commit sha
commands-copy-link-to-branch = Copia link al ramo
commands-checkout-the-commit-at = Checkout il commit a { $name }
commands-stop-solo = Stop Solo - traduzione
commands-show-annotation = Mostra annotazione
commands-this-tag-has-no-annotation = Questo tag non ha alcuna annotazione.
commands-push-to-remote = Spingere { $name } al remoto
commands-delete-from-remote = Eliminare { $name } dal remoto
commands-delete-from = Eliminare { $tag } da { $remote }?
commands-delete-remote-tag = Eliminare il tag remoto
commands-this-deletes-the-tag-on-the = Questo elimina il tag sul remoto per tutti, ma il tuo tag locale viene mantenuto.
commands-delete-locally = Eliminare { $name } localmente
commands-copy-tag-name = Copia il nome del tag
commands-copy-link-to-this-tag = Copia il link a questo tag
commands-cherry-pick-commit = Applica commit con cherry-pick
commands-revert-commit = Annulla commit
commands-relative-to-parent = Rispetto al genitore { $number }: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } relativo al genitore { $number }?
commands-cherry-pick-merge-against-parent = Applica le modifiche della merge rispetto al genitore { $number } ({ $parent }).
commands-revert-merge-against-parent = Annulla le modifiche della merge rispetto al genitore { $number } ({ $parent }).
commands-cherry-pick = Cherry Pick
commands-revert = Revert
commands-bisect = Bisettura
commands-mark-this-commit-good = Segna questo commit come buono
commands-mark-this-commit-bad = Segna questo commit come errato
commands-skip-this-commit = Salta questo commit
commands-start-bisect-here-bad = Inizia a bisect qui (cattivo)
commands-known-good-commit-branch-or-tag = Commit, ramo o tag noto-buono
commands-start-bisect = Avvia bisettura

commands-squash-commits =
    { $count ->
        [one] Combina { $count } commit
       *[other] Combina { $count } commit
    }

commands-cherry-pick-commits =
    { $count ->
        [one] Applica modifiche da { $count } commit
       *[other] Applica modifiche da { $count } commit
    }

commands-checkout-branch = Filiale di checkout
commands-checkout-this-commit-detached-head = Checkout questo commit (detached HEAD)
commands-this-commit = Questo commit
commands-create-worktree-from-2 = Crea worktree da
commands-create-annotated-tag-here = Crea un tag annotato qui
commands-copy-commit-message = Copia messaggio di commit
commands-copy-link-to-this-commit = Copia il link a questo commit
commands-create-fixup-commit-for-this-commit = Crea un fixup commit per questo commit
commands-commit-the-currently-staged-changes-as = Committa le modifiche attualmente nell'indice come fixup per “{ $summary }”?
commands-create-fixup = Crea Fixup
commands-create-fixup-commit = Creare fixup commit
commands-rebase-onto-this-commit = Rebase { $branch } su questo commit
commands-edit-commit-history = Modifica commit history
commands-create-patch-from-commit = Crea patch da commit
commands-share-a-private-patch = Condividere una patch privata
commands-push-and-start-a-pull-request = Push { $branch } e avvia una pull request
commands-compare-commit-against-working-directory = Confronta commit contro directory di lavoro
commands-copy-branch-name-2 = Copia nome del ramo: { $name }
commands-pin-to-left-2 = Pin a sinistra: { $name }
commands-unpin-from-left-2 = Sblocca { $name } da Sinistra
commands-solo-2 = Solo: { $name }
commands-select-a-commit-on-the-checked = Selezionare un commit sul ramo checked-out

commands-interactive-rebase-children-of =
    { $count ->
        [one] Interactive Rebase { $count } figlio di { $sha }
       *[other] Interactive Rebase { $count } figli di { $sha }
    }

commands-interactive-rebase-from-here = Interactive Rebase { $branch } da qui

commands-recompose-commits-with-ai =
    { $count ->
        [one] Ricomponi { $count } commit da qui con AI
       *[other] Ricomponi { $count } commit da qui con AI
    }

commands-squash-into-the-commit-below = Squash nel commit qui sotto
commands-drop-commit = Rimuovi commit
commands-move-commit-up = Sposta commit su
commands-move-commit-down = Spostare il commit verso il basso
commands-apply-stash = Applicare lo Stash
commands-create-branch-from-stash-2 = Creare un ramo da stash…
commands-edit-stash-message = Modificare stash messaggio
commands-stash-message = Messaggio stash
commands-delete-stash = Eliminare Stash
commands-delete-this-stash = Eliminare questo stash?
commands-copy-stash-sha = Copia stash sha
commands-apply-stashed-file = Applica file stashato
commands-restore-file-from-this-commit = Ripristinare il file da questo commit
commands-replace-in-the-working-folder-with = Sostituire { $file } nella cartella di lavoro con la sua versione da { $sha }?Le sue modifiche attuali sono conservate come backup che puoi ripristinare da Azioni.
commands-restore-this-file = Ripristinare questo file?
commands-unstage = Rimuovi dall’indice
commands-stage = Aggiungi all’indice
commands-stash-file = Metti il file nello stash
commands-discard-changes = Scarta modifiche
commands-discard-unstaged-changes-to-the-rename = Scarta le modifiche fuori dall'indice per { $file }? Il rename rimarrà nell'indice. Puoi annullare questa operazione.
commands-discard-all-changes-to-you-can = Scarta tutte le modifiche per { $file }? Puoi annullare questa operazione.
commands-discard = Scarta
commands-discard-changes-2 = Eliminare le modifiche?
commands-ignore-this-file = Ignora questo file
commands-ignore-all-files-in = Ignora tutti i file in "{ $folder }"
commands-ignore-all-files-with-extension = Ignora tutti i file con estensione { $extension }
commands-ignore = Ignora
commands-ignore-and-stop-tracking = Ignora e interrompi il monitoraggio
commands-track-files-with-git-lfs = Traccia { $extension } file con Git LFS
commands-create-patch-from-file-changes = Creare patch dalle modifiche ai file
commands-delete-file = Elimina file
commands-delete-file-2 = Elimina file
commands-delete-this-file = Eliminare questo file?
commands-permanently-delete-from-the-working-directory = Eliminare definitivamente { $file } dalla directory di lavoro? I contenuti fuori dall’indice o non tracciati andranno persi. Le modifiche nell’indice verranno mantenute.
commands-lock-file = File di blocco
commands-unlock-file = Sblocca il file
commands-track-this-extension-and-require-a = Traccia questa estensione e richiedi un lock
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Apri in Strumento di Diff esterno
commands-open-in-external-merge-tool = Apri in Strumento di unione esterno
commands-copy-file-path = Copia percorso file

commands-stage-files =
    { $count ->
        [one] Aggiungi { $count } file all’area di staging
       *[other] Aggiungi { $count } file all’area di staging
    }

commands-unstage-files =
    { $count ->
        [one] Rimuovi { $count } file dall’area di staging
       *[other] Rimuovi { $count } file dall’area di staging
    }

commands-stash-files =
    { $count ->
        [one] Metti { $count } file nello stash
       *[other] Metti { $count } file nello stash
    }

commands-discard-changes-to-files =
    { $count ->
        [one] Elimina le modifiche a { $count } file
       *[other] Elimina le modifiche a { $count } file
    }

commands-discard-all-changes-to-files =
    { $count ->
        [one] Scarta tutte le modifiche per { $count } file? Puoi annullare questa operazione.
       *[other] Scarta tutte le modifiche per { $count } file? Puoi annullare questa operazione.
    }

commands-delete-files =
    { $count ->
        [one] Eliminare { $count } file
       *[other] Elimina { $count } file
    }

commands-delete-these-files = Eliminare questi file?

commands-permanently-delete-files =
    { $count ->
        [one] Eliminare definitivamente { $count } file dalla directory di lavoro?
       *[other] Eliminare definitivamente { $count } file dalla directory di lavoro?
    }

commands-delete-files-2 = Eliminare i file
commands-copy-file-paths = Copia percorsi di file
commands-copy-file-contents-to-clipboard = Copia il contenuto del file negli appunti
commands-open-in = Apri in { $editor }
commands-open-file-in-default-program = Aprire il file nel programma predefinito
commands-file-history-2 = Cronologia dei file
commands-containing-folder-history = Contenente la cronologia delle cartelle
commands-repo-actions = Azioni del repository
commands-navigation = Navigazione
commands-command-palette = Tavolozza dei comandi
commands-ui = UI
commands-fetch-all = Recupera tutto
commands-pull = Pull
commands-push = Push
commands-create-branch = Crea ramo
commands-checkout = Esegui checkout
commands-switch-branch = Passa a ramo
commands-branch-actions = Azioni Ramo
commands-merge-rebase-fast-forward-compare-branches = merge rebase fast-forward confronta rami drag and drop
commands-create-tag = Crea tag
commands-stash = Stash
commands-stash-and-keep-staged-changes = Crea uno stash mantenendo le modifiche nell’indice
commands-stash-untracked-files-only = Metti nello stash solo i file non tracciati
commands-pop-stash = Stash pop
commands-stage-all-changes = Aggiungi tutto all’indice
commands-unstage-all-changes = Rimuovi tutto dall’indice
commands-discard-all-changes = Scarta tutte le modifiche
commands-reset-hard-all = Resettare tutto
commands-undo = Annulla
commands-redo = Ripeti
commands-focus-commit-message = Messaggio di commit di Focus
commands-view-working-directory-changes-wip = Visualizza le modifiche della directory di lavoro
commands-search-commits = Cerca commit
commands-review-commit-ai-context = Revisione Commit AI Contexto
commands-file-history = Storia del file
commands-history = Cronologia
commands-blame = Blame
commands-open-repo-in-vs-code = Aprire il repository in VS Code
commands-command-line-console = Console a riga di comando
commands-open-external-terminal = Aprire un terminale esterno
commands-folder-explorer-finder = Cartella explorer finder
commands-open-in-file-manager = Apri in File Manager
commands-open-in-external-diff-merge-tool = Apri in Strumento di Diff/Merge esterno
commands-configure-gitflow = Configura Gitflow
commands-configure-lfs = Configurare lfs
commands-initialize-lfs-on-this-repo = Inizializzare LFS su questo repository
commands-prune-lfs-storage = Prune lfs stoccaggio
commands-review-git-lfs-cache-cleanup = Recensione Git LFS Cache Cleanup
commands-configure-commit-signing = Configurare la firma del commit
commands-gpg-ssh-accounts-identity = Identità degli account gpg ssh
commands-add-remote = Aggiungi remoto
commands-set-upstream = Imposta Upstream
commands-add-a-new-worktree = Aggiungi un nuovo worktree
commands-add-submodule = Aggiungi sottomodulo
commands-compare-commit-ranges = Confronta gli intervalli di commit
commands-repository-maintenance = Manutenzione del repository
commands-go-to-head = Vai a HEAD
commands-go-to-line = Vai a Line
commands-next-change = Prossimo cambiamento
commands-previous-change = Modifica precedente
commands-fetch-more-repository-history = Fetch più storico repository
commands-recover-commits-from-reflog = Recupera i commit dal reflog
commands-clean-up-local-branches = Ripulire i rami locali
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello connettore
commands-integrations = Integrazioni
commands-sparse-checkout = Sparse Checkout
commands-new-tab = Nuova scheda
commands-close-tab = Chiudi scheda
commands-reopen-closed-tab = Riapri scheda chiusa
commands-open-tabs-list = Elenco delle schede aperte
commands-jump-to-the-next-open-tab = Passare alla scheda aperta successiva
commands-jump-to-the-previous-open-tab = Passare alla scheda aperta precedente
commands-move-tab-left = Sposta scheda a sinistra
commands-reorder-rearrange = Riorganizza
commands-move-tab-right = Sposta scheda a destra
commands-select-tab-1 = Seleziona la scheda 1
commands-select-tab-2 = Seleziona la scheda 2
commands-select-tab-3 = Seleziona la scheda 3
commands-select-tab-4 = Seleziona la scheda 4
commands-select-tab-5 = Seleziona la scheda 5
commands-select-tab-6 = Seleziona la scheda 6
commands-select-tab-7 = Seleziona la scheda 7
commands-select-tab-8 = Seleziona la scheda 8
commands-select-tab-9 = Seleziona la scheda 9
commands-open-repo = Apri repository
commands-search-for-a-repository-to-open = Cercare un repository da aprire
commands-clone-repo = Clona repository
commands-init-repo = Crea repository
commands-initialize-create = Inizializza crea
commands-open-workspaces = Spazi di lavoro aperti
commands-manage-workspaces = Gestire gli spazi di lavoro
commands-workspace-group-repositories-create-delete-expor = Repository di gruppi di workspace creare eliminare esportare
commands-open-repo-management = Apri gestione repository
commands-repositories-favorites-recent-fetch-all-pull = Repository preferiti recenti fetch all pull all
commands-open-favorite-repo-1 = Aprire il repository preferito 1
commands-open-favorite-repo-2 = Apri Repository Preferito 2
commands-open-favorite-repo-3 = Apri Repository Preferito 3
commands-open-favorite-repo-4 = Apri Repository Preferito 4
commands-open-favorite-repo-5 = Apri Repository Preferito 5
commands-open-favorite-repo-6 = Apri Repository Preferito 6
commands-open-favorite-repo-7 = Apri Repository Preferito 7
commands-open-favorite-repo-8 = Apri Repository Preferito 8
commands-open-favorite-repo-9 = Apri Repository Preferito 9
commands-toggle-command-palette = Attiva/disattiva la tavolozza dei comandi
commands-toggle-left-panel = Attiva/disattiva pannello sinistro
commands-toggle-commit-details-panel = Alterna Pannello Dettagli Commit
commands-in-app-terminal-command-line-console = Console a riga di comando in-app terminal
commands-toggle-terminal-panel = Attiva/disattiva il pannello Terminale
commands-new-terminal-tab = Nuova scheda Terminale
commands-close-terminal-tab = Chiudere la scheda Terminale
commands-next-terminal-tab = Scheda successiva del terminale
commands-previous-terminal-tab = Scheda terminale precedente
commands-select-terminal-tab-1 = Selezionare la scheda Terminale 1
commands-select-terminal-tab-2 = Selezionare la scheda Terminale 2
commands-select-terminal-tab-3 = Selezionare la scheda Terminale 3
commands-select-terminal-tab-4 = Selezionare la scheda Terminale 4
commands-select-terminal-tab-5 = Selezionare la scheda Terminale 5
commands-select-terminal-tab-6 = Selezionare la scheda Terminale 6
commands-select-terminal-tab-7 = Selezionare la scheda Terminal 7
commands-select-terminal-tab-8 = Selezionare la scheda Terminale 8
commands-select-terminal-tab-9 = Selezionare la scheda Terminale 9
commands-increase-zoom = Aumentare lo zoom
commands-decrease-zoom = Riduci Zoom
commands-reset-zoom = Reimposta zoom
commands-toggle-toolbar-labels = Alterna Etichette Barra degli Strumenti
commands-toggle-menus-in-title-bar = Attivare/disattivare i menu nella barra del titolo
commands-switch-theme = Alterna Tema
commands-switch-to-profile = Passa a Profilo
commands-keyboard-shortcuts = Scorciatoie da tastiera
commands-preferences-options = Opzioni delle preferenze
commands-settings = Impostazioni
commands-activity-log = Registro attività
commands-logs = log
commands-filter-the-left-panel = Filtrare il pannello sinistro
commands-toggle-full-screen = Attivare/disattivare schermo intero
commands-global = Globale
commands-repository = Repository
commands-terminal = Terminale
commands-open-a-repository-first = Aprire prima un repository
commands-open-a-files-changes-first = Aprire prima le modifiche di un file
commands-external-comparison-of-saved-commits-ranges = Il confronto esterno di commit salvati, intervalli e stashes non è disponibile, usare il diff in-app per questa selezione.
commands-there-is-no-favorite-repository = Non esiste un repository preferito { $number }.
commands-editor-ide = { $group } editore ide
commands-open-repo-in = Aprire il repository in { $name }
commands-local-branch = Filiale locale di
commands-remote-branch = Filiale remota
commands-tag = Tag
commands-current-choice = corrente
commands-workspace = Area di lavoro

commands-workspace-repositories =
    { $count ->
        [one] { $count } repository
       *[other] { $count } repository
    }

commands-local = Locale
commands-remote = Remoto
commands-branches = Rami
commands-tags = Tag
commands-files = File
commands-search-for-commands-and-actions-e = Cerca comandi e azioni (ad esempio, Apri repository)
commands-search-for-a-branch-to-checkout = Cerca un ramo da checkout
commands-choose-the-source-branch = Scegliere il ramo sorgente
commands-choose-the-target-branch-or-tag = Scegliere il ramo o il tag di destinazione
commands-search-for-a-file-to-view = Cerca un file per visualizzare la sua cronologia / blame
commands-search-for-a-file-to-view-2 = Cerca un file per visualizzare chi ha fatto cosa (cioè il suo blame)
commands-search-for-a-theme-to-switch = Cerca un tema a cui passare
commands-search-for-a-profile-to-switch = Cercare un profilo a cui passare
commands-search-for-a-workspace-to-open = Cerca uno spazio di lavoro da aprire
commands-loading-files = Caricamento file…
commands-no-matches = Nessuna corrispondenza
commands-filter-shortcuts-f = Scorciatoie di filtro ({ $menu } + F)
commands-preview-default-for = Anteprima predefinita per { $command }
commands-reset = Ripristina
commands-press-keys = Premere i tasti…
commands-click-then-press-the-new-keys = Clicca, poi premi le nuove tasti (Esc annulla, Backspace rimuove)
commands-same-scope-conflict = Conflitto di stesso ambito
commands-context-overlap = Sovrapposizione contesto
commands-available-throughout-gitcraft-including-its-text = Disponibile in tutto GitCraft, compresi i suoi campi di testo.
commands-available-throughout-gitcraft-when-a-text = Disponibile in GitCraft quando un campo di testo non ha lo stato attivo.
commands-requires-an-open-repository-editor-shortcuts = Richiede un repository aperto. Le scorciatoie dell'editor hanno la precedenza quando il loro pannello gestisce la tastiera.
commands-controls-the-built-in-terminal-for = Controlla il terminale integrato per il repository attivo.

commands-also-assigned-to =
    { $scope }
    { $hint }

    Assegnato anche a
    { $others }

commands-no-shortcut = Nessuna scorciatoia
commands-default = Predefinito · { $shortcut }
commands-restore-default = Ripristina impostazioni predefinite
commands-cancel = Annulla
commands-default-also-assigned-to = Default assegnato anche a { $overlaps }
commands-built-in = Integrato
commands-select-a-graph-row = Selezionare una riga del grafico
commands-stage-or-unstage-the-file-in = Stagia o destaggia il file nel diff
commands-save-file-edits = Salvare le modifiche al file
commands-custom-shortcuts-need-ctrl-alt-or = Le scorciatoie personalizzate richiedono Ctrl, Alt o il modificatore della piattaforma (o un tasto F).
commands-arrow-keys-or-j-k = ↑ / ↓ o J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = Selezionare la prima o l'ultima riga del grafico caricato
commands-clear-the-graph-selection-or-close = Cancellare la selezione del grafico o chiudere la visualizzazione attiva
commands-commit-from-the-summary-or-description = Commit dal riepilogo o dalla descrizione

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    Modifiche che verranno applicate a { $file } (+ ripristina una riga, - rimuove una riga)

    { $changes }

commands-discard-preview-limited = Anteprima abbreviata. L'azione include l'intera selezione.
commands-select-the-line-in-the-file-editor = Selezionare la riga nell'editor di file, quindi la riga successiva
commands-insert-a-line-below-or-above-in-the = Inserisci una riga sotto o sopra nell'editor di file
commands-indent-or-outdent-lines-in-the-file = Rientro o rientro delle righe nell'editor di file
commands-expand-or-shrink-the-selection-in-the = Espandere o ridurre la selezione nell'editor di file

commands-discard-inverse-with-mode =
    Scartare queste righe in { $file } inverte anche il seguente cambio di modalità di file.
    { $mode }

    Linee da ripristinare (+) o rimuovere (-)
    { $changes }
