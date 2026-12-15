panels-ai-notes = Notas de AI ({ $count })
panels-local-branches = Branches locais
panels-remotes = Remotos
panels-worktrees = Árvores de trabalho
panels-stashes = Stashes
panels-patches = Patches
panels-pull-requests = Pull requests
panels-issues = Issues
panels-teams-and-conflict-prevention = Equipes e prevenção de conflitos
panels-tags = Tags
panels-submodules = Submódulos
panels-sidebar-sections = Seções da barra lateral
panels-choose-which-sections-appear-and-set = Escolha quais seções aparecerão e defina a ordem delas. Alertas ativos podem trazer de volta uma seção.

panels-move-section =
    { $direction ->
        [up] Mova { $section } para cima
       *[down] Mova { $section } para baixo
    }

panels-reset-to-default = Repor para Padrão
panels-done = Pronto
panels-collapse-panel-ctrl-j = Recolher o painel (Ctrl+J)
panels-agents = Agentes
panels-list = Lista
panels-loading = Carregando…
panels-viewing = Visualizando
panels-customize-sidebar-sections = Personalize as seções da barra lateral
panels-filter-ctrl-alt-f = Filtro (Ctrl + Alt + f)
panels-clean-up-local-branches = Limpe as branches locais
panels-local-heading = Local
panels-add-a-remote = Adicionar um controle remoto
panels-remote-heading = Remoto
panels-fetch = Fetch { $remote }
panels-remote-details-for = Detalhes do controle remoto para { $remote }
panels-open-remote = Abrir remoto: { $remote }
panels-hide-all-remote-branches = Ocultar todos os { $remote } branches
panels-show-all-remote-branches = Mostrar todos os branches de { $remote }
panels-remove = Remover { $remote }
panels-add-a-new-worktree = Adicionar um novo worktree
panels-worktrees-heading = Árvores de trabalho
panels-main-worktree = worktree main
panels-open-worktree = Abrir árvore de trabalho
panels-lock-worktree = Bloquear árvore de trabalho
panels-unlock-worktree = Desbloquear árvore de trabalho
panels-remove-worktree = Remover worktree
panels-remove-worktree-and-delete-branch = Remover árvore de trabalho e deletar branch…
panels-gitflow-settings = Configurações do Gitflow
panels-start-feature = Começar a característica
panels-start-hotfix = Iniciar o Hotfix
panels-start-release = Iniciar Release

panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] Clique com o botão direito para finalizar este recurso
        [release] Clique com o botão direito para finalizar esta release
       *[hotfix] Clique com o botão direito para finalizar este hotfix
    }

panels-finish = Finalizar { $branch }
panels-stop-tracking = Parar de rastrear { $pattern }
panels-another-user = Outro usuário
panels-you = Você
panels-locked-by = Bloqueado por { $owner }
panels-unlock = Desbloquear o { $file }
panels-force-unlock = Desbloquear forçadamente
panels-force-unlock-2 = Desbloquear Forçadamente
panels-force-unlock-this-file = Força desbloquear este arquivo?
panels-remove-the-git-lfs-lock-on = Remover o bloqueio Git LFS no { $file }?
panels-could-not-verify-git-lfs-locks = Não foi possível verificar bloqueios Git LFS.
panels-no-patterns-tracked-yet-right-click = Nenhum padrão rastreado ainda. Clique com o botão direito em um arquivo para rastrear seu tipo com LFS.
panels-stashes-heading = Stashes
panels-patches-heading = PATCHES
panels-save-uncommitted-changes-as-a-patch = Salvar alterações não confirmadas como um patch…
panels-apply-a-patch-file = Aplicar um arquivo de patch…
panels-share-a-private-patch = Compartilhar um patch privado…
panels-teams-heading = Equipas
panels-checking-for-conflicts = Verificando por conflitos…
panels-conflict-prevention-is-off-for-this = A prevenção de conflitos está desativada para este repositório.
panels-merge-target = Mesclar alvo { $target }
panels-last-checked = Última verificação  { $time }
panels-no-conflicts-in-the-committed-changes = Sem conflitos nas alterações confirmadas.
panels-potential-conflicts-in-committed-changes-pick = Conflitos potenciais em alterações confirmadas. Escolha um arquivo para comparar as duas dicas.
panels-compare = Comparar
panels-compare-with = Compare { $file } com { $target }
panels-compare-2 = Comparar { $file } produtos
panels-tags-heading = Tags
panels-add-submodule = Adicionar submódulo
panels-submodules-heading = Submódulos
panels-this-submodule-is-in-sync-with = Este submódulo está em sincronia com o seu repositório.
panels-this-submodule-is-out-of-sync = Este submódulo está fora de sincronia com o seu repositório.
panels-your-submodule-directory-has-not-been = Seu diretório de submódulos não foi inicializado.
panels-this-submodule-has-a-conflict = Este submódulo tem um conflito.
panels-inspect-submodule = Inspecionar o submódulo
panels-open-submodule = Abrir submódulo: { $path }
panels-initialize = Inicializar { $path }
panels-update = Atualização { $path }
panels-delete-this-submodule = Excluir este submódulo
panels-remove-2 = Remover
panels-remove-local-changes-must-be-committed = Remover { $path }? Alterações locais devem ser commitadas, stashed ou copiadas antes.
panels-remove-this-submodule = Remover este submódulo?
panels-upstream-gone = upstream ausente
panels-hide-in-the-graph = Ocultar no gráfico
panels-show-in-the-graph = Mostrar no gráfico
panels-the-upstream-branch-no-longer-exists = O branch { $upstream } do upstream não existe mais localmente. Faça o fetch com pruning ou defina um novo upstream.
panels-checked-out = Checkout
panels-double-click-to-open-its-worktree = Dê um duplo-clique para abrir sua árvore de trabalho
panels-double-click-to-check-out-and = Clique duas vezes para fazer check-out e avançar rapidamente o branch local se ele estiver atrasado
panels-double-click-to-checkout = Clique duas vezes para fazer checkout

