core-system-could-not-identify-the-discarded-changes = Impossibile identificare le modifiche scartate.
core-system-choose-a-gitcraft-discard-backup = Scegli un backup di GitCraft discard.
core-system-this-discard-backup-is-no-longer = Questo backup scartato non è più disponibile.
core-system-could-not-read-the-files-in = Impossibile leggere i file in questo backup di ripristino.
core-system-there-are-no-files-in-this = Non ci sono file in questo backup di ripristino.
core-system-the-files-have-changed-since-the = I file sono stati modificati dopo il ripristino. Salvare le modifiche prima di ripristinare questo backup.
core-system-an-untracked-file-would-be-overwritten = Un file non tracciato verrebbe sovrascritto. Spostalo prima di ripristinare questo backup.

core-system-could-not-reset-the-working-files =
    { $message }
    Impossibile resettare i file di lavoro dopo il fallimento del recupero.: { $detail }
    Il backup è ancora disponibile.

core-system-could-not-start = Impossibile avviare { $program }: { $error }
core-system-choose-an-editor-executable = Scegli un editor eseguibile.
core-system-the-executable-was-not-found-browse = L'eseguibile non è stato trovato. Sfogliare il percorso completo o utilizzare un comando su PATH.
core-system-this-editor-has-no-launcher-on = Questo editor non ha un launcher su questa piattaforma.
core-system-via-launch-services-use-open-sample = { $app } tramite Launch Services. Utilizzare Open sample per verificare.
core-system-the-launcher-was-not-found-on = Il launcher { $cmd } non è stato trovato in PATH. Scegli un eseguibile personalizzato se l'editor è installato.
core-system-could-not-create-a-temporary-folder = Impossibile creare una cartella temporanea: { $error }
core-system-could-not-write-the-sample-file = Impossibile scrivere il file di esempio: { $error }
core-system-the-temporary-folder-path-is-not = Il percorso della cartella temporanea non è valido UTF-8.
core-system-choose-the-editor-executable-in-preferences = Scegliere l'editor eseguibile in Preferenze > Strumenti esterni.
core-system-choose-a-supported-editor-in-preferences = Scegliete un editor supportato in Preferenze > Strumenti esterni.
core-system-editor-launcher-wasnt-found = Editor launcher { $cmd } non è stato trovato.
core-system-editor-launcher-wasnt-found-choose-its = Il launcher dell'editor { $cmd } non è stato trovato. Scegli il suo eseguibile in Preferenze > Strumenti esterni.
core-system-could-not-open = Impossibile aprire { $app }: { $stderr }
core-system-choose-the-terminal-executable-in-preferences = Scegliere l'eseguibile del terminale in Preferenze > Strumenti esterni.
core-system-choose-a-supported-terminal-in-preferences = Scegliere un terminale supportato in Preferenze > Strumenti esterni.
core-system-no-terminal-launcher-found-choose-one = Nessun lanciatore di terminale trovato. Scegliene uno in Preferenze > Strumenti esterni.
core-system-git-bash-wasnt-found-next-to = Git Bash non è stato trovato accanto all'eseguibile Git configurato.
core-system-custom-flags-contain-an-unclosed-quote = Le flag personalizzate contengono una virgoletta non chiusa.
core-system-this-file-has-no-changes-to = Questo file non ha modifiche da esportare.
core-system-there-are-no-uncommitted-changes-to = Non ci sono cambiamenti non ancora sottoposti a commit da inserire in una patch (i nuovi file devono essere prima messi in stage).
core-system-merge-commits-cannot-be-exported-as = I commit di fusione non possono essere esportati come patch di cassetta postale.
core-system-the-patch-series-exceeds-the-64 = La serie di patch supera il limite di esportazione di 64 MB. Seleziona meno commit.
core-system-the-patch-contains-a-path-that = La patch contiene un percorso che non è valido UTF-8.
core-system-git-could-not-list-all-paths = Git non è riuscito a elencare tutti i percorsi nella patch.
core-system-git-could-not-identify-both-paths = Git non è riuscito a identificare entrambi i percorsi in un file rinominato.
core-system-no-paths-found-in-the-patch = Nessun percorso trovato nella patch.
core-system-could-not-open-the-git-commit = Impossibile aprire il modello di commit Git: { $error }
core-system-git-commit-templates-must-be-text = I modelli di commit Git devono essere di testo sotto i 64 KB.
core-system-the-git-commit-template-is-not = Il modello di commit Git non è UTF-8.
core-system-select-a-regular-file = Selezionare un file normale
core-system-could-not-read-the-patch-for = Impossibile leggere la patch per la revisione: { $error }
core-system-the-temporary-patch-path-contains-unsupported = Il percorso della patch temporanea contiene caratteri non supportati.
core-system-could-not-read-the-patch-preview = Impossibile leggere l'anteprima della patch: { $error }
core-system-the-file-summary-is-unavailable-for = Il riepilogo del file non è disponibile per questa casella di posta. Git decodificherà i messaggi quando li importerai.
core-system-the-patch-file-changed-after-you = Il file patch è cambiato dopo che lo hai rivisto. Apri nuovamente la anteprima prima di applicare.
core-system-could-not-read-the-patch-file = Impossibile leggere il file della patch: { $error }
core-system-the-patch-filename-contains-unsupported-characte = Il nome del file della patch contiene caratteri non supportati.
core-system-finish-or-abort-the-current-git = Terminare o annullare l'operazione Git corrente prima di importare una patch di cassetta postale.
core-system-the-saved-path-is-a-file = Il percorso salvato è un file. Scegli la cartella del repository.
core-system-the-repository-folder-could-not-be = La cartella del Repository non è stata trovata.
core-system-could-not-open-the-repository-folder = Impossibile aprire la cartella del Repository. { $error }
core-system-enter-each-range-as-base-tip = Inserisci ogni intervallo come base..tip, usando due ID di commit, rami o tag.
core-system-git-could-not-resolve-to-a = Git non è riuscito a risolvere { $reference } in un commit.
core-system-conflict-prevention-is-off-while-is = La prevenzione dei conflitti è disattivata mentre { $head } è estratto.
core-system-no-branch-matches-this-repositorys-base = Nessun ramo corrisponde ai rami base di questo repository.
core-system-no-target-branch-to-compare-with = Nessun ramo di destinazione con cui confrontarsi.
core-system-git-could-not-resolve-both-commits = Git non è riuscito a risolvere entrambi i commit per l'anteprima.
core-system-git-reported-a-merge-conflict-without = Git ha segnalato un conflitto di fusione senza nominare un file.
core-system-the-displayed-diff-has-changed-refresh = Il diff visualizzato è cambiato. Aggiornalo e seleziona nuovamente la modifica.
core-system-partial-staging-requires-utf-8-text = Lo staging parziale richiede testo UTF-8. Stagia l'intero file per preservarne l'encoding originale.
core-system-that-change-is-no-longer-there = Questa modifica non è più presente. Il file è cambiato; riprova.
core-system-invalid-hunk-header = Intestazione hunk non valida
core-system-invalid-old-hunk-range = Gamma di vecchi pezzi non valida
core-system-invalid-new-hunk-range = Nuovo hunk range non valido
core-system-hunk-at-line-did-not-apply = Il hunk alla linea { $start } non è stato applicato
core-system-hunk-range-overflow = Overflow di intervallo di hunk
core-system-the-temporary-index-path-is-not = Il percorso dell'indice temporaneo non è valido UTF-8.
core-system-the-original-path-already-exists-move = Il percorso originale esiste già. Spostalo prima di stashare il rename.
core-system-could-not-open-a-temporary-rename = Impossibile aprire una patch di rinomina temporanea.
core-system-there-are-no-unstaged-changes-to = Non ci sono modifiche fuori dall'indice da scartare.
core-system-the-rename-or-its-working-file = Il file di lavoro o il nome sono stati modificati. Aggiorna e riprova.
core-system-git-kept-the-snapshot-in-stashes = Git ha mantenuto l'istantanea in Stashes prima che la pulizia non riuscisse. { $message }
core-system-there-are-no-untracked-files-to = Non ci sono file non tracciati da stashare.
core-system-could-not-read-all-untracked-paths = Impossibile leggere in modo sicuro tutti i percorsi non tracciati.
core-system-an-untracked-file-overlaps-a-staged = Un file non tracciato si sovrappone a una cancellazione nell'indice. Commit o destaggia prima quella cancellazione.
core-system-the-displayed-diff-changed-refresh-it = Il diff visualizzato è cambiato. Aggiornalo e seleziona di nuovo la modifica.
core-system-the-selected-hunk-is-unavailable = L'hunk selezionato non è disponibile.
core-system-the-selected-change-overlaps-staged-changes = La modifica selezionata si sovrappone a modifiche nell'indice. Stashare il file o destaggia prima le modifiche sovrapposte.
core-system-no-changed-lines-were-selected = Non sono state selezionate linee modificate.
core-system-the-selection-was-saved-to-the = La selezione è stata salvata nello stash. Git non è riuscito a rimuoverla dalla cartella di lavoro: { $error }
core-system-the-file-is-too-large-for = Il file è troppo grande per l'anteprima del formato.
core-system-utf-8-with-bom = UTF-8 con BOM
core-system-no-line-endings = Nessuna fine di linea
core-system-git-could-not-verify-the-file = Git non è riuscito a verificare l'attributo working-tree-encoding del file.
core-system-git-specifies-a-working-tree-encoding = Git specifica una codifica di albero di lavoro per questo file. Rivedi .gitattributes prima di convertirlo in UTF-8.
core-system-the-file-changed-outside-this-editor = Il file è stato modificato al di fuori di questo editor. La tua bozza è stata mantenuta. Riapri il file e confrontalo prima di salvarlo.
core-system-file-has-no-parent-directory = Il file non ha una directory genitore.
core-system-file-has-no-name = Il file non ha nome
core-system-the-file-resolves-outside-this-repository = Il file viene risolto al di fuori di questo repository e non può essere salvato qui.
core-system-the-file-resolves-into-the-repositorys = Il file viene risolto nei metadati Git del repository e non può essere salvato qui.
core-system-the-resolved-path-is-not-valid = Il percorso risolto non è UTF-8 valido e i relativi attributi non possono essere verificati.
core-system-could-not-verify-the-git-lfs = Impossibile verificare il blocco Git LFS per { $file }: { $error }
core-system-lock-with-git-lfs-before-editing = Bloccare { $file } con Git LFS prima di modificarlo.
core-system-the-output-format-or-destination-changed = Il formato di output o la destinazione è cambiato dopo la anteprima. Rivedi nuovamente il formato del file prima di salvare.
core-system-existing-bytes-cannot-be-decoded = I byte esistenti non possono essere decodificati con questa codifica. Scegli la codifica corretta del Repository o converti esplicitamente il testo rivisto in UTF-8; il file originale è stato mantenuto.
core-system-reload-the-file-history-to-continue = Ricaricare la cronologia dei file per continuare.
core-system-this-history-position-is-invalid = Questa posizione della cronologia è non valida.
core-system-choose-a-commit-to-blame = Scegli un commit da blameare.
core-system-could-not-read-this-file-for = Impossibile leggere questo file per blame
core-system-this-file-exceeds-the-2-mb = Questo file supera il limite di blame di 2 MB. Aprilo in un editor esterno.
core-system-this-file-exceeds-the-100-000 = Questo file supera il limite di blame di 100000 righe.
core-system-is-not-a-file-in-this = "{ $file }" non è un file in questo repository
core-system-could-not-read-this-file-it = Impossibile leggere questo file. Potrebbe essere stato spostato o rimosso.
core-system-this-file-is-too-large-to = Questo file è troppo grande per essere copiato.
core-system-this-is-a-binary-file-so = Questo è un file binario, quindi non può essere copiato come testo.
core-system-git-version-check-timed-out = Il controllo della versione di Git è scaduto.
core-system-git-could-not-start-requirement = GitCraft richiede Git 2.38 o successivo. Git non è riuscito ad avviarsi. Controlla Preferenze > Sperimentale > Git Executable.
core-system-git-is-too-old = GitCraft richiede Git 2.38 o versioni successive. L'eseguibile configurato riporta Git { $version }.
core-system-git-reported-no-version = GitCraft richiede Git 2.38 o versioni successive. L'eseguibile configurato non ha riportato una versione di Git.
core-system-history-filters-must-be-at-most = I filtri della cronologia devono essere di massimo 4096 byte e non possono contenere caratteri NUL.
core-system-enter-dates-in-yyyy-mm-dd = Inserisci le date nel formato YYYY-MM-DD.
core-system-the-end-date-must-be-on = La data di fine deve essere uguale o successiva alla data di inizio.
core-system-choose-a-supported-content-search-mode = Scegliere una modalità di ricerca dei contenuti supportata.
core-system-enter-a-repository-relative-path-using = Inserisci un percorso relativo al repository usando le barre diagonali.
core-system-a-git-read-stopped-unexpectedly = Una lettura Git si è interrotta inaspettatamente
core-system-git-status-read-stopped-unexpectedly = La lettura dello stato Git si è interrotta inaspettatamente
core-system-file-mode-changed = Modalità di file cambiata da { $old } a { $new }
core-system-partial-changes-and-text-patch-export = Modifiche parziali ed esportazione patch di testo richiedono contenuti patch UTF-8. Stagia l'intero file per preservare i suoi byte originali, o convertilo esplicitamente in UTF-8 prima.
core-system-large-diff-use-the-virtualized-comparison = Large diff: usa il confronto virtualizzato o le azioni full-file.
core-system-binary-file = File binario
core-system-history-changed-reload-the-repository-to = La cronologia è cambiata; ricaricare il repository per continuare.
core-system-could-not-create-a-cancellable-git = Impossibile creare un lavoro Git cancellabile: { $error }
core-system-could-not-start-git = Impossibile avviare git: { $error }
core-system-could-not-read-the-selected-git = Impossibile leggere il puntatore Git LFS selezionato. Aggiorna il file e riprova.
core-system-the-lfs-pointer-changed-refresh-the = Il puntatore LFS è cambiato. Aggiorna il file e controlla il nuovo ID dell'oggetto.
core-system-git-lfs-kept-the-pointer-because = Git LFS ha mantenuto il puntatore perché non è stato possibile memorizzare l'oggetto nella cache.
core-system-the-working-copy-no-longer-has = La copia di lavoro non ha più questo puntatore. Il contenuto del file esistente è stato mantenuto.
core-system-this-pointer-uses-a-git-lfs = Questo puntatore usa un'estensione Git LFS. Ripristinalo con la configurazione Git LFS del repository.
core-system-the-pointer-differs-from-the-current = Il puntatore differisce dal commit corrente o dalla versione nell'indice. Rivedi il file prima di ripristinarlo.
core-system-the-working-pointer-is-unavailable = Il puntatore di lavoro non è disponibile.
core-system-the-working-pointer-changed-review-the = Il puntatore di lavoro è cambiato. Rivedere il file prima di ripristinarlo.
core-system-git-lfs-did-not-report-a = Git LFS non ha segnalato una cache locale.
core-system-download-the-git-lfs-object-before = Scaricare l'oggetto Git LFS prima di sostituire il puntatore della copia di lavoro.
core-system-the-cached-lfs-object-is-larger = L'oggetto LFS nella cache è più grande della dimensione esaminata.
core-system-the-cached-lfs-object-failed-verification = L'oggetto LFS nella cache non ha superato la verifica. Il puntatore di lavoro è stato mantenuto.
core-system-the-working-pointer-changed-while-reading = Il puntatore di lavoro è cambiato durante la lettura dell'oggetto nella cache.
core-system-repository-scan-canceled = Scansione del Repository annullata.
core-system-could-not-scan-this-folder = Impossibile scansionare questa cartella: { $error }
core-system-branch-is-required = È richiesto il ramo { $branch }

