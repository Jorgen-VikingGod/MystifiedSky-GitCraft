core-system-could-not-identify-the-discarded-changes = Não foi possível identificar as alterações descartadas.
core-system-choose-a-gitcraft-discard-backup = Escolha um backup do GitCraft discard.
core-system-this-discard-backup-is-no-longer = Este backup de descarte não está mais disponível.
core-system-could-not-read-the-files-in = Não foi possível ler os arquivos neste backup de restauração.
core-system-there-are-no-files-in-this = Não há arquivos neste backup de restauração.
core-system-the-files-have-changed-since-the = Os arquivos foram alterados desde a restauração. Salve essas alterações antes de recuperar esse backup.
core-system-an-untracked-file-would-be-overwritten = Um arquivo não rastreado seria substituído. Mova-o antes de recuperar este backup.

core-system-could-not-reset-the-working-files =
    { $message }
    Não foi possível redefinir os arquivos de trabalho após a recuperação falhar: { $detail }
    O backup ainda está disponível.

core-system-could-not-start = Não foi possível iniciar { $program }: { $error }
core-system-choose-an-editor-executable = Escolha um editor executável.
core-system-the-executable-was-not-found-browse = O executável não foi encontrado. Procure o caminho completo ou use um comando em PATH.
core-system-this-editor-has-no-launcher-on = Este editor não possui um lançador nesta plataforma.
core-system-via-launch-services-use-open-sample = { $app } via Serviços de lançamento. Use Abrir amostra para verificar.
core-system-the-launcher-was-not-found-on = O lançador { $cmd } não foi encontrado no PATH. Escolha um executável personalizado se o editor estiver instalado.
core-system-could-not-create-a-temporary-folder = Não foi possível criar uma pasta temporária: { $error }
core-system-could-not-write-the-sample-file = Não foi possível gravar o arquivo de amostra: { $error }
core-system-the-temporary-folder-path-is-not = O caminho da pasta temporária não é UTF-8 válido.
core-system-choose-the-editor-executable-in-preferences = Escolha o editor executável em Preferências > Ferramentas externas.
core-system-choose-a-supported-editor-in-preferences = Escolha um editor compatível em Preferências > Ferramentas externas.
core-system-editor-launcher-wasnt-found = Editor launcher { $cmd } não foi encontrado.
core-system-editor-launcher-wasnt-found-choose-its = Editor launcher { $cmd } não foi encontrado. Escolha seu executável em Preferências > Ferramentas Externas.
core-system-could-not-open = Não foi possível abrir { $app }: { $stderr }
core-system-choose-the-terminal-executable-in-preferences = Escolha o executável do terminal em Preferências > Ferramentas externas.
core-system-choose-a-supported-terminal-in-preferences = Escolha um terminal suportado em Preferências > Ferramentas externas.
core-system-no-terminal-launcher-found-choose-one = Não foi encontrado nenhum iniciador de terminal. Escolha um em Preferências > Ferramentas externas.
core-system-git-bash-wasnt-found-next-to = O Git Bash não foi encontrado ao lado do executável Git configurado.
core-system-custom-flags-contain-an-unclosed-quote = Flags personalizadas contêm uma aspa não fechada.
core-system-this-file-has-no-changes-to = Este arquivo não tem alterações para exportar.
core-system-there-are-no-uncommitted-changes-to = Não há alterações não commitadas para colocar em um patch (arquivos novos devem ser preparados primeiro).
core-system-merge-commits-cannot-be-exported-as = Os commits de mesclagem não podem ser exportados como patches de caixa de correio.
core-system-the-patch-series-exceeds-the-64 = A série de patches excede o limite de exportação de 64 MB. Selecione menos confirmações.
core-system-the-patch-contains-a-path-that = O patch contém um caminho que não é UTF-8 válido.
core-system-git-could-not-list-all-paths = O Git não pôde listar todos os caminhos no patch.
core-system-git-could-not-identify-both-paths = O Git não conseguiu identificar ambos os caminhos em um arquivo renomeado.
core-system-no-paths-found-in-the-patch = Nenhum caminho encontrado no patch.
core-system-could-not-open-the-git-commit = Não foi possível abrir o modelo de commit do Git: { $error }
core-system-git-commit-templates-must-be-text = Os modelos de commit do Git devem ser de texto com menos de 64 KB.
core-system-the-git-commit-template-is-not = O modelo de commit do Git não é UTF-8.
core-system-select-a-regular-file = Selecione um arquivo regular
core-system-could-not-read-the-patch-for = Não foi possível ler o patch para revisão: { $error }
core-system-the-temporary-patch-path-contains-unsupported = O caminho de patch temporário contém caracteres não suportados.
core-system-could-not-read-the-patch-preview = Não foi possível ler a visualização do patch: { $error }
core-system-the-file-summary-is-unavailable-for = O resumo do arquivo não está disponível para esta caixa de correio. O Git decodificará as mensagens quando você as importar.
core-system-the-patch-file-changed-after-you = O arquivo patch foi alterado após você revisá-lo. Abra a prévia novamente antes de aplicar.
core-system-could-not-read-the-patch-file = Não foi possível ler o arquivo de patch: { $error }
core-system-the-patch-filename-contains-unsupported-characte = O nome do arquivo de patch contém caracteres não suportados.
core-system-finish-or-abort-the-current-git = Termine ou aborte a operação Git atual antes de importar um patch de caixa de correio.
core-system-the-saved-path-is-a-file = O caminho salvo é um arquivo. Escolha a pasta do repositório.
core-system-the-repository-folder-could-not-be = A pasta do repositório não pôde ser encontrada.
core-system-could-not-open-the-repository-folder = Não foi possível abrir a pasta do repositório. { $error }
core-system-enter-each-range-as-base-tip = Insira cada intervalo como base..tip, usando dois IDs de commit, branches ou tags.
core-system-git-could-not-resolve-to-a = O Git não pôde resolver { $reference } para um commit.
core-system-conflict-prevention-is-off-while-is = A prevenção de conflitos está desligada enquanto o { $head } está verificado.
core-system-no-branch-matches-this-repositorys-base = Nenhum branch corresponde aos branches base deste repositório.
core-system-no-target-branch-to-compare-with = Nenhum branch de destino para comparar.
core-system-git-could-not-resolve-both-commits = O Git não pôde resolver os dois commits para a visualização.
core-system-git-reported-a-merge-conflict-without = O Git relatou um conflito de mesclagem sem nomear um arquivo.
core-system-the-displayed-diff-has-changed-refresh = O diff exibido mudou. Atualize-o e selecione a alteração novamente.
core-system-partial-staging-requires-utf-8-text = O staging parcial requer texto UTF-8. Prepare o arquivo inteiro para preservar seu encoding original.
core-system-that-change-is-no-longer-there = Essa alteração não está mais lá. O arquivo foi alterado; tente novamente.
core-system-invalid-hunk-header = Cabeçalho de pedaço inválido
core-system-invalid-old-hunk-range = Intervalo de hunk antigo inválido
core-system-invalid-new-hunk-range = Intervalo de hunk novo inválido
core-system-hunk-at-line-did-not-apply = hunk na linha { $start } não se aplicou
core-system-hunk-range-overflow = Estouro de intervalo de hunk
core-system-the-temporary-index-path-is-not = O caminho do índice temporário não é UTF-8 válido.
core-system-the-original-path-already-exists-move = O caminho original já existe. Mova-o antes de fazer o stash da renomeação.
core-system-could-not-open-a-temporary-rename = Não foi possível abrir um patch de renomeação temporária.
core-system-there-are-no-unstaged-changes-to = Não há alterações não preparadas para descartar.
core-system-the-rename-or-its-working-file = O nome do arquivo ou seu arquivo de trabalho foi alterado. Atualize e tente novamente.
core-system-git-kept-the-snapshot-in-stashes = O Git manteve o snapshot em Stashes antes da limpeza falhar. { $message }
core-system-there-are-no-untracked-files-to = Não há arquivos não rastreados para stash.
core-system-could-not-read-all-untracked-paths = Não foi possível ler todos os caminhos não rastreados com segurança.
core-system-an-untracked-file-overlaps-a-staged = Um arquivo não rastreado sobrepõe uma exclusão preparada. Faça commit ou desprepare essa exclusão primeiro.
core-system-the-displayed-diff-changed-refresh-it = O diff exibido foi alterado. Atualize-o e selecione a alteração novamente.
core-system-the-selected-hunk-is-unavailable = O hunk selecionado não está disponível.
core-system-the-selected-change-overlaps-staged-changes = A alteração selecionada sobrepõe alterações preparadas. Stash o arquivo ou desprepare as alterações que se sobrepõem primeiro.
core-system-no-changed-lines-were-selected = Nenhuma linha alterada foi selecionada.
core-system-the-selection-was-saved-to-the = A seleção foi salva no stash. O Git não pôde removê-la da pasta de trabalho: { $error }
core-system-the-file-is-too-large-for = O arquivo é muito grande para visualização de formato.
core-system-utf-8-with-bom = UTF-8 com BOM
core-system-no-line-endings = Sem terminações de linha
core-system-git-could-not-verify-the-file = O Git não pôde verificar o atributo working-tree-encoding do arquivo.
core-system-git-specifies-a-working-tree-encoding = O Git especifica um encoding de working-tree para este arquivo. Revise .gitattributes antes de convertê-lo para UTF-8.
core-system-the-file-changed-outside-this-editor = O arquivo foi alterado fora deste editor. Seu rascunho foi mantido. Reabra o arquivo e compare antes de salvar.
core-system-file-has-no-parent-directory = Arquivo não tem diretório pai
core-system-file-has-no-name = O arquivo não tem nome
core-system-the-file-resolves-outside-this-repository = O arquivo resolve fora deste repositório e não pode ser salvo aqui.
core-system-the-file-resolves-into-the-repositorys = O arquivo é resolvido nos metadados Git do repositório e não pode ser salvo aqui.
core-system-the-resolved-path-is-not-valid = O caminho resolvido não é UTF-8 válido e seus atributos não podem ser verificados.
core-system-could-not-verify-the-git-lfs = Não foi possível verificar o bloqueio Git LFS para { $file }: { $error }
core-system-lock-with-git-lfs-before-editing = Bloqueie { $file } com Git LFS antes de editá-lo.
core-system-the-output-format-or-destination-changed = O formato de saída ou destino mudou após a visualização. Revise o formato de arquivo novamente antes de salvar.
core-system-existing-bytes-cannot-be-decoded = Bytes existentes não podem ser decodificados com esta codificação. Escolha a codificação do repositório correta ou converta explicitamente o texto revisado para UTF-8; o arquivo original foi mantido.
core-system-reload-the-file-history-to-continue = Recarregar o histórico de arquivos para continuar.
core-system-this-history-position-is-invalid = Esta posição do histórico é inválida.
core-system-choose-a-commit-to-blame = Escolha um commit para blamear.
core-system-could-not-read-this-file-for = Não foi possível ler este arquivo para blame
core-system-this-file-exceeds-the-2-mb = Este arquivo excede o limite de blame de 2 MB. Abra-o em um editor externo.
core-system-this-file-exceeds-the-100-000 = Este arquivo excede o limite de blame de 100000 linhas.
core-system-is-not-a-file-in-this = "{ $file }" não é um arquivo neste repositório
core-system-could-not-read-this-file-it = Não foi possível ler este arquivo. Ele pode ter sido movido ou removido.
core-system-this-file-is-too-large-to = Este arquivo é muito grande para copiar.
core-system-this-is-a-binary-file-so = Este é um arquivo binário, portanto não pode ser copiado como texto.
core-system-git-version-check-timed-out = O tempo de verificação da versão Git expirou.
core-system-git-could-not-start-requirement = O GitCraft requer o Git 2.38 ou posterior. O Git não pôde ser iniciado. Verifique Preferências > Experimental > Executável Git.
core-system-git-is-too-old = O GitCraft requer o Git 2.38 ou mais recente. O executável configurado relata Git { $version }.
core-system-git-reported-no-version = O GitCraft requer o Git 2.38 ou mais recente. O executável configurado não relatou uma versão do Git.
core-system-history-filters-must-be-at-most = Os filtros de histórico devem ter no máximo 4096 bytes e não podem conter caracteres NUL.
core-system-enter-dates-in-yyyy-mm-dd = Insira datas no formato YYYY-MM-DD.
core-system-the-end-date-must-be-on = A data de término deve ser na data de início ou depois.
core-system-choose-a-supported-content-search-mode = Escolha um modo de pesquisa de conteúdo suportado.
core-system-enter-a-repository-relative-path-using = Digite um caminho relativo ao repositório usando barras.
core-system-a-git-read-stopped-unexpectedly = uma leitura do Git parou inesperadamente
core-system-git-status-read-stopped-unexpectedly = A leitura do status do Git parou inesperadamente
core-system-file-mode-changed = Modo de arquivo alterado de { $old } para { $new }
core-system-partial-changes-and-text-patch-export = Alterações parciais e exportação de patch de texto exigem conteúdo de patch UTF-8. Prepare o arquivo inteiro para preservar seus bytes originais, ou converta-o explicitamente para UTF-8 primeiro.
core-system-large-diff-use-the-virtualized-comparison = Grande diff: use a comparação virtualizada ou ações de arquivo completo.
core-system-binary-file = Arquivo binário
core-system-history-changed-reload-the-repository-to = O histórico foi alterado; recarregar o repositório para continuar.
core-system-could-not-create-a-cancellable-git = Não foi possível criar um trabalho Git cancelável: { $error }
core-system-could-not-start-git = Não foi possível iniciar o git: { $error }
core-system-could-not-read-the-selected-git = Não foi possível ler o ponteiro do Git LFS selecionado. Atualize o arquivo e tente novamente.
core-system-the-lfs-pointer-changed-refresh-the = O ponteiro LFS foi alterado. Atualize o arquivo e revise o novo ID de objeto.
core-system-git-lfs-kept-the-pointer-because = O Git LFS manteve o ponteiro porque não conseguiu armazenar o objeto em cache. Verifique as configurações de endpoint e download do LFS.
core-system-the-working-copy-no-longer-has = A cópia de trabalho já não tem este ponteiro. O conteúdo do arquivo existente foi mantido.
core-system-this-pointer-uses-a-git-lfs = Esse ponteiro usa uma extensão Git LFS. Restaure-o com a configuração Git LFS do repositório.
core-system-the-pointer-differs-from-the-current = O ponteiro difere do commit atual ou da versão preparada. Revise o arquivo antes de restaurá-lo.
core-system-the-working-pointer-is-unavailable = O ponteiro de trabalho está indisponível.
core-system-the-working-pointer-changed-review-the = O ponteiro de trabalho foi alterado. Revise o arquivo antes de restaurá-lo.
core-system-git-lfs-did-not-report-a = O Git LFS não relatou um cache local.
core-system-download-the-git-lfs-object-before = Baixe o objeto Git LFS antes de substituir seu ponteiro de cópia de trabalho.
core-system-the-cached-lfs-object-is-larger = O objeto LFS em cache é maior do que o tamanho revisado.
core-system-the-cached-lfs-object-failed-verification = O objeto LFS em cache falhou na verificação. O ponteiro de trabalho foi mantido.
core-system-the-working-pointer-changed-while-reading = O ponteiro de trabalho mudou durante a leitura do objeto em cache.
core-system-repository-scan-canceled = Verificação do repositório cancelada.
core-system-could-not-scan-this-folder = Não foi possível verificar esta pasta: { $error }
core-system-branch-is-required = { $branch } branch é necessário