panels-hide-all =
    { $what ->
        [local] Ocultar todas as branches locais
        [remote] Ocultar todos os controles remotos
       *[tag] Ocultar todas as tags
    }

panels-show-all =
    { $what ->
        [local] Mostrar todas as branches locais
        [remote] Mostrar todos os remotos
       *[tag] Mostrar todas as tags
    }

panels-local = Local
panels-remote = Remoto
panels-pull-requests-2 = Pull requests
panels-teams = Equipas
panels-expand-panel-ctrl-j = Expandir o Painel (Ctrl+J)
panels-focus-section = Focus { $section } secção
panels-restore-sidebar-sections = Restaurar seções da barra lateral
panels-no-matching-files = Nenhum arquivo correspondente.
panels-this-folder-is-empty = Esta pasta está vazia.
panels-loading-files = Carregando os arquivos…
panels-all-changes = Todas as alterações
panels-tracked-changes-only = Apenas alterações controladas
panels-keep-staged-changes = Manter alterações preparadas
panels-untracked-files-only = Somente arquivos não rastreados
panels-include-staged-unstaged-and-untracked-files = Incluir arquivos preparados, não preparados e não rastreados.
panels-new-untracked-files-stay-in-the = Novos arquivos não rastreados permanecem na pasta de trabalho.
panels-stash-changes-and-new-files-while = Stash alterações e novos arquivos mantendo as alterações preparadas no lugar.
panels-leave-tracked-edits-and-the-index = Deixe as edições controladas e o índice no lugar.

panels-a-file-with-staged-and-unstaged =
    { "" }
    Um arquivo com alterações preparadas e não preparadas aparece em ambas as contagens.

panels-discard-summary =
    { $count ->
        [one] { $count } arquivo afetado
       *[other] { $count } arquivos afetados
    }

    Preparados  { $staged }
    Não preparados  { $unstaged }
    Não rastreados  { $untracked }{ $overlap }

    Use Desfazer ou o backup descartado nas Ações para recuperar os arquivos.

panels-resolve-the-files-to-keep-the = Resolva os arquivos para manter as alterações reaplicadas.
panels-stash-pop-stopped-on-conflicts = Stash pop parou em conflitos
panels-stash-apply-stopped-on-conflicts = Stash aplicado parado em conflitos
panels-resolve-the-files-on-the-new = Resolva os arquivos no novo branch.
panels-stash-branch-stopped-on-conflicts = Stash branch parou em conflitos
panels-pull-completed-with-autostash-conflicts = Pull concluído com conflitos de autostash
panels-the-upstream-changes-are-on-the = As alterações upstream estão no branch. Resolve as alterações locais que o Git reaplica.
panels-other-conflicts-remain = Outros conflitos permanecem
panels-stash-conflicts-resolved = Conflitos do Stash resolvidos