core-system-gitflow-name-is-required =
    { $kind ->
        [feature] Il nome della funzione è obbligatorio
        [release] Il nome è obbligatorio
       *[hotfix] Il nome dell'hotfix è obbligatorio
    }

core-system-unknown-gitflow-branch-type = Tipo di ramo Gitflow sconosciuto

core-system-gitflow-branch-required-to-start =
    { $kind ->
        [feature] Il ramo { $branch } è necessario per avviare una funzionalità
        [release] Il ramo { $branch } è richiesto per avviare un rilascio
       *[hotfix] Il ramo { $branch } è necessario per avviare un hotfix
    }

core-system-unknown-gitflow-branch-type-2 = Tipo di ramo Gitflow sconosciuto.
core-system-the-tag-is-invalid = Il tag { $tag } è invalido.
core-system-tag-exists-and-does-not-point = Il tag { $tag } esiste e non punta a un commit.

core-system-gitflow-branch-required-to-finish-this =
    { $kind ->
        [feature] Il ramo { $branch } è necessario per completare questa funzionalità.
        [release] Il ramo { $branch } è necessario per completare questo rilascio.
       *[hotfix] Il ramo { $branch } è necessario per completare questo hotfix.
    }

core-system-the-target-branch-is-checked-out = Il ramo di destinazione { $branch } viene checked out in { $path }.
core-system-tag-already-exists-and-does-not = Il tag { $tag } esiste già e non corrisponde a questa operazione non completata.

