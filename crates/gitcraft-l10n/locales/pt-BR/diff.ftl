diff-unstaged = Não preparados
diff-staged = Preparados
diff-working-folder = Pasta de trabalho
diff-copy-previous-path = Copiar caminho anterior
diff-previous-path = Caminho anterior
diff-copy-current-path = Copiar caminho atual
diff-current-path = O caminho atual
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB

diff-size-bytes =
    { $count ->
        [one] { $count } byte
       *[other] { $count } bytes
    }

diff-cached-locally = Em cache localmente
diff-download-required = Download necessário
diff-git-lfs-status-unavailable = Status do Git LFS indisponível
diff-git-lfs-object = Objeto Git LFS
diff-object = Objeto { $oid }
diff-object-2 = Objeto { $old } → { $oid }
diff-install-or-enable-git-lfs-to = Instale ou ative o Git LFS para recuperar o objeto armazenado.
diff-the-working-file-contains-a-pointer = O arquivo de trabalho contém um ponteiro. Baixe o objeto antes de restaurá-lo.
diff-gitcraft-could-not-verify-this-pointer = O GitCraft não conseguiu verificar este ponteiro contra o arquivo preparado e commitado. Verifique essas versões e quaisquer extensões do Git LFS.
diff-restore-the-working-file-to-replace = Restaure o arquivo de trabalho para substituir seu ponteiro pelo conteúdo em cache.
diff-download-this-revisions-object-to-the = Baixar o objeto desta revisão para o cache local.
diff-the-object-is-available-in-the = O objeto está disponível no cache para esta revisão.
diff-download-object = Baixar objeto
diff-restore-working-file = Restaurar arquivo de trabalho
diff-reveal-working-file = Revelar arquivo de trabalho
diff-file-exceeds-the-preview-limit = O arquivo excede o limite de visualização de { $limit }
diff-binary-file = Arquivo binário
diff-after = Depois
diff-before = Antes
diff-load-preview-up-to-20-mib = Carregar pré-visualização (até 20 MiB)
diff-the-file-no-longer-matches-the = O arquivo não corresponde mais à visualização da codificação. Revise o formato novamente antes de salvar.
diff-encoding = Codificação
diff-keep-current-encoding = Manter codificação atual
diff-utf-8-with-bom = UTF-8 com BOM
diff-line-endings = Quebras de linha
diff-keep-normal-save-behavior = Manter comportamento de salvamento normal
diff-convert-all-to-lf = Converter tudo para LF
diff-convert-all-to-crlf = Converter tudo para CRLF

diff-only-the-line-endings-changed =
    Apenas os finais de linha mudaram. Cada linha é mostrada como inalterada.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF e LF misturados
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF e LF misturados
    }

diff-preview = Pré-Visualização
diff-review-file-format = Formato de arquivo de revisão
diff-file-format-preview-unavailable = Prévia do formato do arquivo indisponível

diff-file-format-summary =
    { $file }

    Decodificador de repositório · { $decoder }
    Novas linhas do editor · { $editor_endings }

    No disco
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } byte
       *[other] { $original_bytes } bytes
    }

    Após salvar
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } byte
       *[other] { $output_bytes } bytes
    }