panels-recovery-summary =
    { $scope ->
        [stash] Caminhos do Stash · { $unresolved } não resolvidos · { $staged } preparados · { $unstaged } não preparados
       *[conflict] Caminhos de Conflito · { $unresolved } não resolvidos · { $staged } preparados · { $unstaged } não preparados
    }

panels-retained-stash = Stash mantido · { $sha }· { $message }
panels-check-stashes-for-the-copy-git = Verifique o Stashes para a cópia do Git salva após o conflito.
panels-the-original-stash-is-absent-from = O stash original não está na lista de stashes atual.

panels-review-resolved-stash-paths =
    { $count ->
        [one] Revise { $count } caminho resolvido e quaisquer outras alterações reaplicadas antes de confirmar ou excluir o stash.
       *[other] Revise { $count } caminhos resolvidos e quaisquer outras alterações reaplicadas antes de confirmar ou excluir o stash.
    }

panels-review-stash = Revisar Stash
panels-dismiss = Dispensar
panels-partially-staged = Parcialmente preparado
panels-partially-staged-2 = { $path } (Parcialmente preparado)

panels-partially-staged-this-file-has-staged =
    { "" }
    Parcialmente preparado · Este arquivo tem alterações preparadas e não preparadas.

panels-collapse-all = Colapsar Tudo
panels-expand-all = Expandir tudo

panels-file-changes-in-working-directory =
    { $count ->
        [one] { $count } alteração de arquivo no diretório de trabalho
       *[other] { $count } alterações de arquivo no diretório de trabalho
    }

panels-view-changes = Visualizar Alterações
panels-back-to-history = Voltar para História
panels-move-to-bottom = Mover para o fim
panels-move-to-right = Mover para a direita
panels-recompose-with-ai = Recompor com IA
panels-sorted-by-path-click-to-sort = Ordenados por caminho (clique para ordenar por status)
panels-sorted-by-status-click-to-sort = Ordenados por status (clique para ordenar por caminho)
panels-path = Caminho
panels-tree = Árvore
panels-resolve-the-conflicts-or-abort-the = Resolva os conflitos ou aborte a operação antes de descartar as alterações.
panels-checking-discard = Verificando as alterações para descartar…
panels-review-discard = Revisar descartar
panels-discard-all = Descartar tudo
panels-discard-all-changes = Descartar todas as alterações?
panels-cannot-preview-discard = Não é possível visualizar o descarte
panels-check-again = Verifique novamente
panels-close = Fechar
panels-pulled-branch = Branch puxado
panels-stashed-local-changes = Mudanças locais Stashadas
panels-current-changes = Mudanças atuais
panels-stashed-changes = Alterações no stash
panels-discard-all-changes-2 = Descartar todas as alterações

panels-file-changes-on-branch =
    { $count ->
        [one] { $count } mudança de arquivo em
       *[other] { $count } alterações de arquivo em
    }

panels-compose-commits-with-ai = Compor commits com IA
panels-conflicts-in-progress = Conflitos em andamento

panels-file-conflicts-were-found =
    { $count ->
        [one] Um conflito de arquivo foi encontrado
       *[other] { $count } conflitos de arquivo foram encontrados
    }

