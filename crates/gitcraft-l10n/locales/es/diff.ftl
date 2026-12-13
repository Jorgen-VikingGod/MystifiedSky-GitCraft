# Spanish. A message missing here shows in English. See docs/TRANSLATING.md.

diff-unstaged = Sin preparar
diff-staged = Preparado
diff-working-folder = Carpeta de trabajo
diff-copy-previous-path = Copiar la ruta anterior
diff-previous-path = Ruta anterior
diff-copy-current-path = Copiar la ruta actual
diff-current-path = Ruta actual
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB
diff-size-bytes =
    { $count ->
        [one] { $count } byte
       *[other] { $count } bytes
    }
diff-cached-locally = En la caché local
diff-download-required = Hay que descargarlo
diff-git-lfs-status-unavailable = Estado de Git LFS no disponible
diff-git-lfs-object = Objeto de Git LFS
diff-object = Objeto { $oid }
diff-object-2 = Objeto { $old } → { $oid }
diff-install-or-enable-git-lfs-to = Instala o activa Git LFS para recuperar el objeto almacenado.
diff-the-working-file-contains-a-pointer = El archivo de trabajo contiene un puntero. Descarga el objeto antes de restaurarlo.
diff-gitcraft-could-not-verify-this-pointer = GitCraft no pudo verificar este puntero con el archivo preparado y el confirmado. Revisa esas versiones y las extensiones de Git LFS.
diff-restore-the-working-file-to-replace = Restaura el archivo de trabajo para reemplazar su puntero por el contenido en caché.
diff-download-this-revisions-object-to-the = Descarga el objeto de esta revisión en la caché local.
diff-the-object-is-available-in-the = El objeto está disponible en la caché para esta revisión.
diff-download-object = Descargar objeto
diff-restore-working-file = Restaurar archivo de trabajo
diff-reveal-working-file = Mostrar el archivo de trabajo
diff-file-exceeds-the-preview-limit = El archivo supera el límite de vista previa de { $limit }
diff-binary-file = Archivo binario
diff-after = Después
diff-before = Antes
diff-load-preview-up-to-20-mib = Cargar vista previa (hasta 20 MiB)
diff-the-file-no-longer-matches-the = El archivo ya no coincide con la vista previa de la codificación. Vuelve a revisar el formato antes de guardar.
diff-encoding = Codificación
diff-keep-current-encoding = Mantener la codificación actual
diff-utf-8-with-bom = UTF-8 con BOM
diff-line-endings = Finales de línea
diff-keep-normal-save-behavior = Guardar como siempre
diff-convert-all-to-lf = Convertir todo a LF
diff-convert-all-to-crlf = Convertir todo a CRLF
# $old and $new are crlf, lf or mixed: the line breaks before and after.
diff-only-the-line-endings-changed =
    Solo cambiaron los finales de línea, de { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF y LF mezclados
    } a { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF y LF mezclados
    }. Todas las líneas se muestran sin cambios.
diff-preview = Vista previa
diff-review-file-format = Revisar el formato del archivo
diff-file-format-preview-unavailable = Vista previa del formato del archivo no disponible
diff-file-format-summary =
    { $file }

    Decodificador del repositorio · { $decoder }
    Líneas nuevas del editor · { $editor_endings }

    En el disco
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } byte
       *[other] { $original_bytes } bytes
    }

    Después de guardar
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } byte
       *[other] { $output_bytes } bytes
    }
diff-preview-file-format = Previsualizar el formato del archivo
diff-save-reviewed-format = Guardar con el formato revisado
diff-the-editor-changed-review-the-file = El editor cambió. Vuelve a revisar el formato del archivo.
diff-saved = { $name } guardado
diff-save-this-file-as-utf-8 = ¿Guardar este archivo como UTF-8?
diff-the-current-encoding-cannot-represent-every = La codificación actual no puede representar todos los caracteres. El archivo original no ha cambiado. ¿Convertir este archivo a UTF-8 con marca de orden de bytes para conservar tu texto?
diff-save-as-utf-8 = Guardar como UTF-8
diff-some-bytes-could-not-be-decoded = Algunos bytes no se pudieron decodificar. Elige la codificación correcta del repositorio antes de editar.
diff-back-to-commit-details-esc = Volver a los detalles del commit (Esc)
diff-back-to-comparison-esc = Volver a la comparación (Esc)
diff-back-to-working-changes-esc = Volver a los cambios de trabajo (Esc)
diff-unstage-file = Retirar archivo
diff-stage-file = Preparar archivo
diff-binary = Binario
diff-previous-change = Cambio anterior
diff-next-change = Cambio siguiente
diff-previous-change-shortcut = Cambio anterior ({ $shortcut })
diff-next-change-shortcut = Cambio siguiente ({ $shortcut })
diff-diff-view = Vista de diff
diff-file-view = Vista de archivo
diff-hunk-view = Vista por fragmentos
diff-inline-view = Vista en línea
diff-split-view = Vista dividida
diff-diff-display-settings = Opciones de visualización del diff
diff-display = Visualización
diff-word-wrap = Ajuste de línea
diff-moved-to-line = Movido a la línea { $line }
diff-moved-from-line = Movido desde la línea { $line }
diff-collapse-unchanged-lines = Contraer las líneas sin cambios
diff-show-hidden-unchanged-lines =
    { $count ->
        [one] Mostrar 1 línea sin cambios
       *[other] Mostrar { $count } líneas sin cambios
    }
