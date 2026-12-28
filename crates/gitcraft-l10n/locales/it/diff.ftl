diff-unstaged = Fuori dall’indice
diff-staged = Nell’indice
diff-working-folder = Cartella di lavoro
diff-copy-previous-path = Copia il percorso precedente
diff-previous-path = Percorso precedente
diff-copy-current-path = Copia il percorso corrente
diff-current-path = Percorso corrente
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB

diff-size-bytes =
    { $count ->
        [one] { $count } byte
       *[other] { $count } byte
    }

diff-cached-locally = Cache locale
diff-download-required = Download richiesto
diff-git-lfs-status-unavailable = Stato Git LFS non disponibile
diff-git-lfs-object = Oggetto Git LFS
diff-object = Oggetto { $oid }
diff-object-2 = Oggetto { $old } → { $oid }
diff-install-or-enable-git-lfs-to = Installare o abilitare Git LFS per recuperare l'oggetto memorizzato.
diff-the-working-file-contains-a-pointer = Il file di lavoro contiene un puntatore. Scaricare l'oggetto prima di ripristinarlo.
diff-gitcraft-could-not-verify-this-pointer = GitCraft non è riuscito a verificare questo puntatore rispetto al file nell'indice e al file committato. Controlla quelle versioni e eventuali estensioni Git LFS.
diff-restore-the-working-file-to-replace = Ripristinare il file di lavoro per sostituire il puntatore con il contenuto della cache.
diff-download-this-revisions-object-to-the = Scarica l'oggetto di questa revisione nella cache locale.
diff-the-object-is-available-in-the = L'oggetto è disponibile nella cache per questa revisione.
diff-download-object = Scarica l'oggetto
diff-restore-working-file = Ripristinare il file di lavoro
diff-reveal-working-file = Rivela file di lavoro
diff-file-exceeds-the-preview-limit = Il file supera il limite di anteprima di { $limit }
diff-binary-file = File binario
diff-after = Dopo
diff-before = Prima
diff-load-preview-up-to-20-mib = Carica anteprima (fino a 20 MiB)
diff-the-file-no-longer-matches-the = Il file non corrisponde più all'anteprima di codifica. Rivedere il formato prima di salvare.
diff-encoding = Codifica
diff-keep-current-encoding = Mantieni la codifica corrente
diff-utf-8-with-bom = UTF-8 con BOM
diff-line-endings = Terminazioni di riga
diff-keep-normal-save-behavior = Mantieni comportamento di salvataggio normale
diff-convert-all-to-lf = Converti tutto in LF
diff-convert-all-to-crlf = Converti tutto in CRLF

diff-only-the-line-endings-changed =
    Sono cambiate solo le terminazioni di riga. Ogni riga viene mostrata come invariata.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF e LF misti
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF e LF misti
    }

diff-preview = Anteprima
diff-review-file-format = Formato di file di revisione
diff-file-format-preview-unavailable = Anteprima formato file non disponibile.

diff-file-format-summary =
    { $file }

    Decodificatore Repository · { $decoder }
    Nuove righe editor · { $editor_endings }

    Su disco
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } byte
       *[other] { $original_bytes } byte
    }

    Dopo il salvataggio
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } byte
       *[other] { $output_bytes } byte
    }