panels-conflicted-files = Arquivos em conflito ({ $count })
panels-mark-all-resolved = Marcar tudo como resolvido
panels-current = Atual
panels-incoming = Chegando
panels-take-current = Usar versão atual ({ $branch })
panels-take-incoming = Usar versão recebida ({ $branch })
panels-open-in-the-merge-tool = Abrir na ferramenta de mesclagem
panels-mark-resolved = Marcar resolvido
panels-filter-changed-files = Filtrar arquivos alterados
panels-clear = Limpar
panels-files-shown-of-total = { $label } ({ $shown } de { $total })
panels-unstaged-files = Arquivos não preparados
panels-stage-all-including-hidden = Fazer o stage de todas as alterações, incluindo arquivos ocultos pelo filtro
panels-stage-all = Preparar tudo
panels-stage-all-changes = Preparar tudo
panels-no-unstaged-changes = Sem mudanças não preparadas
panels-no-unstaged-files-match-the-filter = Nenhum arquivo não preparado corresponde ao filtro
panels-working-directory-clean = Diretório de trabalho limpo
panels-stage-file = Preparar arquivo
panels-staged-files = Arquivos preparados
panels-unstage-all-including-hidden = Despreparar todas as alterações, incluindo arquivos ocultos pelo filtro
panels-unstage-all = Desfazer preparação de tudo
panels-unstage-all-changes = Desfazer preparação de tudo
panels-unstage-file = Desfazer preparação do arquivo
panels-no-staged-files-match-the-filter = Nenhum arquivo preparado corresponde ao filtro
panels-commit = Commit
panels-patch = Patch
panels-stash = Stash
panels-amend-previous-commit-option = Alterar commit anterior
panels-generate-a-commit-message-with-ai = Gerar uma mensagem de commit com AI
panels-review-ai-context = Revisão AI Contexto…
panels-could-not-generate-a-commit-message = Não foi possível gerar uma mensagem de commit. { $error }
panels-copy-error = Erro de cópia
panels-ai-settings = Configurações de AI
panels-share-your-uncommitted-changes-as-a = Compartilhe suas alterações não commitadas como um arquivo .patch, sem fazer push de um branch. Arquivos não rastreados devem ser preparados primeiro. Qualquer um pode aplicá-lo com GitCraft ou git apply.
panels-stash-title = Título do stash
panels-name-the-stash-with-ai = Nomear o stash com IA
panels-commit-options = Opções de commit
panels-compose-with-ai = Compor com IA
panels-split-your-changes-into-focused-commits = Divida suas alterações em commits focados com IA
panels-explain-the-working-changes-with-ai = Explique as mudanças de trabalho com IA
panels-unavailable = Indisponível
panels-git-default-key = Chave padrão do Git
panels-off = Desligado
panels-author = Autor · { $author } comentários
panels-this-amend-keeps-as-the-author = Este amend mantém { $author } como autor.
panels-signing = Assinatura · { $signing }

panels-effective-git-signing-configuration-for-this =
    Configuração de assinatura Git eficaz para esta árvore de trabalho
    { $signing }

panels-reading-git-identity = Lendo a identidade Git…
panels-push-after-committing = Push após o commit
panels-co-authors = Coautores:
panels-adds-a-co-authored-by-line = Adiciona uma linha Co-authored-by para cada pessoa (separe os nomes com vírgulas)
panels-name-email = Nome <email>, …
panels-skip-git-hooks = Ignorar Git hooks
panels-add-a-signed-off-by-trailer = Adicionar a linha Signed-off-by usando sua identidade do Git
panels-sign-off-dco = Adicionar declaração de origem (DCO, Signed-off-by)
panels-amend-message-only = Alterar apenas a mensagem
panels-staged-unstaged-stay = { $staged } preparados · { $unstaged } não preparados permanecem
panels-commit-includes-the-staged-changes-unstaged = O Commit inclui as alterações preparadas. Edições não preparadas e arquivos não rastreados permanecem na pasta de trabalho.
panels-scope = Âmbito de aplicação
panels-waiting-for-git = Esperando pelo Git
panels-no-tracked-changes-for-a-patch = Nenhumas alterações rastreadas para um patch
panels-save-patch = Salvar o patch
panels-no-changes-in-this-scope = Nenhuma alteração neste escopo

panels-stash-changes-to-files =
    { $count ->
        [one] Stash Alterações em { $count } Arquivo
       *[other] Stash Alterações em { $count } Arquivos
    }

panels-resolve-conflicts-to-commit =
    { $count ->
        [one] Resolver { $count } Conflito para Commit
       *[other] Resolva { $count } Conflitos para Commit
    }

panels-commit-and-merge = Commit e Merge
panels-no-changes-to-commit = Sem Alterações no Commit
panels-stage-files-to-commit = Preparar Arquivos para Commit
panels-type-a-message-to-commit = Digitar uma Mensagem para o Commit
panels-amend-previous-commit = Alterar o commit anterior
panels-amend-previous-commit-and-push = Alterar o commit e o push anteriores

panels-commit-changes-to-files =
    { $count ->
        [one] Commitar Alterações em { $count } Arquivo
       *[other] Commitar Alterações em { $count } Arquivos
    }

panels-commit-changes-to-files-and-push =
    { $count ->
        [one] Commitar Alterações em { $count } Arquivo e Push
       *[other] Commitar Alterações em { $count } Arquivos e Push
    }