diff-diff-options = Opciones del diff
diff-whitespace = Espacios en blanco
diff-show-all-whitespace-changes = Mostrar todos los cambios de espacios
diff-ignore-whitespace-at-line-ends = Ignorar espacios al final de las líneas
diff-ignore-changes-in-indentation-and-spacing = Ignorar cambios de sangría y espaciado
diff-ignore-all-whitespace = Ignorar todos los espacios
diff-line-matching = Correspondencia de líneas
diff-algorithm-git-default = Predeterminado de Git
diff-algorithm-myers = Myers
diff-algorithm-minimal = Mínimo
diff-algorithm-patience = Patience
diff-algorithm-histogram = Histogram
diff-context-lines = Líneas de contexto
diff-reset-diff-options = Restablecer opciones del diff
diff-preview-the-markdown = Previsualizar el Markdown
diff-show-the-markdown-code = Mostrar el código Markdown
diff-find-in-file = Buscar en el archivo
diff-lfs-locked-by-you = Bloqueado en LFS por ti
diff-another-user = otro usuario
diff-lfs-locked-by = Bloqueado en LFS por { $owner }
diff-could-not-verify-lfs-lock = No se pudo verificar el bloqueo de LFS
diff-checking-lfs-lock = Comprobando el bloqueo de LFS…
diff-lfs-read-only = LFS de solo lectura
diff-lock-file = Bloquear archivo
diff-edit-in-working-directory = Editar en el directorio de trabajo
diff-edit-this-file = Editar este archivo
diff-edit-the-working-folder-copy-of = Editar la copia de este archivo en la carpeta de trabajo
diff-save-changes = Guardar cambios
diff-save-ctrl-s = Guardar (Ctrl+S)
diff-cancel = Cancelar
diff-review-format = Revisar formato…
diff-blame = Autoría
diff-history = Historial
diff-open-the-current-file-in-your = Abrir el archivo actual en el editor configurado
diff-open-working-copy = Abrir la copia de trabajo
diff-this-file-does-not-exist-in = Este archivo no existe en el directorio de trabajo.
diff-loading = Cargando…
diff-this-diff-exceeded-the-hunk-limit = Este diff superó el límite de fragmentos. Se muestra la comparación completa con acciones sobre el archivo entero.
diff-find-in-modified = Buscar en el modificado
diff-find-in-original = Buscar en el original
diff-comparing = Comparando…
diff-loading-diff = Cargando diff…
diff-no-text-changes-to-show = No hay cambios de texto que mostrar.
diff-show-unchanged-lines-above =
    { $count ->
        [one] Mostrar 1 línea más sin cambios arriba
       *[other] Mostrar { $count } líneas más sin cambios arriba
    }
diff-show-unchanged-lines-below =
    { $count ->
        [one] Mostrar 1 línea más sin cambios
       *[other] Mostrar { $count } líneas más sin cambios
    }
diff-stage-hunk = Preparar fragmento
diff-stage-lines =
    { $count ->
        [one] Preparar { $count } línea
       *[other] Preparar { $count } líneas
    }
diff-discard-hunk = Descartar fragmento
diff-discard-lines =
    { $count ->
        [one] Descartar { $count } línea
       *[other] Descartar { $count } líneas
    }
diff-stash-hunk = Guardar fragmento en un stash
diff-stash-selected-lines = Guardar las líneas seleccionadas en un stash
diff-unstage-hunk = Retirar fragmento
diff-unstage-lines =
    { $count ->
        [one] Retirar { $count } línea
       *[other] Retirar { $count } líneas
    }
