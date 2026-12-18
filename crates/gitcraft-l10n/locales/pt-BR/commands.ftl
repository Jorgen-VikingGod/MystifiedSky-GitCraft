commands-select-a-commit-before-creating-a = Selecione um commit antes de criar uma tag.
commands-git-signs-all-tags = Git assina todas as tags
commands-git-signs-annotated-tags = Git assina tags anotadas
commands-git-tag-signing-is-off = A assinatura de tags Git está desativada
commands-gits-default-key = Chave padrão do Git

commands-commit-signing-on-open =
    Commit { $sha }
    { $summary }

    Assinando aberto · { $signing }

commands-the-local-branch-is-no-longer = O branch local { $name } não está mais disponível.
commands-has-no-upstream-branch-configured = { $name } não tem nenhum branch upstream configurado.
commands-the-upstream-is-missing-locally-fetch = O { $upstream } upstream está ausente localmente. Faça fetch do remoto ou atualize o upstream da branch.
commands-unresolved-gitlink-conflict = Conflito gitlink não resolvido
commands-no-checkout = Sem checkout
commands-checkout-has-local-changes = O checkout tem alterações locais
commands-checkout-is-clean = O checkout é limpo
commands-checkout-status-unavailable = Status de checkout indisponível

commands-path-configured-url-recorded-in-parent =
    Caminho { $file }
    URL configurada { $url }

    Registrado no HEAD pai { $recorded }
    Preparado no índice pai { $staged }
    Checkout feito { $checked_out }
    { $status }

commands-submodule-details = Detalhes do submódulo
commands-leave-empty-to-inspect-only = Deixe em branco para inspecionar apenas
commands-new-remote-url = Novo URL remoto
commands-close = Fechar
commands-review-url-change = Revisão URL Change
commands-git-will-also-synchronize-the-remote = O Git também irá sincronizar o URL remoto para este submódulo registrado.
commands-git-will-use-the-new-url = O Git usará o novo URL na próxima vez que este submódulo for inicializado.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Atual
    { $url }

    Novo
    { $new_url }

    { $sync }
    A revisão gravada e os arquivos de trabalho permanecem como estão.

commands-review-submodule-url-change = Revisão da alteração do URL do submódulo
commands-update-url = Atualizar URL
commands-copied-to-clipboard = Copiado para a área de transferência

commands-name-already-exists =
    { $kind ->
        [branch] O branch { $name } já existe.
       *[tag] A tag { $name } já existe.
    }