diff-preview-file-format = Formato de arquivo de visualização
diff-save-reviewed-format = Salvar formato revisado
diff-the-editor-changed-review-the-file = O editor mudou. Revise o formato do arquivo novamente.
diff-saved = { $name } vezes guardado
diff-save-this-file-as-utf-8 = Salvar este arquivo como UTF-8?
diff-the-current-encoding-cannot-represent-every = A codificação atual não pode representar todos os caracteres. O arquivo original não foi alterado. Converter este arquivo para UTF-8 com um marcador de ordem de byte para preservar seu texto?
diff-save-as-utf-8 = Salvar como UTF-8
diff-some-bytes-could-not-be-decoded = Alguns bytes não puderam ser decodificados. Escolha a codificação correta do repositório antes de editar.
diff-back-to-commit-details-esc = Voltar aos detalhes do commit (Esc)
diff-back-to-comparison-esc = Voltar para comparação (Esc)
diff-back-to-working-changes-esc = Voltar para as alterações em trabalho (Esc)
diff-unstage-file = Desfazer preparação do arquivo
diff-stage-file = Preparar arquivo
diff-binary = Binário
diff-previous-change = Mudança anterior
diff-next-change = Próxima mudança
diff-previous-change-shortcut = Mudança anterior ({ $shortcut })
diff-next-change-shortcut = Próxima mudança ({ $shortcut })
diff-diff-view = Vista de Diff
diff-file-view = Vista de arquivo
diff-hunk-view = Visualização por blocos de alterações
diff-inline-view = Visualização em linha
diff-split-view = Aplicativos de Split View
diff-diff-display-settings = Configurações de exibição de Diff
diff-display = Exibição
diff-word-wrap = Quebra de Linha
diff-moved-to-line = Movido para a linha { $line }
diff-moved-from-line = Movido da linha { $line }
diff-collapse-unchanged-lines = Recolher linhas inalteradas

diff-show-hidden-unchanged-lines =
    { $count ->
        [one] Mostrar 1 linha inalterada
       *[other] Mostrar { $count } linhas inalteradas
    }

diff-diff-options = Opções de Diff
diff-whitespace = Espaços em branco
diff-show-all-whitespace-changes = Mostrar todas as alterações de espaço em branco
diff-ignore-whitespace-at-line-ends = Ignorar espaços em branco nos fins de linha
diff-ignore-changes-in-indentation-and-spacing = Ignorar alterações no recuo e espaçamento
diff-ignore-all-whitespace = Ignorar todos os espaços em branco
diff-line-matching = Correspondência de linha
diff-algorithm-git-default = Padrão do Git
diff-algorithm-myers = Myers.
diff-algorithm-minimal = Mínimo
diff-algorithm-patience = Paciência.
diff-algorithm-histogram = Histograma
diff-context-lines = Linhas de contexto
diff-reset-diff-options = Redefinir opções de Diff
diff-preview-the-markdown = Pré-visualizar o Markdown
diff-show-the-markdown-code = Mostrar o código Markdown
diff-find-in-file = Encontrar no arquivo
diff-lfs-locked-by-you = LFS bloqueado por você
diff-another-user = outro usuário
diff-lfs-locked-by = LFS bloqueado por { $owner }
diff-could-not-verify-lfs-lock = Não foi possível verificar o bloqueio LFS
diff-checking-lfs-lock = Verificação do bloqueio LFS…
diff-lfs-read-only = LFS somente leitura
diff-lock-file = Bloquear o arquivo
diff-edit-in-working-directory = Editar no diretório de trabalho
diff-edit-this-file = Editar este arquivo
diff-edit-the-working-folder-copy-of = Editar a cópia da pasta de trabalho deste arquivo
diff-save-changes = Salvar as alterações
diff-save-ctrl-s = Salvar (Ctrl+S)
diff-cancel = Cancelar
diff-review-format = Formato da revisão…
diff-blame = Blame
diff-history = Histórico
diff-open-the-current-file-in-your = Abra o arquivo atual no seu editor configurado
diff-open-working-copy = Abrir Cópia de Trabalho
diff-this-file-does-not-exist-in = Este arquivo não existe no diretório de trabalho.
diff-loading = Carregando…
diff-this-diff-exceeded-the-hunk-limit = Este diff excedeu o limite de pedaços. Mostrando a comparação completa com ações no nível do arquivo.
diff-find-in-modified = Encontrar em Modificado
diff-find-in-original = Encontrar em Original
diff-comparing = Comparando…
diff-loading-diff = Carregando diff…
diff-no-text-changes-to-show = Nenhuma alteração de texto a ser exibida.

diff-show-unchanged-lines-above =
    { $count ->
        [one] Mostrar mais 1 linha inalterada acima
       *[other] Mostrar mais { $count } linhas inalteradas acima
    }

