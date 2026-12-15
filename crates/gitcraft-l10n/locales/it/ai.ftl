ai-your-draft-changed-while-this-was =
    { "" }

    La tua bozza è cambiata mentre questo è stato generato.

ai-generated-commit-message = Messaggio di commit generato
ai-use-generated-message = Utilizzare il messaggio generato
ai-the-ai-size-limit-was-reached = Il limite di dimensione dell'AI è stato raggiunto. GitCraft ha preparato un riepilogo dei file modificati.

ai-your-stash-title-changed-while-this =
    { $text }

    Il titolo del tuo stash è cambiato mentre questo era generato.

ai-generated-stash-title = Titolo stash generato
ai-use-generated-title = Usa il titolo generato

ai-generated-using-your-selected-ai-connection =
    { $text }

    Generato utilizzando la connessione AI selezionata. Rivedi il risultato prima di usarlo.

ai-create-commits-button =
    { $count ->
        [one] Crea { $count } commit
       *[other] Crea { $count } commit
    }

ai-create-commits-list =
    { $list }

    Puoi annullare questa operazione con Annulla.

ai-create-commits-title =
    { $count ->
        [one] Creare { $count } commit?
       *[other] Creare { $count } commit?
    }

ai-the-request-returned-no-error-details = La richiesta non ha restituito alcun dettaglio dell'errore. Riprova o testa la connessione in { core-ai-settings }.
ai-could-not-generate-a-commit-message = Impossibile generare un messaggio di commit. { $error }
ai-checking-which-files-to-share = Controllare quali file condividere…
ai-send-and-continue = Invia e continua
ai-send-these-untracked-files-to-ai = Invia questi file non tracciati a AI?
ai-writing-a-commit-message = Scrivere un messaggio di commit…
ai-naming-the-stash = Nominare lo stash…
ai-grouping-your-changes-into-commits = Raggruppare le tue modifiche in commit…
ai-review-commit-ai-context = Rivedere il contesto di commit AI
ai-close = Chiudi
ai-preset-name = Nome Preset
ai-instructions = Istruzioni
ai-ai-instruction-preset = AI istruzione preset
ai-save-preset = Salva Preset
ai-an-instruction-preset-already-has-that = Un preset di istruzioni ha già questo nome per questa funzionalità.
ai-delete-preset = Elimina Preset
ai-explain-again = Spiega di nuovo
ai-explain = Spiega: { $summary }
ai-explaining-the-commit = Spiega il commit…
ai-what-changes = Cosa cambia con { $branch }
ai-explaining = Spiegando { $branch }…
ai-no-branch-to-compare-with = Nessun ramo da confrontare
ai-commit-or-stash-your-working-changes = Prima esegui il commit delle modifiche di lavoro o salvale in uno stash, così verranno ricomposti solo questi commit.

ai-recompose-commits-text =
    { $count ->
        [one] Il commit più recente su questo ramo viene annullato (le sue modifiche rimangono nella cartella di lavoro) e composto di nuovo in nuovi commit con AI. Puoi rivedere il risultato prima di essere committato, e Annulla riporta il commit originale.
       *[other] I { $count } commit più recenti su questo ramo vengono annullati (le loro modifiche rimangono nella cartella di lavoro) e composti di nuovo in nuovi commit con AI. Puoi rivedere il risultato prima di eseguire il commit, e Annulla riporta i commit originali.
    }

ai-recompose = Ricostruisci

ai-recompose-commits-title =
    { $count ->
        [one] Ricomposizione di { $count } commit con AI?
       *[other] Ricomponi { $count } commit con AI?
    }

ai-explain-working-changes = Spiegare i cambiamenti di lavoro
ai-explaining-the-working-changes = Spiegazione delle modifiche in corso…
ai-merging-both-sides = Unire entrambi i lati…
ai-writing-the-pull-request = Scrivere la pull request…