diff-preview-file-format = Formato di file di anteprima
diff-save-reviewed-format = Salvare il formato rivisto
diff-the-editor-changed-review-the-file = L'editor è cambiato. Controllare nuovamente il formato del file.
diff-saved = Salvato { $name } volte
diff-save-this-file-as-utf-8 = Salvare questo file come UTF-8?
diff-the-current-encoding-cannot-represent-every = L'attuale codifica non può rappresentare ogni carattere. Il file originale non è modificato. Converti questo file in UTF-8 con un marcatore di ordine di byte per preservare il tuo testo?
diff-save-as-utf-8 = Salva come UTF-8
diff-some-bytes-could-not-be-decoded = Alcuni byte non sono stati decodificati. Scegli la codifica del Repository corretta prima di modificare.
diff-back-to-commit-details-esc = Torna ai dettagli del commit (Esc)
diff-back-to-comparison-esc = Torna al confronto (Esc)
diff-back-to-working-changes-esc = Torna alle modifiche di lavoro (Esc)
diff-unstage-file = Rimuovi file dall’indice
diff-stage-file = Aggiungi file all’indice
diff-binary = Binario
diff-previous-change = Modifiche precedenti
diff-next-change = Prossima modifica
diff-previous-change-shortcut = Modifiche precedenti ({ $shortcut })
diff-next-change-shortcut = Prossima modifica ({ $shortcut })
diff-diff-view = Vista Diff
diff-file-view = Vista file
diff-hunk-view = Vista Hunk
diff-inline-view = Vista Inline
diff-split-view = Vista Split
diff-diff-display-settings = Impostazioni di visualizzazione Diff
diff-display = Visualizzazione
diff-word-wrap = Avvolgi parole
diff-moved-to-line = Spostato alla linea { $line }
diff-moved-from-line = Spostato dalla linea { $line }
diff-collapse-unchanged-lines = Comprimi righe non modificate

diff-show-hidden-unchanged-lines =
    { $count ->
        [one] Mostra 1 riga invariata
       *[other] Mostra { $count } righe invariate
    }

diff-diff-options = Opzioni di Diff
diff-whitespace = Spazio bianco
diff-show-all-whitespace-changes = Mostra tutte le modifiche degli spazi bianchi
diff-ignore-whitespace-at-line-ends = Ignora gli spazi bianchi alla fine della riga
diff-ignore-changes-in-indentation-and-spacing = Ignora le modifiche al rientro e alla spaziatura
diff-ignore-all-whitespace = Ignora tutti gli spazi bianchi
diff-line-matching = Corrispondenza righe
diff-algorithm-git-default = Git predefinito
diff-algorithm-myers = Myers.
diff-algorithm-minimal = Minimo
diff-algorithm-patience = Pazienza.
diff-algorithm-histogram = Istogramma
diff-context-lines = Righe di contesto
diff-reset-diff-options = Reset delle opzioni di Diff
diff-preview-the-markdown = Anteprima del Markdown
diff-show-the-markdown-code = Mostra il codice Markdown
diff-find-in-file = Trova in file
diff-lfs-locked-by-you = LFS bloccato da voi
diff-another-user = Un altro utente
diff-lfs-locked-by = LFS bloccato da { $owner }
diff-could-not-verify-lfs-lock = Impossibile verificare il blocco LFS
diff-checking-lfs-lock = Verifica blocco LFS…
diff-lfs-read-only = LFS di sola lettura
diff-lock-file = File di blocco
diff-edit-in-working-directory = Modifica nella directory di lavoro
diff-edit-this-file = Modifica questo file
diff-edit-the-working-folder-copy-of = Modificare la copia della cartella di lavoro di questo file
diff-save-changes = Salvare le modifiche
diff-save-ctrl-s = Salva (Ctrl+S)
diff-cancel = Annulla
diff-review-format = Formato della recensione…
diff-blame = Blame
diff-history = Cronologia
diff-open-the-current-file-in-your = Aprire il file corrente nel tuo editor configurato
diff-open-working-copy = Apri copia di lavoro
diff-this-file-does-not-exist-in = Questo file non esiste nella directory di lavoro.
diff-loading = Caricamento in corso…
diff-this-diff-exceeded-the-hunk-limit = Questa diff ha superato il limite di hunk. Mostra il confronto completo con le azioni a livello di file.
diff-find-in-modified = Trova in Modificato
diff-find-in-original = Trova in Original
diff-comparing = Confronta…
diff-loading-diff = Caricamento diff…
diff-no-text-changes-to-show = Nessuna modifica del testo da mostrare.

diff-show-unchanged-lines-above =
    { $count ->
        [one] Mostra 1 riga invariata in più sopra
       *[other] Mostra { $count } più linee invariate sopra
    }

diff-show-unchanged-lines-below =
    { $count ->
        [one] Mostra 1 linea invariata in più
       *[other] Mostra { $count } più linee invariate
    }