commands-create-branch-2 = Criar branch
commands-create-branch-here = Criar branch aqui
commands-branch-name = Nome do branch
commands-create-annotated-tag = Criar annotated tag
commands-create-tag-2 = Criar tag
commands-reading-the-target-commit-and-tag = Leitura das configurações de assinatura de commit e tag de destino…
commands-annotation-message = Mensagem de anotação
commands-annotation-message-optional = Mensagem de anotação (opcional)
commands-tag-name = Nome da tag
commands-enter-an-annotation-message = Digite uma mensagem de anotação.
commands-new-branch-name = Novo nome de branch
commands-rename = Renomear { $name }
commands-rename-2 = Renomear
commands-create-branch-from-stash = Criar branch a partir de stash
commands-stash-changes-and-keep-staged = Criar stash e manter alterações preparadas
commands-stash-untracked-files-only-2 = Guardar no stash apenas arquivos não rastreados
commands-stash-changes = Mudanças de Stash
commands-stash-title-optional = Stash título (opcional)
commands-set-an-upstream-branch-before-pulling = Defina um branch upstream antes de puxar.
commands-choose-the-remote-branch-this-local = Escolha o branch remoto do qual este branch local deverá fazer pull.
commands-choose-upstream = Escolha upstream
commands-set-an-upstream-branch = Definir um branch remoto?
commands-compare-with-upstream = Compare com upstream
commands-reading-the-local-and-upstream-branch = Lendo as dicas de branch local e upstream…
commands-fetch-a-remote-to-list-its = Fetch um remoto para listar seus branches.
commands-stop-tracking = Parar de rastrear
commands-remote-branch-2 = branch remota
commands-choose-an-upstream-for = Escolha um upstream para { $branch }.
commands-authors = Autores
commands-name-or-email-one-per-line = Nome ou e-mail, um por linha
commands-committer-date-from-utc = Data do commit a partir de (UTC)
commands-committer-date-through-utc = Data final do committer, inclusive (UTC)
commands-file-or-folder-path = Caminho do arquivo ou pasta
commands-changes-containing = Alterações contendo
commands-added-or-removed-lines-matching-a = Linhas adicionadas ou removidas que correspondem a uma expressão regular
commands-added-or-removed-text = Texto adicionado ou removido
commands-content-search = Pesquisa de conteúdo
commands-filter-commit-history = Filtrar histórico de commit
commands-search-the-selected-branches-across-their = Pesquise os branches selecionados em todo o seu histórico, inserindo um autor por linha para corresponder a qualquer um deles.
commands-save-filter = Salvar filtro…
commands-enter-at-least-one-history-filter = Digite pelo menos um filtro de histórico antes de salvar.
commands-saved-filters = Filtros salvos…
commands-apply-filters = Aplicar filtros
commands-filter-name = Nome do filtro
commands-save-and-apply = Salvar e aplicar
commands-save-history-filter = Salvar filtro de histórico
commands-enter-a-filter-name-of-1 = Insira um nome de filtro de 1 a 80 caracteres.
commands-that-name-already-exists-choose-another = Esse nome já existe. Escolha outro nome ou remova o filtro salvo.
commands-saved-filter = Filtro salvo
commands-filters-are-saved-for-this-repository = Os filtros são salvos para este repositório.
commands-saved-history-filters = Filtros de histórico salvos
commands-delete-saved-filter = Excluir filtro salvo
commands-apply-filter = Aplicar filtro de filtro
commands-remote-details = Detalhes remotos · { $name }
commands-reading-remote-destinations = Ler destinos remotos…
commands-fetch = Fetch
commands-tracking-branches = Rastreamento de branches
commands-no-local-branches-track-this-remote = Nenhum branch local rastreia este remoto.
commands-current = Atual
commands-tracks = faixas
commands-missing-locally = Faltando localmente
commands-edit-remote = Editar remoto
commands-fetch-url = URL do Fetch
commands-name = Nome
commands-push-url = URL de push
commands-use-gits-configured-default = Use o padrão configurado do Git
commands-save = Salvar
commands-enter-a-fetch-url = Insira uma URL de fetch.
commands-remove = Remover o { $name }?
commands-remove-2 = Remover
commands-the-remote-and-its-remote-tracking = O remoto e seus branches de rastreamento remoto são removidos deste repositório. Nada no servidor muda.
commands-create-a-new-branch-from = Criar um novo branch a partir de { $start }
commands-create-this-as-a-new-branch = Crie isso como um novo branch a partir do commit checked-out
commands-folder-for-the-worktree = Pasta para a árvore de trabalho
commands-branch = Branch
commands-existing-branch-or-a-new-branch = branch existente, ou um novo nome de branch
commands-a-worktree-is-a-second-working = Uma árvore de trabalho é uma segunda pasta de trabalho para o mesmo repositório, com seu próprio branch checkout.
commands-create-worktree = Criar Worktree
commands-checking-the-folder-and-branch = Verificando a pasta e o branch…
commands-worktree-already-exists = Worktree já existe
commands-edit-details = Editar detalhes
commands-open-worktree = Abrir Worktree
commands-lock = Bloquear
commands-lock-worktree = Bloquear árvore de trabalho
commands-message-optional = Mensagem (opcional):
commands-checking-the-folder-and-its-git = Verificando a pasta e seu status Git…
commands-review-worktree-removal = Revisão de remoção de worktree
commands-could-not-check-worktree = Não foi possível verificar o worktree

commands-this-worktree-is-locked-unlock-it =
    Esta árvore de trabalho está bloqueada. Desbloqueie-a no menu Worktrees antes de removê-la.

    { $path }

commands-worktree-is-locked = Worktree está bloqueado

commands-the-worktree-folder-is-missing-only =
    A pasta da árvore de trabalho está ausente. Apenas seu registro obsoleto será removido.

    { $path }

commands-the-git-link-is-missing-the =
    O link do Git está faltando. A pasta e seus arquivos serão mantidos.

    { $path }

commands-unresolved-conflicts = { " " }· Conflitos não resolvidos

commands-staged-unstaged-untracked-deleting-these-changes =
    Preparados { $staged } · Não preparados { $unstaged } · Não rastreados { $untracked }{ $conflicts }

    Excluir estas alterações requer uma confirmação de Force Remove separada.

commands-no-staged-unstaged-or-untracked-changes = Nenhuma alteração preparada, não preparada ou não rastreada. A pasta e seus arquivos, incluindo arquivos ignorados, serão excluídos.
commands-remove-registration = Remover Registro
commands-remove-worktree = Remover o Worktree
commands-remove-worktree-2 = Remover worktree?

commands-the-branch-will-be-kept =
    { $intro }

    O branch será mantido.

commands-also-delete-the-branch = Também excluir o branch { $branch }
commands-also-delete-from-the-remote = Também exclua { $upstream } do controle remoto
commands-save-or-discard-open-editor-changes = Salve ou descarte as alterações do editor abertas na árvore de trabalho antes de removê-la.

commands-local-branch-will-also-be-deleted =
    { "" }

    O branch local { $branch } também será excluído.

commands-remote-branch-will-also-be-deleted = { " " }O branch remoto { $remote_branch } também será excluído.

commands-this-worktree-has-local-changes-force =
    Esta árvore de trabalho tem alterações locais. A remoção forçada exclui permanentemente a pasta e todos os arquivos em:

    { $path }

    Alterações preparadas, alterações não preparadas, arquivos não rastreados e arquivos ignorados nesta pasta serão perdidos. Comite ou faça backup de tudo que deseja manter antes de continuar.{ $branches }