core-system-gitflow-name-is-required =
    { $kind ->
        [feature] Nome do recurso é obrigatório
        [release] O nome da versão é obrigatório
       *[hotfix] O nome do hotfix é necessário
    }

core-system-unknown-gitflow-branch-type = Tipo de branch desconhecido do Gitflow

core-system-gitflow-branch-required-to-start =
    { $kind ->
        [feature] O branch { $branch } é necessário para iniciar um recurso
        [release] O branch { $branch } é necessário para iniciar uma versão
       *[hotfix] O branch { $branch } é necessário para iniciar um hotfix
    }

core-system-unknown-gitflow-branch-type-2 = Tipo de branch Gitflow desconhecido.
core-system-the-tag-is-invalid = A tag { $tag } é inválida.
core-system-tag-exists-and-does-not-point = A tag { $tag } existe e não aponta para um commit.

core-system-gitflow-branch-required-to-finish-this =
    { $kind ->
        [feature] O branch { $branch } é necessário para concluir este recurso.
        [release] O branch { $branch } é necessário para concluir esta versão.
       *[hotfix] A branch { $branch } é necessária para concluir este hotfix.
    }

core-system-the-target-branch-is-checked-out = O branch de destino { $branch } é verificado em { $path }.
core-system-tag-already-exists-and-does-not = A tag { $tag } já existe e não corresponde a esta operação inacabada.