diff-stash-lines =
    { $count ->
        [one] Guardar { $count } línea en un stash
       *[other] Guardar { $count } líneas en un stash
    }
diff-select-all-changes-in-hunk = Seleccionar todos los cambios del fragmento
diff-clear-line-selection = Borrar la selección de líneas
diff-copy-lines =
    { $count ->
        [one] Copiar { $count } línea
       *[other] Copiar { $count } líneas
    }
diff-copy-hunk = Copiar fragmento
diff-revert-hunk-in-working-tree = Revertir fragmento en el árbol de trabajo
diff-revert-lines-in-working-tree =
    { $count ->
        [one] Revertir { $count } línea en el árbol de trabajo
       *[other] Revertir { $count } líneas en el árbol de trabajo
    }
diff-apply-the-inverse-of-this-hunk = Aplicar el inverso de este fragmento a tu directorio de trabajo
diff-discard-lines-confirm =
    { $count ->
        [one] ¿Descartar { $count } línea?
       *[other] ¿Descartar { $count } líneas?
    }
diff-discard-this-hunk = ¿Descartar este fragmento?
diff-discard = Descartar
diff-these-changes-are-removed-from-the = Estos cambios se quitan de la carpeta de trabajo. Puedes recuperarlos con Deshacer.
diff-fold-line =
    { $action ->
        [unfold] Desplegar la línea { $line }
       *[fold] Plegar la línea { $line }
    }
# What a screen reader says for a sticky line at the top of the file editor. $line is its line number.
diff-go-to-sticky-line = Ir a la línea { $line }
diff-fold-all = Plegar todo
diff-unfold-all = Desplegar todo
diff-overlay = Superpuesto
diff-side-by-side = En paralelo
diff-fit = Ajustar
diff-actual-size = Tamaño real
diff-show-one-image-pixel-per-screen = Mostrar un píxel de la imagen por cada píxel de la pantalla
diff-linked-zoom = Zoom vinculado
diff-after-opacity = Opacidad de después
diff-drag-to-pan-both-images = Arrastra para desplazar ambas imágenes
diff-no-image = Sin imagen
diff-loading-image = Cargando imagen…
diff-could-not-preview-this-image = No se pudo previsualizar esta imagen
diff-json-syntax-error = Error de sintaxis JSON. { $error }
diff-synchronize-scrolling = Sincronizar el desplazamiento
diff-resize-comparison-panes = Cambiar el tamaño de los paneles de comparación
diff-original = Original
diff-modified = Modificado
diff-cursor-undo = Deshacer cursor
diff-cursor-redo = Rehacer cursor
diff-copy-with-syntax-highlighting = Copiar con resaltado de sintaxis
diff-previous = Anterior
diff-previous-match-shift-enter = Coincidencia anterior (Shift+Enter)
diff-next = Siguiente
diff-next-match-enter = Coincidencia siguiente (Enter)
diff-match-case = Coincidir mayúsculas y minúsculas
diff-word = Palabra
diff-match-whole-word = Solo palabras completas
diff-use-regular-expression = Usar expresión regular
diff-invalid-regular-expression = Expresión regular no válida
diff-no-matches = Sin coincidencias
diff-close-find = Cerrar la búsqueda
diff-go-to-line-hint = Línea (1–{ $lines }) o línea:columna
diff-enter-a-line-from-1-to = Escribe una línea del 1 al { $lines }
diff-close-go-to-line = Cerrar Ir a la línea
diff-open-a-text-file-to-go-to = Abre un archivo de texto para ir a una línea
diff-replace = Reemplazar
diff-show-replacement-controls = Mostrar los controles de reemplazo
diff-replace-with = Reemplazar por
diff-replace-match = Reemplazar coincidencia
diff-replace-all = Reemplazar todo
diff-the-result-would-be-larger-than = El resultado ocuparía más de 8 MiB, así que no se reemplazó nada.
diff-copy = Copiar
diff-select-all = Seleccionar todo
diff-diff-overview = Resumen del diff
diff-minimap = Minimapa
diff-more-unicode-characters-in-this-file = Hay más caracteres Unicode en este archivo. Se muestran las primeras 1000 coincidencias.
diff-invisible-unicode-character-u = Carácter Unicode invisible U+{ $code }
diff-unicode-character-u-resembles = El carácter Unicode U+{ $code } se parece a { $other }
diff-unicode-character-u-resembles-u = El carácter Unicode U+{ $code } se parece a U+{ $other }