commands-force-remove = Forçar a Remover
commands-force-remove-worktree = Remover worktree forçadamente?
commands-path = Caminho
commands-remote-url = URL remoto
commands-reading-revisions-and-working-tree = Leitura de revisões e árvore de trabalho…
commands-initialize-gitflow = Inicializar Gitflow
commands-update-gitflow-config = Atualizar a configuração do Gitflow
commands-main-master = Main / Master
commands-develop = Desenvolver
commands-feature-prefix = Prefixo da característica
commands-release-prefix = Prefixo de release
commands-hotfix-prefix = Prefixo de hotfix
commands-version-tag-prefix = Versão Tag prefixo
commands-changing-these-prefixes-will-cause-any = Alterar esses prefixos fará com que quaisquer branches existentes com prefixos diferentes sejam ignorados pelo Gitflow.

commands-gitflow-name =
    { $kind ->
        [feature] Nome da funcionalidade
        [release] Versão de lançamento
       *[hotfix] Versão de hotfix
    }

commands-gitflow-start =
    { $kind ->
        [feature] Iniciar Funcionalidade
        [release] Iniciar Release
       *[hotfix] Iniciar Hotfix
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] Finalizar Funcionalidade· { $name }
        [release] Finalizar Release· { $name }
       *[hotfix] Finalizar Hotfix· { $name }
    }

commands-delete-branch = Excluir branch
commands-tag-message = Tag de mensagem
commands-tag-message-2 = mensagem de tag
commands-review-finish = Revisão de Finish
commands-gitflow-finish-unavailable = Gitflow finish indisponível
commands-review-gitflow-finish = Revisão Gitflow finish · { $name }

commands-source =
    Fonte· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    Anteriormente fundido em { $branch }

commands-merge-into =
    { "" }

    Mesclar em { $branch }
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] Finalizar Funcionalidade
        [release] Finalizar Release
       *[hotfix] Finalizar Hotfix
    }

commands-reuse-tag-at =
    { "" }
    Reutilizar tag { $tag } em { $existing }

commands-create-annotated-tag-on-the-merge =
    { "" }
    Crie a tag anotada { $tag } no resultado da mesclagem.

commands-delete-the-source-branch-after-the =
    { "" }

    Apague o branch fonte depois que os merges forem bem sucedidos.

commands-keep-the-source-branch =
    { "" }

    Mantenha o branch de origem.