core-system-gitflow-nothing-to-finish =
    { $kind ->
        [feature] Nenhum recurso para terminar
        [release] Nenhuma liberação para terminar
       *[hotfix] Nenhum hotfix para terminar
    }

core-system-branch-is-required-to-finish-feature = { $branch } branch é necessário para terminar o recurso

core-system-gitflow-branch-required-to-finish =
    { $kind ->
        [feature] O branch { $branch } é necessário para terminar o recurso
        [release] O branch { $branch } é necessário para terminar a versão
       *[hotfix] O branch { $branch } é necessário para concluir o hotfix
    }

core-system-a-default-branch-could-not-be = Uma branch padrão não pôde ser determinada. A limpeza da branch precisa de uma branch padrão para comparar.
core-system-git-returned-an-incomplete-branch-record = O Git retornou um registro de branch incompleto.
core-system-could-not-inspect-gitmodules = Não foi possível inspecionar .gitmodules: { $error }
core-system-gitmodules-must-be-a-regular-file = .gitmodules deve ser um arquivo regular.
core-system-could-not-read-gitmodules = Não foi possível ler .gitmodules: { $error }
core-system-gitmodules-exceeds-the-1-mib-review = .gitmodules excede o limite de revisão de 1 MiB.
core-system-the-path-is-no-longer-listed = O caminho não está mais listado em .gitmodules.
core-system-more-than-one-submodule-uses-this = Mais de um submódulo usa esse caminho em .gitmodules.
core-system-enter-a-remote-url-or-path = Digite um URL remoto ou caminho sem caracteres de controle.
core-system-could-not-resolve-repository-folder = Não foi possível resolver a pasta do repositório: { $error }
core-system-resolve-the-linked-submodule-folder-before = Resolva a pasta de submódulo vinculada antes de atualizar seu URL.
core-system-gitmodules-changed-since-this-review-open = .gitmodules foi alterado desde esta revisão. Abra os detalhes do submodule novamente.
core-system-this-revision-uses-git-lfs = Esta revisão usa Git LFS. Instale o Git LFS, execute git lfs install, e tente o checkout novamente.
core-system-git-lfs-version-check-timed-out = O tempo de verificação da versão Git LFS expirou.
core-system-could-not-check-the-target-tree = Não foi possível verificar a árvore de destino para atributos Git LFS.
core-system-could-not-read-the-target-trees = Não foi possível ler os atributos Git LFS da árvore de destino.
core-system-git-lfs-configuration-check-timed-out = O tempo limite de verificação de configuração do Git LFS expirou.
core-system-git-lfs-did-not-report-its = O Git LFS não relatou sua localização de cache.
core-system-cache-cleanup-is-unavailable-for-a = A limpeza de cache não está disponível para um diretório de armazenamento Git LFS personalizado ou compartilhado.
core-system-git-lfs-returned-an-unrecognized-cache = O Git LFS retornou um candidato de cache não reconhecido. Atualize o Git LFS e tente novamente.
core-system-a-git-lfs-cache-object-points = Um objeto de cache Git LFS aponta para fora de sua localização esperada.
core-system-git-lfs-returned-incomplete-cache-details = O Git LFS retornou detalhes de cache incompletos. Atualize o Git LFS e tente novamente.
core-system-git-returned-incomplete-lockable-attributes = Git retornou atributos bloqueáveis incompletos.
core-system-the-git-lfs-lock-server-did = O servidor de bloqueio Git LFS não respondeu.
core-system-the-git-lfs-server-did-not = O servidor Git LFS não retornou a propriedade de bloqueio verificada.
core-system-missing-git-lfs-lock-id = Faltando o ID de bloqueio Git LFS.
core-system-missing-git-lfs-lock-path = Caminho de bloqueio Git LFS ausente.
core-system-an-ignore-rule-must-be-a = Uma regra de ignorar deve ser uma única linha de texto.
core-system-could-not-read-gitignore-its-contents = Não foi possível ler .gitignore; seu conteúdo foi mantido: { $error }
core-system-this-gitignore-contains-binary-or-unsupported = Este .gitignore contém dados codificados binários ou não suportados. Seu conteúdo foi mantido.
core-system-choose-an-empty-folder-for-a = Escolha uma pasta vazia para um novo repositório. Os arquivos existentes não foram alterados.
core-system-repository-created-but-git-lfs-setup = Repositório criado, mas a configuração do Git LFS não foi concluída: { $message }. Verifique a instalação do Git LFS e o hook pré-push existente, e tente inicializar o LFS nas preferências do repositório.
core-system-text-cannot-be-saved-as = Este texto não pode ser salvo como { $encoding }. Salve como UTF-8 para preservar todos os caracteres.
core-system-set-your-name-and-email-profiles = Defina seu nome e e-mail (Perfis ou Contas) primeiro.
core-system-a-gpg-passphrase-cannot-contain-line = Uma senha GPG não pode conter quebras de linha.
core-system-the-key-was-created-but-could = A chave foi criada, mas não pôde ser encontrada posteriormente.
core-system-no-public-key-found-for = Nenhuma chave pública encontrada para { $key }
core-system-the-backup-files-or-git-operation = Os arquivos de backup ou a operação Git foram alterados. Revise os candidatos novamente antes de excluí-los.
core-system-gitcraft-is-closing = O GitCraft está fechando.
core-system-request-cancelled = Solicitação cancelada
core-system-the-request-timed-out = A solicitação expirou.
core-system-read-cancelled-or-timed-out = Leitura cancelada ou expirada
core-system-git-command-timed-out-review-the = Comando Git expirou. Revise o estado do repositório antes de tentar novamente.
core-system-git-read-cancelled-or-timed-out = Leitura do Git cancelada ou com tempo limite
core-system-git-output-exceeded-the-read-budget = A saída do Git excedeu o orçamento de leitura
core-system-these-commits-include-a-merge-interactive = Esses commits incluem um merge. Rebase interativo sobre commits de merge não é suportado.
core-system-could-not-locate-the-repositorys-git = Não foi possível localizar o diretório Git do repositório.
core-system-finish-or-abort-the-current-replay = Terminar ou abortar a reprodução atual antes de iniciar outro plano.
core-system-each-replay-step-must-identify-a = Cada etapa de repetição deve identificar um commit pelo seu hash completo.
core-system-a-replay-command-must-be-one = Um comando de replay deve ser uma linha não vazia de no máximo 8192 bytes.
core-system-the-replay-plan-contains-a-merge = O plano de reprodução contém um commit de mesclagem. Faça cherry-pick individualmente para escolher um pai.
core-system-could-not-prepare-a-merge-conflict = Não foi possível preparar um conflito de mesclagem. { $error }
core-system-the-folder-doesnt-exist = A pasta { $path } não existe
core-system-is-not-a-git-repository = { $path } não é um repositório Git
core-system-the-selected-commit-is-no-longer = O commit selecionado não está mais disponível.
core-system-the-selected-commit-is-invalid = O commit selecionado é inválido.
core-system-this-repositorys-remote-isnt-on-a = O remoto deste repositório não está em um serviço conectado ({ core-hosting-settings }).
core-system-enter-a-folder-name-without-parent = Digite um nome de pasta, sem diretórios principais.
core-system-no-available-clone-folder-name-was = Nenhum nome de pasta clone disponível foi encontrado. Escolha um nome diferente ou uma pasta pai.
core-system-enter-a-repository-url-or-path = Digite um URL ou caminho de repositório, sem opções de comando.
core-system-use-a-single-valid-folder-name = Use um único nome de pasta válido dentro da pasta pai selecionada.
core-system-folder-already-exists-try = A pasta { $name } já existe. Tente { $available }.
core-system-lfs-required-history-downloaded = { core-system-this-revision-uses-git-lfs } O histórico do Git foi baixado para { $folder }.
core-system-the-repository-was-cloned-but-its = O repositório foi clonado, mas seus submódulos não puderam ser inicializados: { $message }
core-system-the-repository-was-cloned-but-the = O repositório foi clonado, mas o checkout esparso não pôde ser definido: { $message }
core-system-settings-path-has-no-parent = O caminho de configurações não tem pai
core-system-invalid-preferences-were-preserved-in = Preferências inválidas foram preservadas em { $saved }.
core-system-could-not-read-the-existing-preferences = Não foi possível ler { $path }: { $error }. As preferências existentes foram mantidas.
core-system-restored-preferences-from-the-last-readable = Preferências restauradas do último backup legível.
core-system-no-readable-backup-was-available = { $warning } Nenhum backup legível estava disponível.
core-system-preferences-must-be-a-json-object = As preferências devem ser um objeto JSON.
core-system-preferences-on-disk-are-invalid-restart = As preferências no disco são inválidas. Reinicie para recuperá-las antes de salvar.
core-system-could-not-lock-the-preferences = Não foi possível bloquear as preferências: { $error }
core-system-failed-to-open-path = Falha ao abrir caminho
core-system-failed-to-open = Falha ao abrir: { $error }
core-system-the-stash-message-contains-an-invalid = A mensagem de stash contém um caractere inválido.
core-system-git-could-not-resolve-the-stash = O Git não pôde resolver o caminho do stash.
core-system-this-repository-does-not-have-a = Este repositório não tem um log de stash com suporte a arquivos que o GitCraft possa editar com segurança.
core-system-could-not-lock-the-stash-list = Não foi possível bloquear a lista de stashes: { $error }
core-system-that-stash-no-longer-exists = Esse stash não existe mais.
core-system-the-selected-stash-moved-refresh-and = O stash selecionado foi movido. Atualize e tente novamente.
core-system-the-stash-log-is-incomplete = O log do stash está incompleto.
core-system-the-stash-log-entry-has-no = A entrada do log stash não tem campo de mensagem.
core-system-the-stash-order-changed-refresh-and = A ordem do stash foi alterada. Atualize e tente novamente.
core-system-the-repository-window-has-closed = A janela do repositório foi fechada.
core-system-paste-at-most-256-kb-at = Cole no máximo 256 KB de cada vez no terminal.
core-system-that-terminal-has-closed = Esse terminal fechou
core-system-terminal-input-is-busy-or-closed = A entrada do terminal está ocupada ou fechada. Aguarde antes de enviar mais entrada.
core-system-the-update-feed-names-an-invalid = O feed de atualização nomeia uma versão inválida.
core-system-the-newest-release-has-no-update = A versão mais recente não tem atualização para esta plataforma.
core-system-the-update-feed-has-an-invalid = O feed de atualização tem um endereço de download inválido.
core-system-the-update-feed-has-an-insecure = O feed de atualização tem um endereço de download inseguro.
core-system-the-update-signature-is-malformed = A assinatura de atualização está mal formada.
core-system-the-update-public-key-is-invalid = A chave pública de atualização é inválida.
core-system-the-updates-signature-doesnt-match-it = A assinatura da atualização não corresponde. Ela não foi instalada.
core-system-the-update-is-signed-for-version = A atualização é assinada para a versão { $signed }, não { $version }.
core-system-this-copy-was-installed-from-a = Esta cópia foi instalada a partir de um pacote. Instale o pacote DEB ou RPM mais recente a partir de GitHub Releases.
core-system-updates-arent-available-on-this-platform = As atualizações não estão disponíveis nesta plataforma.
core-system-the-update-feed-answered = O feed de atualização respondeu { $status }.
core-system-the-update-feed-is-too-large = O feed de atualização é muito grande.
core-system-the-update-feed-is-not-valid = O feed de atualização não é válido.
core-system-could-not-save-the-update = Não foi possível salvar a atualização: { $error }
core-system-the-download-answered = O download respondeu { $status }.
core-system-the-update-is-too-large = A atualização é muito grande.
core-system-could-not-find-gitcraft = Não foi possível encontrar GitCraft: { $error }
core-system-could-not-identify-this-gitcraft-process = Não foi possível identificar este processo GitCraft: { $error }
core-system-could-not-schedule-the-installer = Não foi possível agendar o instalador: { $error }
core-system-this-copy-is-not-an-appimage = Esta cópia não é uma AppImage.
core-system-could-not-find-gitcrafts-application-bundle = Não foi possível encontrar o pacote de aplicativos do GitCraft.
core-system-could-not-locate-windows-powershell = Não foi possível localizar o Windows PowerShell.
core-system-could-not-find-the-installed-gitcraft = Não foi possível encontrar o GitCraft instalado.
core-system-could-not-start-gitcraft-again = Não foi possível iniciar o GitCraft novamente: { $error }
core-system-the-update-is-not-an-appimage = A atualização não é uma AppImage.
core-system-the-appimage-has-no-folder = O AppImage não tem pasta.
core-system-could-not-write-the-update-next = Não foi possível gravar a atualização ao lado do AppImage: { $error }
core-system-could-not-replace-the-appimage = Não foi possível substituir o AppImage: { $error }
core-system-could-not-find-a-package-manager = Não foi possível encontrar um gerenciador de pacotes para instalar a atualização.
core-system-could-not-find-pkexec = Não foi possível encontrar o pkexec, que solicita permissão de administrador. Instale a atualização com o gerenciador de pacotes.
core-system-could-not-ask-for-administrator-permission = Não foi possível solicitar permissão de administrador: { $error }
core-system-the-package-installer-failed = O instalador do pacote falhou: { $error }
core-system-the-package-installer-exited-with = O instalador do pacote saiu com o código { $code }.
core-system-the-application-has-no-folder = O aplicativo não tem pasta.
core-system-could-not-unpack-the-update-next = Não foi possível descompactar a atualização ao lado de GitCraft: { $error }
core-system-could-not-unpack-the-update = Não foi possível descompactar a atualização: { $error }
core-system-the-update-holds-no-application = A atualização não possui aplicação.
core-system-could-not-move-the-current-gitcraft = Não foi possível mover o GitCraft atual para um lado: { $error }
core-system-could-not-install-the-update = Não foi possível instalar a atualização: { $error }
core-system-cannot-watch = Não é possível assistir { $directory }: { $error }
core-system-workspace = Espaço de trabalho
core-system-could-not-write-the-workspace = Não foi possível escrever no espaço de trabalho: { $error }
core-system-the-workspace-file-is-larger-than = O arquivo de espaço de trabalho é maior que 1 MiB.
core-system-could-not-read-the-workspace = Não foi possível ler o espaço de trabalho: { $error }
core-system-this-is-not-a-gitcraft-workspace = Este não é um arquivo de espaço de trabalho do GitCraft.
core-system-imported-workspace = Espaço de trabalho importado
core-system-the-workspace-file-is-larger-than-2 = O arquivo de espaço de trabalho é maior que 8 MiB.
core-system-could-not-read-the-workspace-folders = Não foi possível ler as pastas do espaço de trabalho: { $error }
core-system-folder-path-is-missing = O caminho da pasta está ausente
core-system-a-block-comment-in-the-workspace = Um comentário de bloco no espaço de trabalho está incompleto.
core-system-this-linked-worktree-is-no-longer = Esta árvore de trabalho vinculada não está mais registrada.
core-system-choose-a-worktree-folder-and-enter = Escolha uma pasta de worktree e insira um nome de branch válido.
core-system-the-folder-already-has-a-worktree = A pasta { $path } já possui um worktree.
core-system-is-already-checked-out-at = { $branch } já está verificado em { $path }.
core-system-the-folder-already-contains-files-choose = A pasta { $path } já contém arquivos. Escolha uma pasta vazia ou nova.
core-system-could-not-use = Não foi possível usar { $path }. { $error }
core-system-enter-a-valid-name-for-the = Insira um nome válido para a nova branch.
core-system-the-branch-already-exists-choose-the = O branch { $branch } já existe. Escolha o branch existente ou insira um novo nome.
core-system-the-worktree-is-locked-disconnected-or = O worktree está bloqueado, desconectado ou foi movido. Atualize e revise novamente.
core-system-could-not-remove-the-stale-worktree = Não foi possível remover o registro de worktree obsoleto. { $error }
core-system-the-worktree-registry-is-outside-the = O registro do worktree está fora do repositório.
core-system-the-worktree-is-locked-or-its = O worktree está bloqueado ou seu link Git foi alterado.
core-system-the-worktree-registration-is-ambiguous-or = O registro do worktree é ambíguo ou redirecionado.
core-system-gits-registration-for-this-folder-could = O registro do Git para esta pasta não pôde ser encontrado.
core-system-the-worktree-was-reconnected-or-locked = O worktree foi reconectado ou bloqueado. Atualize e tente novamente.
core-system-runtime-directory-not-private = O diretório de tempo de execução { $path } deve ser de propriedade do usuário atual e ter permissões 0700.
core-system-storage-directory-changed = O diretório de armazenamento { $path } foi alterado. Reinicie o GitCraft antes de salvar nele.
core-system-storage-entry-not-file = A entrada de armazenamento { $path } não é um arquivo regular.
core-system-storage-entry-not-owned = A entrada de armazenamento { $path } deve pertencer ao usuário atual e não deve ser gravável por outros usuários.
core-system-storage-record-invalid = Os metadados de armazenamento em { $path } são inválidos ou incompatíveis.Recupere-os antes de continuar.
core-system-storage-lock-not-owned = O bloqueio de armazenamento { $path } deve pertencer ao usuário atual.
core-system-storage-directory-not-owned = O diretório de armazenamento { $path } deve pertencer ao usuário atual.
core-system-migration-conflict = A migração registrada em { $path } está em conflito com este perfil. Restaurar seus locais originais ou recuperar o perfil incompleto manualmente.
core-system-migration-no-readable-preferences = O perfil legado selecionado não possui preferências legíveis ou backup. Recupere suas configurações antes de iniciar o GitCraft.
core-system-sample-path-not-utf8 = A pasta de dados { $path } tem caracteres que o GitCraft não pode passar para o Git, então o projeto de exemplo não pode ser criado lá.
core-system-formatter-executable = Selecione um formatador executável usando seu caminho absoluto.
core-system-formatter-input-limit = O formatador externo aceita arquivos de até 1 MiB.
core-system-formatter-failed = O formatador externo falhou. { $error }
core-system-formatter-invalid = O formatador retornou texto UTF-8 vazio ou inválido.
core-system-formatter-output-limit = O formatador excedeu o limite de saída.
core-system-duplicate-job = Esta operação Git já está em execução.