diff-show-unchanged-lines-below =
    { $count ->
        [one] Mostrar mais 1 linha inalterada
       *[other] Mostrar mais { $count } linhas inalteradas
    }

diff-stage-hunk = Preparar bloco

diff-stage-lines =
    { $count ->
        [one] Preparar { $count } Linha
       *[other] Preparar { $count } Linhas
    }

diff-discard-hunk = Descartar o Hunk

diff-discard-lines =
    { $count ->
        [one] Descartar { $count } linha
       *[other] Descartar { $count } linhas
    }

diff-stash-hunk = Guardar bloco no stash
diff-stash-selected-lines = Stash Linhas Selecionadas
diff-unstage-hunk = Remover bloco da área de preparação

diff-unstage-lines =
    { $count ->
        [one] Despreparar { $count } Linha
       *[other] Despreparar { $count } Linhas
    }

diff-stash-lines =
    { $count ->
        [one] Stash { $count } Linha
       *[other] Stash { $count } Linhas
    }

diff-select-all-changes-in-hunk = Selecionar todas as alterações em Hunk
diff-clear-line-selection = Limpar a seleção de linha

diff-copy-lines =
    { $count ->
        [one] Copiar { $count } linha
       *[other] Copiar { $count } linhas
    }

diff-copy-hunk = Copiar bloco
diff-revert-hunk-in-working-tree = Reverter Hunk na Árvore de Trabalho

diff-revert-lines-in-working-tree =
    { $count ->
        [one] Reverter { $count } Linha na Árvore de Trabalho
       *[other] Reverter { $count } Linhas na Árvore de Trabalho
    }

diff-apply-the-inverse-of-this-hunk = Aplica o inverso deste pedaço ao seu diretório de trabalho

diff-discard-lines-confirm =
    { $count ->
        [one] Descartar { $count } linha?
       *[other] Descartar { $count } linhas?
    }

diff-discard-this-hunk = Descartar este hunk?
diff-discard = Descartar
diff-these-changes-are-removed-from-the = Estas alterações foram removidas da pasta de trabalho. Você pode restaurá-las com Desfazer.

diff-fold-line =
    { $action ->
        [unfold] Desdobrar linha { $line }
       *[fold] Dobre a linha { $line }
    }

diff-go-to-sticky-line = Ir para a linha { $line }
diff-fold-all = Dobrar tudo
diff-unfold-all = Desdobrar tudo
diff-side-by-side = Lado a lado
diff-swipe = Deslizar
diff-onion-skin = Papel cebola
diff-difference = Diferença
diff-image-view = Imagem
diff-swipe-position = Posição de deslizamento
diff-swipe-how-to = Arraste para mover o divisor, segure Shift e arraste para deslocar, ou focalize-o e use as teclas de seta.
diff-needs-both-versions = Precisa das duas versões
diff-fit = Ajustar
diff-actual-size = Tamanho real
diff-show-one-image-pixel-per-screen = Mostrar um pixel de imagem por pixel de tela
diff-linked-zoom = Zoom vinculado
diff-after-opacity = Após a opacidade
diff-drag-to-pan-both-images = Arraste para deslocar ambas as imagens
diff-drag-to-pan = Arraste para deslocar
diff-image-sensitivity = Sensibilidade
diff-image-sensitivity-tip = O quanto um pixel precisa ser diferente para ser considerado alterado. Quanto menor, mais estrito.
diff-comparing-images = Comparando imagens…
diff-image-pixels-changed =
    { $count ->
        [one] { $count } pixel alterado ({ $percent }%)
        [many] { $count } pixels alterados ({ $percent }%)
       *[other] { $count } pixels alterados ({ $percent }%)
    }