commands-optimize-local-git-data-rebuild-the = Otimizar dados locais do Git, reconstruir o grafo de commits ou limpar branches de rastreamento remoto obsoletos.
commands-run-garbage-collection = Executar coleta de lixo
commands-run-git-garbage-collection = Executar coleta de lixo Git?
commands-git-may-remove-unreachable-objects-according = O Git pode remover objetos inacessíveis de acordo com sua expiração configurada, mas branches nomeados, tags e entradas de stash permanecem disponíveis.
commands-run-maintenance = Executar manutenção
commands-write-commit-graph = Escrever commit gráfico
commands-fetch-and-prune-remotes = Fetch e podar remotos
commands-add-a-remote-before-fetching-history = Adicione um remoto antes de buscar o histórico.
commands-fetch-500-more-commits = Fetch mais 500 commits
commands-fetch-all-history = Fetch todo o histórico
commands-download-filtered-objects = Baixar objetos filtrados
commands-this-repository-already-has-complete-history = Este repositório já tem um histórico completo.
commands-choose-how-much-to-download-full = Escolha quanto deseja baixar. O histórico completo ou os objetos filtrados podem ser grandes.
commands-no-discarded-changes-to-recover = Não há alterações descartadas para recuperar.
commands-backup = Cópia de segurança
commands-recover-discarded-changes = Recuperar alterações descartadas
commands-restores-the-files-and-staging-from = Restaura os arquivos e o preparo deste backup. Se suas alterações atuais se sobrepuserem, o Git pode recusar a restauração ou relatar conflitos.
commands-restore = Restaurar
commands-after = Depois
commands-before = Antes
commands-compare = Comparar
commands-compare-two-versions-of-a-series = Compare duas versões de uma série de commits, como antes e depois de um rebase.
commands-no-commits-to-compare = Nenhum commit para comparar.
commands-compare-commit-ranges-2 = Comparar intervalos de commit: { $before } → { $after }
commands-search-the-last-200-entries = Pesquisar as últimas 200 entradas
commands-pattern-for-example-psd-or-assets = Padrão (por exemplo *.psd ou assets/**)
commands-track = Pista
commands-track-with-git-lfs = Rastrear com Git LFS
commands-checking-the-local-cache = Verificando o cache local…
commands-git-lfs-cache = Cache do Git LFS
commands-git-lfs-found-no-cached-objects = Git LFS não encontrou objetos em cache elegíveis para limpeza.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
        [one] Git LFS encontrou { $count } objeto em cache totalizando { $size }.
       *[other] Git LFS encontrou { $count } objetos em cache totalizando { $size }.
    }
    Revisões mais antigas podem precisar baixar esses arquivos novamente.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } não tem um endpoint de lote do Git LFS para verificar esses backups. O cache pode ser revisado aqui.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    Antes de limpar o cache, o Git LFS verifica se cada candidato está respaldado em { $remote }. Se a verificação falhar, a limpeza é interrompida.

commands-review-git-lfs-cache-cleanup-2 = Revisão da limpeza de cache Git LFS
commands-verify-and-prune = Verificar e podar
commands-more-actions = Mais ações
commands-reset-to-this-commit = Redefinir { $branch } para este commit
commands-soft-keep-all-changes = Soft - mantém todas as alterações
commands-mixed-keep-working-copy-but-reset = Mista - manter a cópia de trabalho mas repor o índice
commands-hard-discard-all-changes = Difícil - descartar todas as alterações
commands-reset-to-this-commit-2 = Redefinir { $branch } para este commit?
commands-hard-reset-throws-away-all-uncommitted = O reset rígido descarta todas as alterações sem commit. Desfazer pode devolver o branch à posição anterior, mas não recupera o trabalho descartado.
commands-reset-hard = Reset Hard (em inglês)
commands-fast-forward-to = Avançar { $branch } a { $to }
commands-merge-into-2 = Mesclar { $branch } em { $into }
commands-rebase-onto = Rebase { $branch } para { $onto }
commands-push-2 = Push { $branch }
commands-move-to-without-a-merge-commit = Mova { $branch } para { $to } sem um commit de mesclagem.
commands-merge-into-git-fast-forwards-when = Mesclar { $branch } em { $into }. Git avançar rapidamente quando possível.
commands-replay-s-commits-on-top-of = Replay { $branch }'s commits em cima de { $onto }.
commands-send-to-its-configured-push-destination = Envie { $branch } para o seu destino de push configurado.
commands-runs-in = { " " }Corre em { $worktree }.
commands-checks-out-in-this-worktree = { " " }Faz checkout de { $branch } nesta árvore de trabalho.
commands-updates-the-current-worktree = { " " }Atualiza a árvore de trabalho atual.
commands-one-of-the-selected-refs-is = Um dos refs selecionados não está mais disponível.
commands-one-of-the-selected-branches-changed = Um dos branches selecionados foi alterado. Revise os branches atuais e tente novamente.
commands-check-out-or-first-to-merge = Verifique { $target } ou { $source } primeiro para mesclá-los ou rebase-los.
commands-start-a-pull-request-from-into = Iniciar uma solicitação de pull de { $source } para { $into }
commands-open-the-pull-request-form-with = Abra o formulário de pull request com esses branches selecionados.
commands-branch-actions-2 = Ações de Branch…
commands-checkout-2 = Fazer checkout de { $name }
commands-open-worktree-for = Abrir árvore de trabalho para { $name }
commands-squash-merge-into = Squash mesclar { $branch } em { $into }
commands-interactive-rebase-onto = Rebase interativo { $branch } em { $onto }
commands-push-3 = Push { $name }
commands-compare-with-upstream-2 = Compare com upstream · { $upstream }
commands-pull-fast-forward-only = Puxe { $name } (apenas avanço rápido)
commands-start-a-pull-request-from = Inicie uma solicitação de pull a partir de { $name }
commands-the-hosting-service = o serviço de hospedagem
commands-view-pull-request-on = Ver pull request #{ $number } em { $host }
commands-copy-link-for-pull-request = Copiar link para pull request #{ $number }
commands-explain-branch-changes-preview = Explicar alterações da branch com IA (prévia)
commands-set-upstream-now-deleted = Definir Upstream (agora { $upstream }, excluído)
commands-set-upstream-now = Definir Upstream (agora { $upstream })
commands-create-worktree-from = Criar árvore de trabalho a partir de { $name }
commands-rename-commit = Renomear commit
commands-create-tag-here = Criar tag aqui
commands-remove-worktree-and-delete = Remover árvore de trabalho e deletar { $name }…
commands-delete = Suprimir { $name }
commands-delete-2 = Excluir { $n }?
commands-delete-3 = Excluir
commands-the-branch-label-is-removed-you = O rótulo do branch é removido. Você pode desfazer isso com Desfazer.
commands-delete-and = Suprimir { $branch } e { $upstream }…
commands-delete-and-2 = Excluir { $branch } e { $upstream }?
commands-the-local-branch-is-removed-undo = O branch local é removido ({ app-undo } restaura-o) e { $upstream } é excluído no servidor remoto para todos.
commands-delete-both = Excluir Ambos
commands-delete-from-the-remote = Apagar { $branch } do controle remoto?
commands-this-removes-the-branch-on-the = Isso remove o branch no servidor remoto para todos.
commands-hide-in-the-graph = Ocultar no gráfico
commands-show-in-the-graph = Mostrar no gráfico
commands-solo = Solo
commands-stop-soloing-this-branch = Pare de soloar este branch
commands-pin-to-left = Pin para a esquerda
commands-unpin-from-left = Desfixar a partir da esquerda
commands-stop-soloing-all-branches = Pare de soloing todos os branches
commands-copy-branch-name = Copiar nome da branch
commands-copy-commit-sha = Copiar commit sha
commands-copy-link-to-branch = Copiar link para branch
commands-checkout-the-commit-at = Fazer checkout do commit em { $name }
commands-stop-solo = Stop SoloTradução
commands-show-annotation = Mostrar anotação
commands-this-tag-has-no-annotation = Esta tag não tem anotação.
commands-push-to-remote = Fazer push de { $name } para o remoto
commands-delete-from-remote = Excluir { $name } do controle remoto
commands-delete-from = Excluir { $tag } de { $remote }?
commands-delete-remote-tag = Excluir a etiqueta remota
commands-this-deletes-the-tag-on-the = Isso exclui a tag no controle remoto para todos. Sua tag local é mantida.
commands-delete-locally = Excluir { $name } localmente
commands-copy-tag-name = Copiar o nome da tag
commands-copy-link-to-this-tag = Copiar link para esta tag
commands-cherry-pick-commit = Aplicar commit com cherry-pick
commands-revert-commit = Reverter commit
commands-relative-to-parent = Relativo ao pai { $number }: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } relativo ao pai { $number }?
commands-cherry-pick-merge-against-parent = Aplique as alterações da mesclagem em comparação com o pai { $number } ({ $parent }).
commands-revert-merge-against-parent = Desfazer as alterações da mesclagem em comparação com o pai { $number } ({ $parent }).
commands-cherry-pick = Cherry PickTradução
commands-revert = Reverter
commands-bisect = Bissect
commands-mark-this-commit-good = Marcar este commit como bom
commands-mark-this-commit-bad = Marcar este commit como ruim
commands-skip-this-commit = Pular este commit
commands-start-bisect-here-bad = Comece a bisect aqui (ruim)
commands-known-good-commit-branch-or-tag = Commit, branch ou tag de qualidade conhecida
commands-start-bisect = Iniciar bisect

commands-squash-commits =
    { $count ->
        [one] Combinar { $count } commit
       *[other] Combinar { $count } commits
    }

commands-cherry-pick-commits =
    { $count ->
        [one] Aplicar { $count } commit
       *[other] Aplicar commits { $count }
    }

commands-checkout-branch = branch de checkout
commands-checkout-this-commit-detached-head = Fazer checkout deste commit (HEAD desanexado)
commands-this-commit = este commit
commands-create-worktree-from-2 = Criar worktree a partir de
commands-create-annotated-tag-here = Crie uma tag anotada aqui
commands-copy-commit-message = Copiar mensagem de commit
commands-copy-link-to-this-commit = Copiar link para este commit
commands-create-fixup-commit-for-this-commit = Criar fixup commit para este commit
commands-commit-the-currently-staged-changes-as = Commit as alterações atualmente preparadas como um fixup para "{ $summary }"?
commands-create-fixup = Criar um Fixup
commands-create-fixup-commit = Criar fixup commit
commands-rebase-onto-this-commit = Rebase { $branch } neste commit
commands-edit-commit-history = Editar histórico de commit
commands-create-patch-from-commit = Criar patch a partir de commit
commands-share-a-private-patch = Compartilhar um patch privado
commands-push-and-start-a-pull-request = Push { $branch } e inicie um pull request
commands-compare-commit-against-working-directory = Compare commit contra diretório de trabalho
commands-copy-branch-name-2 = Copiar nome da branch: { $name }
commands-pin-to-left-2 = Pin para a esquerda: { $name }
commands-unpin-from-left-2 = Desfixar { $name } a partir da Esquerda
commands-solo-2 = Solo: { $name }
commands-select-a-commit-on-the-checked = Selecione um commit no branch checked-out

commands-interactive-rebase-children-of =
    { $count ->
        [one] Interativo Rebase { $count } filho de { $sha }
       *[other] Interativo Rebase { $count } filhos de { $sha }
    }

commands-interactive-rebase-from-here = Interactive Rebase { $branch } a partir daqui

commands-recompose-commits-with-ai =
    { $count ->
        [one] Recompor { $count } commit a partir daqui com AI
       *[other] Recompor { $count } commits a partir daqui com AI
    }

commands-squash-into-the-commit-below = Squash no commit abaixo
commands-drop-commit = Remover commit
commands-move-commit-up = Mover commit para cima
commands-move-commit-down = Mover commit para baixo
commands-apply-stash = Aplicar o Stash
commands-create-branch-from-stash-2 = Criar branch a partir de stash…
commands-edit-stash-message = Editar mensagem de stash
commands-stash-message = Mensagem do stash
commands-delete-stash = Excluir o Stash
commands-delete-this-stash = Apagar este stash?
commands-copy-stash-sha = Copiar stash sha
commands-apply-stashed-file = Aplicar arquivo stashado
commands-restore-file-from-this-commit = Restaurar arquivo a partir deste commit
commands-replace-in-the-working-folder-with = Substituir { $file } na pasta de trabalho com a sua versão de { $sha }?Suas alterações atuais são mantidas como um backup que você pode restaurar a partir de Ações.
commands-restore-this-file = Restaurar este arquivo?
commands-unstage = Desfazer preparação
commands-stage = Preparar
commands-stash-file = Stash arquivo
commands-discard-changes = Descartar as alterações
commands-discard-unstaged-changes-to-the-rename = Descartar alterações não preparadas em { $file }? A renomeação permanecerá preparada. Você pode desfazer isso.
commands-discard-all-changes-to-you-can = Descartar todas as alterações para { $file }? Você pode desfazer isso.
commands-discard = Descartar
commands-discard-changes-2 = Descartar as alterações?
commands-ignore-this-file = Ignorar este arquivo
commands-ignore-all-files-in = Ignorar todos os arquivos em "{ $folder }"
commands-ignore-all-files-with-extension = Ignorar todos os arquivos com extensão { $extension }
commands-ignore = Ignorar
commands-ignore-and-stop-tracking = Ignorar e parar de rastrear
commands-track-files-with-git-lfs = Acompanhe { $extension } arquivos com Git LFS
commands-create-patch-from-file-changes = Criar patch a partir de alterações de arquivo
commands-delete-file = Excluir arquivo
commands-delete-file-2 = Excluir arquivo
commands-delete-this-file = Excluir este arquivo?
commands-permanently-delete-from-the-working-directory = Excluir permanentemente { $file } do diretório de trabalho? O conteúdo não preparado ou não rastreado será perdido. As alterações preparadas serão mantidas.
commands-lock-file = Bloquear o arquivo
commands-unlock-file = Desbloquear o arquivo
commands-track-this-extension-and-require-a = Rastrear esta extensão e exigir um lock
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Abrir na Ferramenta de Diferença Externa
commands-open-in-external-merge-tool = Abrir na Ferramenta de Mesclagem Externa
commands-copy-file-path = Copiar caminho do arquivo

commands-stage-files =
    { $count ->
        [one] Estagiar { $count } arquivo
       *[other] Estagiar { $count } arquivos
    }

commands-unstage-files =
    { $count ->
        [one] Desestagiar { $count } arquivo
       *[other] Desestagiar { $count } arquivos
    }

commands-stash-files =
    { $count ->
        [one] Stash { $count } arquivo
       *[other] Stash { $count } arquivos
    }

commands-discard-changes-to-files =
    { $count ->
        [one] Descartar alterações em { $count } arquivo
       *[other] Descartar alterações em { $count } arquivos
    }

commands-discard-all-changes-to-files =
    { $count ->
        [one] Descartar todas as alterações em { $count } arquivo? Você pode desfazer isso.
       *[other] Descartar todas as alterações em { $count } arquivos? Você pode desfazer isso.
    }

commands-delete-files =
    { $count ->
        [one] Excluir { $count } arquivo
       *[other] Excluir { $count } arquivos
    }

commands-delete-these-files = Excluir esses arquivos?

commands-permanently-delete-files =
    { $count ->
        [one] Excluir permanentemente { $count } arquivo do diretório de trabalho?
       *[other] Excluir permanentemente { $count } arquivos do diretório de trabalho?
    }

commands-delete-files-2 = Apagar arquivos
commands-copy-file-paths = Copiar caminhos de arquivo
commands-copy-file-contents-to-clipboard = Copiar o conteúdo do arquivo para a área de transferência
commands-open-in = Abrir em { $editor }
commands-open-file-in-default-program = Abrir arquivo no programa padrão
commands-file-history-2 = Histórico de arquivos
commands-containing-folder-history = Contendo histórico de pastas
commands-repo-actions = Ações do Repositório
commands-navigation = Navegação
commands-command-palette = Paleta de Comandos
commands-ui = UI
commands-fetch-all = Buscar tudo
commands-pull = Pull
commands-push = Push
commands-create-branch = Criar branch
commands-checkout = Fazer checkout
commands-switch-branch = branch de interruptor
commands-branch-actions = Ações de Branch
commands-merge-rebase-fast-forward-compare-branches = merge rebase fast forward comparar branches arrastar e soltar
commands-create-tag = Criar uma tag
commands-stash = Stash
commands-stash-and-keep-staged-changes = Criar stash e manter alterações preparadas
commands-stash-untracked-files-only = Guardar no stash apenas arquivos não rastreados
commands-pop-stash = Stash pop
commands-stage-all-changes = Preparar tudo
commands-unstage-all-changes = Desfazer preparação de tudo
commands-discard-all-changes = Descartar todas as alterações
commands-reset-hard-all = reset hard todos
commands-undo = Desfazer
commands-redo = Refazer
commands-focus-commit-message = Mensagem de commit de foco
commands-view-working-directory-changes-wip = ver as alterações do diretório de trabalho
commands-search-commits = Pesquisar commits
commands-review-commit-ai-context = Revisar Contexto do Commit AI
commands-file-history = Histórico de arquivos
commands-history = Histórico
commands-blame = Blame
commands-open-repo-in-vs-code = Abrir Repositório no VS Code
commands-command-line-console = console de linha de comando
commands-open-external-terminal = Abrir o Terminal Externo
commands-folder-explorer-finder = Explorador de pastas
commands-open-in-file-manager = Abrir no Gerenciador de Arquivos
commands-open-in-external-diff-merge-tool = Abrir na Ferramenta Externa de Diff/Merge
commands-configure-gitflow = Configurar Gitflow
commands-configure-lfs = configurar o lfs
commands-initialize-lfs-on-this-repo = Inicializar o LFS neste repositório
commands-prune-lfs-storage = Prune lfs armazenamento
commands-review-git-lfs-cache-cleanup = Revisão Git LFS Cache Cleanup
commands-configure-commit-signing = Configurar a assinatura de commit
commands-gpg-ssh-accounts-identity = gpg ssh identidade de contas
commands-add-remote = Adicionar remoto
commands-set-upstream = Definir Upstream
commands-add-a-new-worktree = Adicionar um novo worktree
commands-add-submodule = Adicionar submódulo
commands-compare-commit-ranges = Comparar intervalos de commit
commands-repository-maintenance = Manutenção do repositório
commands-go-to-head = Ir para HEAD
commands-go-to-line = Ir para Line
commands-next-change = Próxima mudança
commands-previous-change = Alteração anterior
commands-fetch-more-repository-history = Buscar mais histórico do repositório
commands-recover-commits-from-reflog = Recuperar commits do reflog
commands-clean-up-local-branches = Limpe as branches locais
commands-github-gitlab-bitbucket-azure-jira-trello = Aplicativos de terceiros: github gitlab bitbucket azure jira trello connect
commands-integrations = Integrações
commands-sparse-checkout = Sparse CheckoutTradução
commands-new-tab = Nova aba
commands-close-tab = Fechar aba
commands-reopen-closed-tab = Reabrir aba fechada
commands-open-tabs-list = Lista de Abas Abertas
commands-jump-to-the-next-open-tab = Ir para a próxima aba aberta
commands-jump-to-the-previous-open-tab = Ir para a aba aberta anterior
commands-move-tab-left = Mover aba para a esquerda
commands-reorder-rearrange = Reordenar
commands-move-tab-right = Mover aba para a direita
commands-select-tab-1 = Selecionar a aba 1
commands-select-tab-2 = Selecionar a aba 2
commands-select-tab-3 = Selecionar a aba 3
commands-select-tab-4 = Selecionar a aba 4
commands-select-tab-5 = Selecionar a aba 5
commands-select-tab-6 = Selecionar a aba 6
commands-select-tab-7 = Selecionar a aba 7
commands-select-tab-8 = Selecionar a aba 8
commands-select-tab-9 = Selecionar a aba 9
commands-open-repo = Abrir repositório
commands-search-for-a-repository-to-open = Procure um repositório para abrir
commands-clone-repo = Clonar repositório
commands-init-repo = Criar repositório
commands-initialize-create = inicializar criar
commands-open-workspaces = Espaços de trabalho abertos
commands-manage-workspaces = Gerenciar espaços de trabalho
commands-workspace-group-repositories-create-delete-expor = Repositórios de grupo de espaço de trabalho criar excluir exportar
commands-open-repo-management = Gerenciamento de Repositório Aberto
commands-repositories-favorites-recent-fetch-all-pull = favoritos dos repositórios fetch recente pull all
commands-open-favorite-repo-1 = Abrir o Repositório Favorito 1
commands-open-favorite-repo-2 = Abrir o Repositório Favorito 2
commands-open-favorite-repo-3 = Abrir o Repositório Favorito 3
commands-open-favorite-repo-4 = Abrir o Repositório Favorito 4
commands-open-favorite-repo-5 = Abrir o Repositório Favorito 5
commands-open-favorite-repo-6 = Abrir o Repositório Favorito 6
commands-open-favorite-repo-7 = Abrir o Repositório Favorito 7
commands-open-favorite-repo-8 = Abrir o Repositório Favorito 8
commands-open-favorite-repo-9 = Abrir o repositório favorito 9
commands-toggle-command-palette = Alternar a paleta de comandos
commands-toggle-left-panel = Alternar o painel esquerdo
commands-toggle-commit-details-panel = Alternar Painel de Detalhes do Commit
commands-in-app-terminal-command-line-console = Console de linha de comando do terminal no aplicativo
commands-toggle-terminal-panel = Alternar o painel de terminal
commands-new-terminal-tab = Novo separador de terminal
commands-close-terminal-tab = Fechar a aba Terminal
commands-next-terminal-tab = Próximo separador de terminal
commands-previous-terminal-tab = Aba do terminal anterior
commands-select-terminal-tab-1 = Selecionar a aba do terminal 1
commands-select-terminal-tab-2 = Selecionar a aba do terminal 2
commands-select-terminal-tab-3 = Selecionar a aba do terminal 3
commands-select-terminal-tab-4 = Selecionar a aba do terminal 4
commands-select-terminal-tab-5 = Selecionar a aba do terminal 5
commands-select-terminal-tab-6 = Selecionar a aba do terminal 6
commands-select-terminal-tab-7 = Selecionar a aba do terminal 7
commands-select-terminal-tab-8 = Selecionar a aba do terminal 8
commands-select-terminal-tab-9 = Selecionar a aba do terminal 9
commands-increase-zoom = Aumentar Zoom
commands-decrease-zoom = Diminuir Zoom
commands-reset-zoom = Redefinir o zoom
commands-toggle-toolbar-labels = Alternar rótulos da barra de ferramentas
commands-toggle-menus-in-title-bar = Alternar menus na barra de título
commands-switch-theme = Alternar Tema
commands-switch-to-profile = Mudar para o perfil
commands-keyboard-shortcuts = Atalhos de teclado
commands-preferences-options = Opções de preferências
commands-settings = Configurações
commands-activity-log = Registro de Atividade
commands-logs = Logs
commands-filter-the-left-panel = Filtrar o painel esquerdo
commands-toggle-full-screen = Alternar tela cheia
commands-global = Global
commands-repository = Repositório
commands-terminal = Terminal
commands-open-a-repository-first = Abra um repositório primeiro
commands-open-a-files-changes-first = Abrir as alterações de um arquivo primeiro
commands-external-comparison-of-saved-commits-ranges = A comparação externa de commits salvos, intervalos e stashes não está disponível. Use o diff no aplicativo para esta seleção.
commands-there-is-no-favorite-repository = Não há repositório favorito { $number }.
commands-editor-ide = { $group } editor de ideias
commands-open-repo-in = Abrir Repositório em { $name }
commands-local-branch = branch local de
commands-remote-branch = branch remoto
commands-tag = Tag
commands-current-choice = atual
commands-workspace = Espaço de trabalho

commands-workspace-repositories =
    { $count ->
        [one] { $count } repositório
       *[other] { $count } repositórios
    }

commands-local = Local
commands-remote = Remoto
commands-branches = Branches
commands-tags = Tags
commands-files = Arquivos
commands-search-for-commands-and-actions-e = Buscar comandos e ações (por exemplo, Abrir repositório)
commands-search-for-a-branch-to-checkout = Procure uma branch para fazer o checkout
commands-choose-the-source-branch = Escolha o branch de origem
commands-choose-the-target-branch-or-tag = Escolha o branch ou tag de destino
commands-search-for-a-file-to-view = Procurar um arquivo para ver seu histórico / blame
commands-search-for-a-file-to-view-2 = Procurar um arquivo para ver quem fez o quê (ou seja, seu blame)
commands-search-for-a-theme-to-switch = Procurar um tema para mudar
commands-search-for-a-profile-to-switch = Procurar um perfil para mudar
commands-search-for-a-workspace-to-open = Procure um workspace para abrir
commands-loading-files = Carregando os arquivos…
commands-no-matches = Nenhuma correspondência
commands-filter-shortcuts-f = Atalhos de filtro ({ $menu } + F)
commands-preview-default-for = Pré-visualização padrão para { $command }
commands-reset = Redefinir
commands-press-keys = Pressione teclas…
commands-click-then-press-the-new-keys = Clique e pressione as novas teclas (Esc cancela, Backspace remove)
commands-same-scope-conflict = Conflito de mesmo escopo
commands-context-overlap = Sobreposição de contexto
commands-available-throughout-gitcraft-including-its-text = Disponível em todo o GitCraft, incluindo seus campos de texto.
commands-available-throughout-gitcraft-when-a-text = Disponível em todo o GitCraft quando um campo de texto não tem foco.
commands-requires-an-open-repository-editor-shortcuts = Requer um repositório aberto. Atalhos do editor têm prioridade quando seu painel lida com a chave.
commands-controls-the-built-in-terminal-for = Controla o terminal interno para o repositório ativo.

commands-also-assigned-to =
    { $scope }
    { $hint }

    Também atribuído a
    { $others }

commands-no-shortcut = Nenhum atalho
commands-default = Por defeito · { $shortcut }
commands-restore-default = Restaurar padrão
commands-cancel = Cancelar
commands-default-also-assigned-to = Padrão também atribuído a { $overlaps }
commands-built-in = Integrado
commands-select-a-graph-row = Selecionar linha do gráfico
commands-stage-or-unstage-the-file-in = Preparar ou despreparar o arquivo no diff
commands-save-file-edits = Salvar edições de arquivo
commands-custom-shortcuts-need-ctrl-alt-or = Os atalhos personalizados precisam de Ctrl, Alt ou o modificador de plataforma (ou uma tecla F).
commands-arrow-keys-or-j-k = ↑ / ↓ ou J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = Selecionar a primeira ou a última linha do gráfico carregado
commands-clear-the-graph-selection-or-close = Limpar a seleção do gráfico ou fechar a exibição ativa
commands-commit-from-the-summary-or-description = Faça o commit a partir do resumo ou descrição

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    Alterações que serão aplicadas a { $file } (+ restaura uma linha, - remove uma linha)

    { $changes }

commands-discard-preview-limited = Pré-visualização encurtada. A ação inclui a seleção completa.
commands-select-the-line-in-the-file-editor = Selecione a linha no editor de arquivos, então o próximo
commands-insert-a-line-below-or-above-in-the = Inserir uma linha abaixo ou acima no editor de arquivos
commands-indent-or-outdent-lines-in-the-file = Recuo ou recuo de linhas no editor de arquivos
commands-expand-or-shrink-the-selection-in-the = Expandir ou encolher a seleção no editor de arquivos

commands-discard-inverse-with-mode =
    Descartar essas linhas em { $file } também reverte a seguinte alteração de modo de arquivo.
    { $mode }

    Linhas a restaurar (+) ou remover (-)
    { $changes }