panels-wait-for-the-running-commit-to = Aguarde que o commit em execução termine antes de fazer o commit novamente.
panels-resolve-and-stage-every-conflicted-file = Resolva e prepare todos os arquivos em conflito antes de commitar.
panels-amend-a-published-commit = Alterar um commit publicado?
panels-this-commit-is-already-on-its = Este commit já está na branch upstream. Modificá-lo altera seu ID e pode exigir um force push.
panels-amend-commit = Alterar commit
panels-filter-visible-files = Filtrar arquivos visíveis
panels-retry-folder-load = Tentar carregar pasta
panels-submodule-at = Submódulo em { $commit }
panels-this-path-contains-bytes-outside-utf = Este caminho contém bytes fora de UTF-8 e não pode ser aberto.
panels-loading-commit = A carregar commit…
panels-commit-label = Commit:
panels-copy-commit-sha = Copiar commit sha
panels-close-esc = Fechar (Esc)
panels-explain-this-commit-with-ai = Explique este commit com AI
panels-verified-signature = Assinatura verificada
panels-bad-signature = Assinatura inválida
panels-valid-signature-unknown-trust = Assinatura válida, confiança desconhecida
panels-expired-signature = Assinatura expirada
panels-signature-key-expired = Chave de assinatura expirada
panels-signature-key-revoked = Chave de assinatura revogada
panels-signature-could-not-be-checked = A assinatura não pôde ser verificada
panels-authored-date = Autor { $date }
panels-based-on = Baseado em
panels-parent = Pai
panels-more-parents = +{ $count } mais
panels-compare-with-2 = Comparar com
panels-parent-2 = Pai { $number } · { $sha }
panels-delete-reviewed-stash = Excluir Avaliado Stash
panels-delete-the-saved-copy-after-reviewing = Excluir a cópia salva após revisar seus arquivos
panels-resolve-the-conflicts-first = Resolva os conflitos primeiro
panels-modified-count = { $count } modificados
panels-added-count = + { $count } adicionados
panels-deleted-count = − { $count } suprimido
panels-files = Arquivos
panels-include-unchanged-files = Incluir arquivos inalterados
panels-browse-every-file-in-this-commit = Navegue por todos os arquivos neste commit, incluindo arquivos que ele não alterou
panels-loading-files-2 = Carregando os arquivos…
panels-no-file-changes-to-show = Nenhuma alteração de arquivo para mostrar.
panels-the-stash-or-conflict-state-changed = O estado de stash ou conflito mudou. Revise novamente antes de excluir.
panels-delete-the-saved-stash-after-reviewing = Excluir o stash { $sha } ({ $message }) salvo após revisar os arquivos reaplicados?
panels-delete-reviewed-stash-2 = Excluir stash revisado?
panels-delete-stash = Excluir o Stash
panels-resolve-the-current-conflicts-before-deleting = Resolva os conflitos atuais antes de excluir o stash salvo.
panels-compare-with-upstream = Compare com upstream
panels-viewing-diff-between-a-commit-and = Visualizando diff entre um commit e o WIP
panels-combined-changes = Alterações combinadas
panels-viewing-diff-between-2-commits = Visualizando diff entre 2 commits
panels-close-comparison-esc = Fechar comparação (Esc)
panels-from = De
panels-to = Para
panels-working-directory = Diretório de trabalho
panels-copy = Cópia { $sha }
panels-the-upstream-is-a-local-branch = O upstream é um branch local.
panels-comparison-uses-a-snapshot-of-fetch = Comparação usa um snapshot de { $remote }. Status do Fetch quando foi solicitado: { $status }
panels-swap-endpoints = Trocar endpoints

panels-files-changed =
    { $count ->
        [one] { $count } arquivo alterado
       *[other] { $count } arquivos alterados
    }

panels-clear-selection-esc = Limpar a seleção (Esc)
panels-selected-commit-actions = Ações de commit selecionadas
panels-interactive-rebase = Rebase Interativo

panels-drop-commits =
    { $count ->
        [one] Remover { $count } commit
       *[other] Remover { $count } commits
    }

panels-commits-selected =
    { $count ->
        [one] { $count } commit selecionado
       *[other] { $count } commits selecionados
    }

panels-select-consecutive-commits-to-see-their = Selecione commits consecutivos para ver suas alterações combinadas.
panels-commit-summary = Resumo do commit
panels-description = Descrição
panels-no-spelling-suggestions = Sem sugestões de ortografia