diff-images-identical = As imagens são idênticas.
diff-image-different-sizes = As imagens têm tamanhos diferentes; as áreas fora da sobreposição são consideradas alteradas.
diff-image-compared-reduced = Comparadas em tamanho reduzido.
diff-could-not-compare-images = Não foi possível comparar estas imagens: { $error }
diff-image-too-large = { $width } × { $height } pixels são grandes demais para renderizar
diff-no-image = Sem imagem
diff-loading-image = Carregando imagem...…
diff-could-not-preview-this-image = Não foi possível visualizar esta imagem
diff-json-syntax-error = Erro de sintaxe JSON. { $error }
diff-synchronize-scrolling = Sincronizar rolagem
diff-resize-comparison-panes = Redimensionar painéis de comparação
diff-original = Original
diff-modified = Modificado
diff-cursor-undo = Desfazer cursor
diff-cursor-redo = Cursor Refazer
diff-copy-with-syntax-highlighting = Copiar com realce de sintaxe
diff-previous = Anterior
diff-previous-match-shift-enter = Correspondência anterior (Shift+Enter)
diff-next = Próximo
diff-next-match-enter = Próximo jogo (Enter)
diff-match-case = Diferenciar maiúsculas de minúsculas
diff-word = Palavra
diff-match-whole-word = Combinar palavra inteira
diff-use-regular-expression = Use a expressão regular
diff-invalid-regular-expression = Expressão regular inválida
diff-no-matches = Nenhuma correspondência
diff-close-find = Fechar a pesquisa
diff-go-to-line-hint = Linha (1–{ $lines }) ou linha:coluna
diff-enter-a-line-from-1-to = Digite uma linha de 1 a { $lines }
diff-close-go-to-line = Fechar Ir para Line
diff-open-a-text-file-to-go-to = Abrir um arquivo de texto para ir para uma linha
diff-replace = Substituir
diff-show-replacement-controls = Mostrar controles de substituição
diff-replace-with = Substituir por
diff-replace-match = Substituir a correspondência
diff-replace-all = Substituir tudo
diff-the-result-would-be-larger-than = O resultado seria maior que 8 MiB, então nada foi substituído.
diff-copy = Copiar
diff-select-all = Selecionar tudo
diff-diff-overview = Visão geral do Diff
diff-minimap = Minimapa
diff-minimap-status = À esquerda, marcações verdes indicam adições, marcações azuis indicam edições e marcações vermelhas indicam exclusões. As duas faixas à direita mostram as alterações preparadas primeiro e as alterações não preparadas em segundo.
diff-gutter-staged = Alteração preparada. Clique com o botão direito para despreparar seu hunk.
diff-gutter-unstaged = Alteração não preparada. Clique com o botão direito para ações no hunk.
diff-gutter-hunk = Trecho { $number }
diff-more-unicode-characters-in-this-file = Mais caracteres Unicode neste arquivo. Mostrando as primeiras 1.000 correspondências.
diff-invisible-unicode-character-u = Caractere Unicode invisível U+{ $code }
diff-unicode-character-u-resembles = Unicode caractere U+{ $code } se assemelha a { $other }
diff-unicode-character-u-resembles-u = O caractere Unicode U+{ $code } se assemelha a U+{ $other }
diff-outline = Esboço
diff-filter-symbols = Filtros de declarações e cabeçalhos
diff-outline-empty = Nenhuma declaração ou cabeçalho correspondente.
diff-outline-limit = Mostrando resultados das primeiras { $count } entradas.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = Todas as linhas
diff-search-deletions = Linhas removidas
diff-search-additions = Linhas adicionadas
diff-search-context = Linhas inalteradas
diff-inline-blame = Autoria por linha
diff-inline-blame-paused = Blame inline está pausado enquanto este arquivo tem edições não salvas.
diff-inline-blame-stale = Blame não corresponde mais a este arquivo. Atualize o diff para tentar novamente.
diff-json-compare = Comparar valores JSON
diff-json-invalid = Ambas as versões devem conter JSON válido. Use o diff de texto para revisar essas alterações.
diff-json-same = Os valores JSON analisados correspondem. Verifique o diff do texto para chaves duplicadas e diferenças na precisão dos números.
diff-json-shortened = ... Abra o diff do texto para revisar as alterações restantes.