core-system-gitflow-nothing-to-finish =
    { $kind ->
        [feature] Nessuna caratteristica da completare
        [release] Nessun rilascio per finire
       *[hotfix] Nessun hotfix per finire
    }

core-system-branch-is-required-to-finish-feature = È richiesto il ramo { $branch } per completare la feature.

core-system-gitflow-branch-required-to-finish =
    { $kind ->
        [feature] Il ramo { $branch } è necessario per completare la funzione
        [release] Il ramo { $branch } è necessario per completare il rilascio
       *[hotfix] Il ramo { $branch } è necessario per completare l'hotfix
    }

core-system-a-default-branch-could-not-be = Non è stato possibile determinare un ramo predefinito. La pulizia del ramo necessita di un ramo predefinito con cui confrontarsi.
core-system-git-returned-an-incomplete-branch-record = Git ha restituito un record di ramo incompleto.
core-system-could-not-inspect-gitmodules = Impossibile ispezionare .gitmodules: { $error }
core-system-gitmodules-must-be-a-regular-file = .gitmodules deve essere un file regolare.
core-system-could-not-read-gitmodules = Impossibile leggere .gitmodules: { $error }
core-system-gitmodules-exceeds-the-1-mib-review = .gitmodules supera il limite di revisione di 1 MiB.
core-system-the-path-is-no-longer-listed = Il percorso non è più elencato in .gitmodules.
core-system-more-than-one-submodule-uses-this = Più di un sottomodulo usa questo percorso in .gitmodules.
core-system-enter-a-remote-url-or-path = Immettere un URL remoto o un percorso senza caratteri di controllo.
core-system-could-not-resolve-repository-folder = Impossibile risolvere la cartella del repository: { $error }
core-system-resolve-the-linked-submodule-folder-before = Risolvere la cartella del sottomodulo collegato prima di aggiornare il suo URL.
core-system-gitmodules-changed-since-this-review-open = .gitmodules è stato modificato da questa revisione. Apri nuovamente i dettagli del sottodiretto.
core-system-this-revision-uses-git-lfs = Questa revisione utilizza Git LFS. Installa Git LFS, esegui git lfs install, quindi riprova il checkout.
core-system-git-lfs-version-check-timed-out = Il controllo della versione di Git LFS è scaduto.
core-system-could-not-check-the-target-tree = Impossibile controllare l'albero di destinazione per gli attributi Git LFS.
core-system-could-not-read-the-target-trees = Impossibile leggere gli attributi Git LFS dell'albero di destinazione.
core-system-git-lfs-configuration-check-timed-out = Timeout del controllo della configurazione Git LFS.
core-system-git-lfs-did-not-report-its = Git LFS non ha riportato la sua posizione di cache.
core-system-cache-cleanup-is-unavailable-for-a = La pulizia della cache non è disponibile per una directory di archiviazione Git LFS personalizzata o condivisa.
core-system-git-lfs-returned-an-unrecognized-cache = Git LFS ha restituito un candidato di cache non riconosciuto. Aggiorna Git LFS e riprova.
core-system-a-git-lfs-cache-object-points = Un oggetto cache Git LFS punta fuori dalla sua posizione prevista.
core-system-git-lfs-returned-incomplete-cache-details = Git LFS ha restituito dettagli incompleti della cache. Aggiorna Git LFS e riprova.
core-system-git-returned-incomplete-lockable-attributes = Git restituiva attributi bloccabili incompleti.
core-system-the-git-lfs-lock-server-did = Il server di blocco Git LFS non rispondeva.
core-system-the-git-lfs-server-did-not = Il server Git LFS non ha restituito la proprietà del blocco verificata.
core-system-missing-git-lfs-lock-id = Mancante ID di blocco Git LFS.
core-system-missing-git-lfs-lock-path = Percorso di blocco Git LFS mancante.
core-system-an-ignore-rule-must-be-a = Una regola di ignorare deve essere una singola riga di testo.
core-system-could-not-read-gitignore-its-contents = Impossibile leggere .gitignore; il suo contenuto è stato mantenuto: { $error }
core-system-this-gitignore-contains-binary-or-unsupported = Questo file .gitignore contiene dati codificati binari o non supportati. Il suo contenuto è stato mantenuto.
core-system-choose-an-empty-folder-for-a = Scegliere una cartella vuota per un nuovo repository. I file esistenti non sono stati modificati.
core-system-repository-created-but-git-lfs-setup = Repository creato, ma la configurazione Git LFS non è terminata: { $message }. Controlla l'installazione di Git LFS e l'hook pre-push esistente, quindi riprova ad inizializzare LFS nelle preferenze del repository.
core-system-text-cannot-be-saved-as = Questo testo non può essere salvato come { $encoding }. Salva come UTF-8 per preservare tutti i caratteri.
core-system-set-your-name-and-email-profiles = Imposta prima il tuo nome e la tua email (Profilo o Account).
core-system-a-gpg-passphrase-cannot-contain-line = Una passphrase GPG non può contenere interruzioni di riga.
core-system-the-key-was-created-but-could = La chiave è stata creata ma non è stata trovata successivamente.
core-system-no-public-key-found-for = Nessuna chiave pubblica trovata per { $key }
core-system-the-backup-files-or-git-operation = I file di backup o l'operazione Git sono stati modificati. Rivedere i candidati prima di eliminarli.
core-system-gitcraft-is-closing = GitCraft sta chiudendo.
core-system-request-cancelled = Richiesta cancellata
core-system-the-request-timed-out = La richiesta è scaduta.
core-system-read-cancelled-or-timed-out = Lettura annullata o scaduta
core-system-git-command-timed-out-review-the = Il comando Git è scaduto. Rivedi lo stato del repository prima di riprovare.
core-system-git-read-cancelled-or-timed-out = Lettura di Git annullata o timeout
core-system-git-output-exceeded-the-read-budget = L'output di Git ha superato il budget di lettura
core-system-these-commits-include-a-merge-interactive = Questi commit includono un merge. Il rebase interattivo sui commit di merge non è supportato.
core-system-could-not-locate-the-repositorys-git = Impossibile individuare la directory Git del repository.
core-system-finish-or-abort-the-current-replay = Completa o annulla la riproduzione corrente prima di iniziare un altro piano.
core-system-each-replay-step-must-identify-a = Ogni passaggio di replay deve identificare un commit dal suo hash completo.
core-system-a-replay-command-must-be-one = Un comando di riproduzione deve essere una riga non vuota di massimo 8192 byte.
core-system-the-replay-plan-contains-a-merge = Il piano di riproduzione contiene un commit di merge. Cherry-pickalo individualmente per scegliere un genitore.
core-system-could-not-prepare-a-merge-conflict = Impossibile preparare un conflitto di merge. { $error }
core-system-the-folder-doesnt-exist = La cartella { $path } non esiste
core-system-is-not-a-git-repository = { $path } non è un repository Git
core-system-the-selected-commit-is-no-longer = Il commit selezionato non è più disponibile.
core-system-the-selected-commit-is-invalid = Il commit selezionato è invalido.
core-system-this-repositorys-remote-isnt-on-a = Il repository remoto non è su un servizio connesso ({ core-hosting-settings }).
core-system-enter-a-folder-name-without-parent = Immettere un nome di cartella, senza directory principali.
core-system-no-available-clone-folder-name-was = Nessun nome di cartella clone disponibile. Scegli un nome diverso o una cartella principale.
core-system-enter-a-repository-url-or-path = Immettere un URL o un percorso di archiviazione, senza opzioni di comando.
core-system-use-a-single-valid-folder-name = Utilizzare un singolo nome di cartella valido all'interno della cartella principale selezionata.
core-system-folder-already-exists-try = La cartella { $name } esiste già. Prova { $available }.
core-system-lfs-required-history-downloaded = { core-system-this-revision-uses-git-lfs } La cronologia Git è stata scaricata in { $folder }.
core-system-the-repository-was-cloned-but-its = Il repository è stato clonato, ma i suoi submodule non sono stati inizializzati.: { $message }
core-system-the-repository-was-cloned-but-the = Il repository è stato clonato, ma il sparse checkout non è stato impostato.: { $message }
core-system-settings-path-has-no-parent = Il percorso delle Impostazioni non ha un genitore
core-system-invalid-preferences-were-preserved-in = Le preferenze non valide sono state conservate nel { $saved }.
core-system-could-not-read-the-existing-preferences = Impossibile leggere { $path }: { $error }. Le preferenze esistenti sono state mantenute.
core-system-restored-preferences-from-the-last-readable = Ripristinate le preferenze dall'ultimo backup leggibile.
core-system-no-readable-backup-was-available = { $warning } Nessun backup leggibile disponibile.
core-system-preferences-must-be-a-json-object = Le preferenze devono essere un oggetto JSON.
core-system-preferences-on-disk-are-invalid-restart = Le preferenze sul disco sono invalide. Riavvia per recuperarli prima di salvarli.
core-system-could-not-lock-the-preferences = Impossibile bloccare le preferenze: { $error }
core-system-failed-to-open-path = Impossibile aprire il percorso
core-system-failed-to-open = Impossibile aprire: { $error }
core-system-the-stash-message-contains-an-invalid = Il messaggio di stash contiene un carattere non valido.
core-system-git-could-not-resolve-the-stash = Git non è riuscito a risolvere il percorso di stash.
core-system-this-repository-does-not-have-a = Questo repository non ha un log di stash supportato da file che GitCraft possa modificare in modo sicuro.
core-system-could-not-lock-the-stash-list = Impossibile bloccare la lista di stash: { $error }
core-system-that-stash-no-longer-exists = Questo stash non esiste più.
core-system-the-selected-stash-moved-refresh-and = Il stash selezionato è stato spostato. Aggiorna e riprova.
core-system-the-stash-log-is-incomplete = Il log dello stash è incompleto.
core-system-the-stash-log-entry-has-no = L'entry del log dello stash non ha un campo messaggio.
core-system-the-stash-order-changed-refresh-and = L'ordine di stash è cambiato. Aggiorna e riprova.
core-system-the-repository-window-has-closed = La finestra del repository è chiusa.
core-system-paste-at-most-256-kb-at = Incolla un massimo di 256 KB alla volta nel terminale.
core-system-that-terminal-has-closed = Quel terminale è chiuso
core-system-terminal-input-is-busy-or-closed = L'ingresso del terminale è occupato o chiuso. Attendere prima di inviare ulteriori input.
core-system-the-update-feed-names-an-invalid = Il feed di aggiornamento indica una versione non valida.
core-system-the-newest-release-has-no-update = La versione più recente non ha aggiornamenti per questa piattaforma.
core-system-the-update-feed-has-an-invalid = Il feed di aggiornamento ha un indirizzo di download non valido.
core-system-the-update-feed-has-an-insecure = Il feed di aggiornamento ha un indirizzo di download non sicuro.
core-system-the-update-signature-is-malformed = La firma dell'aggiornamento è malformata.
core-system-the-update-public-key-is-invalid = La chiave pubblica di aggiornamento è invalida.
core-system-the-updates-signature-doesnt-match-it = La firma dell'aggiornamento non corrisponde. Non è stato installato.
core-system-the-update-is-signed-for-version = L'aggiornamento è firmato per la versione { $signed }, non { $version }.
core-system-this-copy-was-installed-from-a = Installare il pacchetto DEB o RPM più recente da GitHub Releases (versioni di GitHub).
core-system-updates-arent-available-on-this-platform = Gli aggiornamenti non sono disponibili su questa piattaforma.
core-system-the-update-feed-answered = Il feed di aggiornamento ha risposto { $status }.
core-system-the-update-feed-is-too-large = Il feed di aggiornamento è troppo grande.
core-system-the-update-feed-is-not-valid = Il feed di aggiornamento non è valido.
core-system-could-not-save-the-update = Impossibile salvare l'aggiornamento: { $error }
core-system-the-download-answered = Il download ha risposto { $status }.
core-system-the-update-is-too-large = L'aggiornamento è troppo grande.
core-system-could-not-find-gitcraft = Impossibile trovare GitCraft: { $error }
core-system-could-not-identify-this-gitcraft-process = Impossibile identificare questo processo GitCraft: { $error }
core-system-could-not-schedule-the-installer = Impossibile pianificare il programma di installazione: { $error }
core-system-this-copy-is-not-an-appimage = Questa copia non è un'AppImage.
core-system-could-not-find-gitcrafts-application-bundle = Impossibile trovare il pacchetto di applicazione di GitCraft.
core-system-could-not-locate-windows-powershell = Impossibile trovare Windows PowerShell.
core-system-could-not-find-the-installed-gitcraft = Impossibile trovare GitCraft installato.
core-system-could-not-start-gitcraft-again = Impossibile riavviare GitCraft: { $error }
core-system-the-update-is-not-an-appimage = L'aggiornamento non è un'immagine AppImage.
core-system-the-appimage-has-no-folder = L'AppImage non ha una cartella.
core-system-could-not-write-the-update-next = Impossibile scrivere l'aggiornamento accanto all'AppImage: { $error }
core-system-could-not-replace-the-appimage = Impossibile sostituire l'AppImage: { $error }
core-system-could-not-find-a-package-manager = Impossibile trovare un gestore di pacchetti per installare l'aggiornamento.
core-system-could-not-find-pkexec = Impossibile trovare pkexec, che richiede il permesso di amministratore. Installare l'aggiornamento con il gestore di pacchetti.
core-system-could-not-ask-for-administrator-permission = Impossibile chiedere il permesso di amministratore: { $error }
core-system-the-package-installer-failed = L'installazione del pacchetto è fallita: { $error }
core-system-the-package-installer-exited-with = Il programma di installazione del pacchetto è uscito con il codice { $code }.
core-system-the-application-has-no-folder = L'applicazione non ha cartella.
core-system-could-not-unpack-the-update-next = Impossibile decomprimere l'aggiornamento accanto a GitCraft: { $error }
core-system-could-not-unpack-the-update = Impossibile decomprimere l'aggiornamento: { $error }
core-system-the-update-holds-no-application = L'aggiornamento non contiene alcuna applicazione.
core-system-could-not-move-the-current-gitcraft = Impossibile spostare l'attuale GitCraft da parte: { $error }
core-system-could-not-install-the-update = Impossibile installare l'aggiornamento: { $error }
core-system-cannot-watch = Non riesco a guardare { $directory }: { $error }
core-system-workspace = Area di lavoro
core-system-could-not-write-the-workspace = Impossibile scrivere l'area di lavoro: { $error }
core-system-the-workspace-file-is-larger-than = Il file dell'area di lavoro è più grande di 1 MiB.
core-system-could-not-read-the-workspace = Impossibile leggere l'area di lavoro: { $error }
core-system-this-is-not-a-gitcraft-workspace = Questo non è un file di spazio di lavoro GitCraft.
core-system-imported-workspace = Spazio di lavoro importato
core-system-the-workspace-file-is-larger-than-2 = Il file dell'area di lavoro è più grande di 8 MiB.
core-system-could-not-read-the-workspace-folders = Impossibile leggere le cartelle di lavoro.: { $error }
core-system-folder-path-is-missing = Il percorso della cartella è mancante
core-system-a-block-comment-in-the-workspace = Un commento di blocco nell'area di lavoro è incompleto.
core-system-this-linked-worktree-is-no-longer = Questo worktree collegato non è più registrato.
core-system-choose-a-worktree-folder-and-enter = Scegli una cartella worktree e inserisci un nome di ramo valido.
core-system-the-folder-already-has-a-worktree = La cartella { $path } ha già un worktree.
core-system-is-already-checked-out-at = { $branch } è già stato controllato a { $path }.
core-system-the-folder-already-contains-files-choose = La cartella { $path } contiene già dei file. Scegliere una cartella vuota o una nuova cartella.
core-system-could-not-use = Impossibile utilizzare { $path }. { $error }
core-system-enter-a-valid-name-for-the = Immettere un nome valido per il nuovo ramo.
core-system-the-branch-already-exists-choose-the = Il ramo { $branch } esiste già. Scegli il ramo esistente o inserisci un nuovo nome.
core-system-the-worktree-is-locked-disconnected-or = Il worktree è bloccato, disconnesso o è stato spostato. Aggiorna e rivedilo di nuovo.
core-system-could-not-remove-the-stale-worktree = Impossibile rimuovere la registrazione dello worktree obsoleto. { $error }
core-system-the-worktree-registry-is-outside-the = Il registro dei worktree è al di fuori del repository.
core-system-the-worktree-is-locked-or-its = Il worktree è bloccato o il suo link Git è cambiato.
core-system-the-worktree-registration-is-ambiguous-or = La registrazione del worktree è ambigua o reindirizzata.
core-system-gits-registration-for-this-folder-could = Non è stato trovato il registro di Git per questa cartella.
core-system-the-worktree-was-reconnected-or-locked = L'albero di lavoro è stato riconnesso o bloccato. Aggiorna e riprova.
core-system-runtime-directory-not-private = La directory runtime { $path } deve essere di proprietà dell'utente corrente e avere le autorizzazioni 0700.
core-system-storage-directory-changed = La directory di archiviazione { $path } è stata modificata. Riavviare GitCraft prima di salvare.
core-system-storage-entry-not-file = La voce di archiviazione { $path } non è un file normale.
core-system-storage-entry-not-owned = La voce di archiviazione { $path } deve appartenere all'utente corrente e non deve essere scrivibile da altri utenti.
core-system-storage-record-invalid = I metadati di archiviazione in { $path } sono invalidi o incompatibili. Recuperali prima di continuare.
core-system-storage-lock-not-owned = Il lucchetto di archiviazione { $path } deve appartenere all'utente corrente.
core-system-storage-directory-not-owned = La directory di archiviazione { $path } deve appartenere all'utente corrente.
core-system-migration-conflict = La migrazione registrata a { $path } è in conflitto con questo profilo, ripristinare le posizioni originali o recuperare manualmente il profilo incompleto.
core-system-migration-no-readable-preferences = Il profilo legacy selezionato non ha preferenze leggibili o backup. Recupera le impostazioni prima di avviare GitCraft.
core-system-sample-path-not-utf8 = La cartella dati { $path } contiene caratteri che GitCraft non può passare a Git, quindi il progetto di esempio non può essere creato lì.
core-system-formatter-executable = Selezionare un formattatore eseguibile utilizzando il suo percorso assoluto.
core-system-formatter-input-limit = Il formattatore esterno accetta file fino a 1 MiB.
core-system-formatter-failed = Il formattatore esterno non è riuscito. { $error }
core-system-formatter-invalid = Il formattatore ha restituito un testo UTF-8 vuoto o non valido.
core-system-formatter-output-limit = Il formattatore ha superato il limite di output.
core-system-duplicate-job = Questa operazione Git è già in esecuzione.