diff-stage-hunk = Staging Hunk

diff-stage-lines =
    { $count ->
        [one] Staging { $count } Riga
       *[other] Staging { $count } Righe
    }

diff-discard-hunk = Scarta Hunk

diff-discard-lines =
    { $count ->
        [one] Scarta { $count } riga
       *[other] Scarta { $count } linee
    }

diff-stash-hunk = Metti il blocco nello stash
diff-stash-selected-lines = Stash linee selezionate
diff-unstage-hunk = Rimuovi il blocco dall’indice

diff-unstage-lines =
    { $count ->
        [one] Unstage { $count } linea
       *[other] Unstage { $count } linee
    }

diff-stash-lines =
    { $count ->
        [one] Stash { $count } linea
       *[other] Stash { $count } linee
    }

diff-select-all-changes-in-hunk = Seleziona tutte le modifiche in Hunk
diff-clear-line-selection = Cancella la selezione della linea

diff-copy-lines =
    { $count ->
        [one] Copia { $count } riga
       *[other] Copia { $count } linee
    }

diff-copy-hunk = Copia Hunk
diff-revert-hunk-in-working-tree = Revert Hunk nell'Albero di lavoro

diff-revert-lines-in-working-tree =
    { $count ->
        [one] Revert { $count } Riga nell'Albero di lavoro
       *[other] Revert { $count } Righe nell'Albero di lavoro
    }

diff-apply-the-inverse-of-this-hunk = Applica l'inverso di questo pezzo alla tua directory di lavoro

diff-discard-lines-confirm =
    { $count ->
        [one] Scartare { $count } riga?
       *[other] Scartare { $count } linee?
    }

diff-discard-this-hunk = Scarta questo hunk?
diff-discard = Scarta
diff-these-changes-are-removed-from-the = Queste modifiche sono state rimosse dalla cartella di lavoro. Puoi ripristinarle con Annulla.

diff-fold-line =
    { $action ->
        [unfold] Aprire la linea { $line }
       *[fold] Piega la linea { $line }
    }

diff-go-to-sticky-line = Vai alla linea { $line }
diff-fold-all = Ripiegare tutto
diff-unfold-all = Srotola tutto
diff-side-by-side = Fianco a fianco
diff-swipe = Scorrimento
diff-onion-skin = Carta cipolla
diff-difference = Differenza
diff-image-view = Immagine
diff-swipe-position = Posizione del divisore
diff-swipe-how-to = Trascinare per spostare il divisore, tenere premuto Shift e trascinare per eseguire la panoramica, oppure spostare il focus sul divisore e usare i tasti freccia.
diff-needs-both-versions = Richiede entrambe le versioni
diff-fit = Adatta
diff-actual-size = Dimensione effettiva
diff-show-one-image-pixel-per-screen = Mostra un pixel di immagine per pixel dello schermo
diff-linked-zoom = Zoom collegato
diff-after-opacity = Dopo l'opacità
diff-drag-to-pan-both-images = Trascinare per eseguire la panoramica di entrambe le immagini
diff-drag-to-pan = Trascinare per eseguire la panoramica
diff-image-sensitivity = Sensibilità
diff-image-sensitivity-tip = Quanto deve essere diverso un pixel per essere considerato modificato. Più il valore è basso, più è severo.
diff-comparing-images = Confronto delle immagini…
diff-image-pixels-changed =
    { $count ->
        [one] { $count } pixel modificato ({ $percent } %)
        [many] { $count } di pixel modificati ({ $percent } %)
       *[other] { $count } pixel modificati ({ $percent } %)
    }