diff-json-result =
    Cada caminho mostra o valor anterior (-) e o novo valor (+). Arrays usam posição. Chaves duplicadas usam o último valor.

    { $changes }

diff-external-update = O arquivo foi alterado fora do GitCraft ou não pôde ser verificado. Verifique a versão do disco antes de salvar.
diff-copy-unsaved = Copiar texto não salvo
diff-reload-working = Recarregar a partir do disco
diff-format-buffer = Formatar com ferramenta externa
diff-formatter-error = A formatação falhou
diff-formatter-unchanged = O formatador retornava o mesmo texto.
diff-formatter-title = Pré-visualizar texto formatado
diff-formatter-review = Revise o texto formatado. Aplicar o texto formatada altera o rascunho. Salve separadamente para gravar o arquivo.
diff-formatter-apply = Aplicar para Draft
diff-formatter-final-newline = final newline presente
diff-formatter-no-final-newline = sem nova linha final
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = Terminações de linhas atuais: { $details }
diff-formatter-endings-after = Terminações de linha formatadas: { $details }
diff-ignore-blank-lines = Ignorar alterações em linhas em branco
diff-character-marks = Realce caracteres alterados dentro de palavras
diff-recovery-found = O GitCraft encontrou um rascunho não salvo para este arquivo. Restaurar deixa o arquivo no disco inalterado.
diff-recovery-restore = Restaurar o rascunho
diff-recovery-remove = Excluir rascunho salvo
diff-recovery-unavailable = O backup do rascunho não está disponível. Outra janela pode estar editando este arquivo ou talvez não tenha sido possível gravar o backup.
diff-recovery-conflict = O arquivo no disco foi alterado. Copie o texto abaixo antes de fechar este rascunho.O GitCraft manterá a versão no disco.
diff-recovery-loading = Verificando se há um rascunho não salvo…
diff-recovery-cleanup = O GitCraft não conseguiu remover o backup. Reabra o arquivo para revisar o rascunho salvo ou tente excluir novamente.
diff-recovery-retry = Tentar Backup do Rascunho
diff-structure-title = Mudanças estruturais em { $file }
diff-structure-limit = Compare arquivos de até 1 MiB por versão.
diff-compare-toml = Compare valores TOML
diff-compare-json-lines = Comparar JSON Lines
diff-compare-blocks = Comparar Declarações
diff-json-lines-invalid = Cada linha em ambos os arquivos deve conter um valor JSON.

diff-json-lines-result =
    O primeiro número de caminho é o índice do registro, começando em zero. Os valores anteriores usam - e os novos valores usam +. Chaves duplicadas usam o último valor.

    { $changes }

diff-toml-limit = Existem muitas entradas TOML ou seus caminhos são muito longos. Use o diff de texto em vez disso.
diff-toml-invalid = Ambas as versões devem conter TOML válido.
diff-toml-same = Os valores TOML analisados correspondem. Comentários e ordem de chaves são ignorados.

diff-toml-result =
    Cada caminho mostra o valor anterior (-) e o novo valor (+). Índices de matriz começam em zero.

    { $changes }

diff-structure-source-limit = Compare até 20000 linhas por versão com no máximo 2000 bytes por linha.
diff-structure-no-blocks = Nenhum bloco nomeado foi reconhecido. Verifique o diff de texto.
diff-structure-order = A ordem das declarações foi alterada.
diff-structure-other = Texto ou layout fora dos blocos reconhecidos alterados.
diff-structure-same-blocks = As declarações reconhecidas correspondem. Verifique o texto diff para detalhes.

diff-structure-blocks =
    Intervalos de linhas anteriores (-) e novos (+) das declarações alteradas. Este resumo reconhece blocos nomeados com uma chave de abertura na linha da declaração.

    { $changes }

diff-hunk-only-line-endings =
    Apenas os finais de linha mudaram.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF e LF misturados
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF e LF misturados
    }
