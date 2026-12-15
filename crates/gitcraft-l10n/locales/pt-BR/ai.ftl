ai-your-draft-changed-while-this-was =
    { "" }

    O seu rascunho mudou enquanto este foi gerado.

ai-generated-commit-message = Mensagem de commit gerada
ai-use-generated-message = Usar mensagem gerada
ai-the-ai-size-limit-was-reached = O limite de tamanho de AI foi atingido. GitCraft preparou um resumo dos arquivos alterados.

ai-your-stash-title-changed-while-this =
    { $text }

    O título do seu stash foi alterado enquanto este foi gerado.

ai-generated-stash-title = Título do stash gerado
ai-use-generated-title = Usar título gerado

ai-generated-using-your-selected-ai-connection =
    { $text }

    Gerado usando a conexão de IA selecionada. Revise o resultado antes de usá-lo.

ai-create-commits-button =
    { $count ->
        [one] Criar { $count } commit
       *[other] Criar { $count } commits
    }

ai-create-commits-list =
    { $list }

    Você pode desfazer isso com Desfazer.

ai-create-commits-title =
    { $count ->
        [one] Criar { $count } commit?
       *[other] Criar { $count } commits?
    }

ai-the-request-returned-no-error-details = A solicitação não retornou detalhes de erro. Tente novamente ou teste a conexão em { core-ai-settings }.
ai-could-not-generate-a-commit-message = Não foi possível gerar uma mensagem de commit. { $error }
ai-checking-which-files-to-share = Verificar quais arquivos compartilhar…
ai-send-and-continue = Enviar e continuar
ai-send-these-untracked-files-to-ai = Enviar esses arquivos não rastreados para o AI?
ai-writing-a-commit-message = Escrever uma mensagem de commit…
ai-naming-the-stash = Nomear o stash…
ai-grouping-your-changes-into-commits = Agrupando suas alterações em commits…
ai-review-commit-ai-context = Revise o contexto de AI de commit
ai-close = Fechar
ai-preset-name = Nome do Preset
ai-instructions = Instruções
ai-ai-instruction-preset = AI instrução predefinida
ai-save-preset = Salvar Preset
ai-an-instruction-preset-already-has-that = Uma predefinição de instrução já tem esse nome para esse recurso.
ai-delete-preset = Excluir Preset
ai-explain-again = Explicar novamente
ai-explain = Explicar: { $summary }
ai-explaining-the-commit = Explicando o commit…
ai-what-changes = O que o { $branch } muda
ai-explaining = Explicando { $branch }…
ai-no-branch-to-compare-with = Nenhum branch para comparar com
ai-commit-or-stash-your-working-changes = Faça o commit ou stash das suas alterações de trabalho primeiro, para que apenas estes commits sejam recompostos.

ai-recompose-commits-text =
    { $count ->
        [one] O commit mais recente neste branch é desfeito (as alterações permanecem na pasta de trabalho) e composto novamente em novos commits com AI. Você pode rever o resultado antes de ser confirmado, e { app-undo } traz o commit original de volta.
       *[other] Os { $count } commits mais recentes neste branch são desfeitos (as alterações permanecem na pasta de trabalho) e compostos novamente em novos commits com AI. Você pode rever o resultado antes de ser confirmado, e { app-undo } traz os commits originais de volta.
    }

ai-recompose = Recompor

ai-recompose-commits-title =
    { $count ->
        [one] Recompose { $count } commit com AI?
       *[other] Recompor { $count } commits com AI?
    }

ai-explain-working-changes = Explique as mudanças de trabalho
ai-explaining-the-working-changes = Explicando as mudanças de trabalho…
ai-merging-both-sides = Mesclando ambos os lados…
ai-writing-the-pull-request = Escrever o pull request…