diff-images-identical = Le immagini sono identiche.
diff-image-different-sizes = Le immagini hanno dimensioni diverse; le aree fuori dalla sovrapposizione contano come modificate.
diff-image-compared-reduced = Confronto eseguito a dimensioni ridotte.
diff-could-not-compare-images = Impossibile confrontare queste immagini: { $error }
diff-image-too-large = { $width } × { $height } pixel sono troppo grandi per essere visualizzati
diff-no-image = Nessuna immagine disponibile
diff-loading-image = Caricamento immagine in corso…
diff-could-not-preview-this-image = Impossibile visualizzare l'anteprima di questa immagine
diff-json-syntax-error = Errore di sintassi JSON. { $error }
diff-synchronize-scrolling = Sincronizza scorrimento
diff-resize-comparison-panes = Ridimensionare i riquadri di confronto
diff-original = Originale
diff-modified = Modificato
diff-cursor-undo = Annulla cursore
diff-cursor-redo = Ripristina cursore
diff-copy-with-syntax-highlighting = Copia con evidenziazione della sintassi
diff-previous = Precedente
diff-previous-match-shift-enter = Ultima corrispondenza (Shift+Enter)
diff-next = Successivo
diff-next-match-enter = Prossima partita (Enter)
diff-match-case = Caso di partita
diff-word = Parola
diff-match-whole-word = Corrispondenza intera parola
diff-use-regular-expression = Utilizzare l'espressione regolare
diff-invalid-regular-expression = Espressione regolare non valida
diff-no-matches = Nessuna corrispondenza
diff-close-find = Chiudere la ricerca
diff-go-to-line-hint = Riga (1–{ $lines }) o riga:colonna
diff-enter-a-line-from-1-to = Inserisci una riga da 1 a { $lines }
diff-close-go-to-line = Vai alla Linea
diff-open-a-text-file-to-go-to = Aprire un file di testo per passare a una riga
diff-replace = Sostituisci
diff-show-replacement-controls = Mostra controlli di sostituzione
diff-replace-with = Sostituire con
diff-replace-match = Sostituisci corrispondenza
diff-replace-all = Sostituisci tutto
diff-the-result-would-be-larger-than = Il risultato sarebbe stato più grande di 8 MiB, quindi non è stato sostituito nulla.
diff-copy = Copia
diff-select-all = Seleziona tutto
diff-diff-overview = Panoramica di Diff
diff-minimap = Minimappa
diff-minimap-status = A sinistra, segni verdi aggiunte, segni blu modifiche e segni rossi eliminazioni. Le due corsie a destra mostrano prima le modifiche nell'indice e poi le modifiche fuori dall'indice.
diff-gutter-staged = Modifica nell'indice. Clicca con il tasto destro per desterizzare il suo hunk.
diff-gutter-unstaged = Modifica fuori dall'indice. Clicca con il tasto destro per azioni sul hunk.
diff-gutter-hunk = Blocco { $number }
diff-more-unicode-characters-in-this-file = Altri caratteri Unicode in questo file. Visualizzazione delle prime 1.000 corrispondenze.
diff-invisible-unicode-character-u = Carattere Unicode invisibile U+{ $code }
diff-unicode-character-u-resembles = Unicode carattere U+{ $code } assomiglia a { $other }
diff-unicode-character-u-resembles-u = Il carattere Unicode U+{ $code } assomiglia a U+{ $other }
diff-outline = Struttura
diff-filter-symbols = Dichiarazioni e intestazioni di filtro
diff-outline-empty = Nessuna dichiarazione o intestazione corrispondente.
diff-outline-limit = Visualizzazione dei risultati dalle prime { $count } voci.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = Tutte le linee
diff-search-deletions = Linee rimosse
diff-search-additions = Linee aggiunte
diff-search-context = Linee invariate
diff-inline-blame = Blame inline
diff-inline-blame-paused = Il blame inline è in pausa mentre questo file ha modifiche non salvate.
diff-inline-blame-stale = Blame non corrisponde più a questo file. Aggiorna il diff per riprovare.
diff-json-compare = Confronta i valori JSON
diff-json-invalid = Entrambe le versioni devono contenere JSON valido. Utilizzare il testo diff per rivedere queste modifiche.
diff-json-same = I valori JSON analizzati corrispondono. Controlla il diff del testo per chiavi duplicate e differenze nella precisione dei numeri.
diff-json-shortened = ... Apri il diff del testo per rivedere le modifiche rimanenti.

diff-json-result =
    Ogni percorso mostra il valore precedente (-) e il nuovo valore (+). Gli array usano la posizione, le chiavi duplicate usano l'ultimo valore.

    { $changes }

diff-external-update = Il file modificato al di fuori di GitCraft o non è stato verificato. Controlla la versione sul disco prima di salvare.
diff-copy-unsaved = Copia testo non salvato
diff-reload-working = Ricarica dal disco
diff-format-buffer = Formattazione con strumento esterno
diff-formatter-error = La formattazione non è riuscita
diff-formatter-unchanged = Il formattatore restituiva lo stesso testo.
diff-formatter-title = Anteprima del testo formattato
diff-formatter-review = Rivedere il testo formattato. L'applicazione cambia la bozza. Salvare separatamente per scrivere il file.
diff-formatter-apply = Applica a Draft
diff-formatter-final-newline = Presente nuova riga finale
diff-formatter-no-final-newline = senza nuova riga finale
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = Attuali terminazioni di riga: { $details }
diff-formatter-endings-after = Finiture di riga formattate: { $details }
diff-ignore-blank-lines = Ignora le modifiche alle righe vuote
diff-character-marks = Evidenziare i caratteri modificati all'interno delle parole
diff-recovery-found = GitCraft ha trovato una bozza non salvata per questo file, il cui ripristino lascia il file sul disco invariato.
diff-recovery-restore = Ripristina bozza
diff-recovery-remove = Elimina bozza salvata
diff-recovery-unavailable = È possibile che un'altra finestra stia modificando questo file o che non sia stato possibile scrivere il backup.
diff-recovery-conflict = Il file sul disco è cambiato. Copia il testo sottostante prima di chiudere questa bozza. GitCraft manterrà la versione sul disco.
diff-recovery-loading = Controllo di una bozza non salvata…
diff-recovery-cleanup = GitCraft non è riuscito a rimuovere il backup. Riapri il file per rivedere la bozza salvata o prova a eliminarlo di nuovo.
diff-recovery-retry = Riprova backup bozza
diff-structure-title = Modifiche strutturali nel { $file }
diff-structure-limit = Confrontare i file fino a 1 MiB per versione.
diff-compare-toml = Confronta i valori TOML
diff-compare-json-lines = Confronta JSON Lines
diff-compare-blocks = Confronta dichiarazioni
diff-json-lines-invalid = Ogni riga di entrambi i file deve contenere un valore JSON.

diff-json-lines-result =
    Il primo numero di percorso è l'indice del record, a partire da zero. I valori precedenti usano - e i nuovi valori usano +.

    { $changes }

diff-toml-limit = Ci sono troppe voci TOML o i loro percorsi sono troppo lunghi, usare invece il diff di testo.
diff-toml-invalid = Entrambe le versioni devono contenere TOML valido.
diff-toml-same = I valori TOML analizzati corrispondono. I commenti e l'ordine delle chiavi vengono ignorati.

diff-toml-result =
    Ogni percorso mostra il valore precedente (-) e il nuovo valore (+). Gli indici di array iniziano da zero.

    { $changes }

diff-structure-source-limit = Confronta fino a 20000 righe per versione con un massimo di 2000 byte per riga.
diff-structure-no-blocks = Nessun blocco con nome è stato riconosciuto. Controllare il testo diff.
diff-structure-order = L'ordine delle dichiarazioni è cambiato.
diff-structure-other = Testo o layout al di fuori dei blocchi riconosciuti modificati.
diff-structure-same-blocks = Le dichiarazioni riconosciute corrispondono. Controllare il testo diff per i dettagli.

diff-structure-blocks =
    Intervallo di righe precedente (-) e nuova (+) per le dichiarazioni modificate. Questo riepilogo riconosce i blocchi denominati con una parentesi graffe di apertura sulla riga di dichiarazione e confronta il loro testo, compresa la formattazione.

    { $changes }

diff-hunk-only-line-endings =
    Sono cambiate solo le terminazioni di riga.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF e LF misti
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF e LF misti
    }
