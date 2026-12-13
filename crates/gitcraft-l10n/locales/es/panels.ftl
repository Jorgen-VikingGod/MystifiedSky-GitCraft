# Spanish. A message missing here shows in English. See docs/TRANSLATING.md.

panels-ai-notes = Notas de la IA ({ $count })

panels-local-branches = Ramas locales
panels-remotes = Remotos
panels-worktrees = Worktrees
panels-stashes = Stashes
panels-patches = Parches
panels-pull-requests = Pull requests
panels-issues = Incidencias
panels-teams-and-conflict-prevention = Equipos y prevención de conflictos
panels-tags = Etiquetas
panels-submodules = Submódulos
panels-sidebar-sections = Secciones del panel lateral
panels-choose-which-sections-appear-and-set = Elige qué secciones aparecen y en qué orden. Los avisos activos pueden volver a mostrar una sección.
panels-move-section =
    { $direction ->
        [up] Subir { $section }
       *[down] Bajar { $section }
    }
panels-reset-to-default = Restablecer
panels-done = Hecho
panels-collapse-panel-ctrl-j = Contraer panel (Ctrl+J)
panels-agents = Agentes
panels-list = Lista
panels-loading = Cargando…
panels-viewing = Viendo
panels-customize-sidebar-sections = Personalizar las secciones del panel lateral
panels-filter-ctrl-alt-f = Filtrar (Ctrl + Alt + f)
panels-clean-up-local-branches = Limpiar ramas locales
panels-local-heading = LOCAL
panels-add-a-remote = Añadir un remoto
panels-remote-heading = REMOTO
panels-fetch = Obtener { $remote }
panels-remote-details-for = Detalles del remoto { $remote }
panels-open-remote = Abrir remoto: { $remote }
panels-hide-all-remote-branches = Ocultar todas las ramas de { $remote }
panels-show-all-remote-branches = Mostrar todas las ramas de { $remote }
panels-remove = Eliminar { $remote }
panels-add-a-new-worktree = Añadir un worktree nuevo
panels-worktrees-heading = WORKTREES
panels-main-worktree = worktree principal
panels-open-worktree = Abrir worktree
panels-lock-worktree = Bloquear worktree
panels-unlock-worktree = Desbloquear worktree
panels-remove-worktree = Eliminar worktree
panels-remove-worktree-and-delete-branch = Eliminar el worktree y borrar la rama…
panels-gitflow-settings = Configuración de Gitflow
panels-start-feature = Iniciar funcionalidad
panels-start-hotfix = Iniciar corrección urgente
panels-start-release = Iniciar release
panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] Haz clic derecho para terminar esta funcionalidad
        [release] Haz clic derecho para terminar esta release
       *[hotfix] Haz clic derecho para terminar esta corrección urgente
    }
panels-finish = Terminar { $branch }
panels-stop-tracking = Dejar de seguir { $pattern }
panels-another-user = Otro usuario
panels-you = Tú
panels-locked-by = Bloqueado por { $owner }
panels-unlock = Desbloquear { $file }
panels-force-unlock = Forzar desbloqueo
panels-force-unlock-2 = Forzar desbloqueo
panels-force-unlock-this-file = ¿Forzar el desbloqueo de este archivo?
panels-remove-the-git-lfs-lock-on = ¿Quitar el bloqueo de Git LFS de { $file }?
panels-could-not-verify-git-lfs-locks = No se pudieron verificar los bloqueos de Git LFS.
panels-no-patterns-tracked-yet-right-click = Todavía no se sigue ningún patrón. Haz clic derecho en un archivo para seguir su tipo con LFS.
panels-stashes-heading = STASHES
panels-patches-heading = PARCHES
panels-save-uncommitted-changes-as-a-patch = Guardar los cambios sin confirmar como parche…
panels-apply-a-patch-file = Aplicar un archivo de parche…
panels-share-a-private-patch = Compartir un parche privado…
panels-teams-heading = EQUIPOS
panels-checking-for-conflicts = Buscando conflictos…
panels-conflict-prevention-is-off-for-this = La prevención de conflictos está desactivada en este repositorio.
panels-merge-target = Destino de fusión  { $target }
panels-last-checked = Última comprobación  { $time }
panels-no-conflicts-in-the-committed-changes = No hay conflictos en los cambios confirmados.
panels-potential-conflicts-in-committed-changes-pick = Posibles conflictos en los cambios confirmados. Elige un archivo para comparar ambas puntas.
panels-compare = Comparar
panels-compare-with = Comparar { $file } con { $target }
panels-compare-2 = Comparar { $file }
panels-tags-heading = ETIQUETAS
panels-add-submodule = Añadir submódulo
panels-submodules-heading = SUBMÓDULOS
panels-this-submodule-is-in-sync-with = Este submódulo está sincronizado con tu repositorio.
panels-this-submodule-is-out-of-sync = Este submódulo no está sincronizado con tu repositorio.
panels-your-submodule-directory-has-not-been = El directorio de tu submódulo no se ha inicializado.
panels-this-submodule-has-a-conflict = Este submódulo tiene un conflicto.
panels-inspect-submodule = Inspeccionar submódulo
panels-open-submodule = Abrir submódulo: { $path }
panels-initialize = Inicializar { $path }
panels-update = Actualizar { $path }
panels-delete-this-submodule = Eliminar este submódulo
panels-remove-2 = Eliminar
panels-remove-local-changes-must-be-committed = ¿Eliminar { $path }? Antes hay que confirmar, guardar en un stash o copiar los cambios locales.
panels-remove-this-submodule = ¿Eliminar este submódulo?
panels-upstream-gone = upstream eliminado
panels-hide-in-the-graph = Ocultar en el gráfico
panels-show-in-the-graph = Mostrar en el gráfico
panels-the-upstream-branch-no-longer-exists = La rama upstream { $upstream } ya no existe localmente. Obtén con poda o establece un upstream nuevo.
panels-checked-out = Actual
panels-double-click-to-open-its-worktree = Haz doble clic para abrir su worktree
panels-double-click-to-check-out-and = Haz doble clic para cambiar a la rama local y hacer avance rápido si va por detrás
panels-double-click-to-checkout = Haz doble clic para cambiar a ella
panels-hide-all =
    { $what ->
        [local] Ocultar todas las ramas locales
        [remote] Ocultar todos los remotos
       *[tag] Ocultar todas las etiquetas
    }
panels-show-all =
    { $what ->
        [local] Mostrar todas las ramas locales
        [remote] Mostrar todos los remotos
       *[tag] Mostrar todas las etiquetas
    }
panels-local = Local
panels-remote = Remoto
panels-pull-requests-2 = Pull requests
panels-teams = Equipos
panels-expand-panel-ctrl-j = Expandir panel (Ctrl+J)
panels-focus-section = Ir a la sección { $section }
panels-restore-sidebar-sections = Restaurar las secciones del panel lateral

panels-no-matching-files = No hay archivos que coincidan.
panels-this-folder-is-empty = Esta carpeta está vacía.
panels-loading-files = Cargando archivos…
panels-all-changes = Todos los cambios
panels-tracked-changes-only = Solo cambios con seguimiento
panels-keep-staged-changes = Conservar los cambios preparados
panels-untracked-files-only = Solo archivos sin seguimiento
panels-include-staged-unstaged-and-untracked-files = Incluye los archivos preparados, sin preparar y sin seguimiento.
panels-new-untracked-files-stay-in-the = Los archivos nuevos sin seguimiento se quedan en la carpeta de trabajo.
panels-stash-changes-and-new-files-while = Guarda en un stash los cambios y los archivos nuevos y deja en su sitio los cambios preparados.
panels-leave-tracked-edits-and-the-index = Deja en su sitio las ediciones con seguimiento y el índice.
panels-a-file-with-staged-and-unstaged =
    { "" }
    Un archivo con cambios preparados y sin preparar aparece en ambos recuentos.
panels-discard-summary =
    { $count ->
        [one] { $count } archivo afectado
       *[other] { $count } archivos afectados
    }

    Preparados  { $staged }
    Sin preparar  { $unstaged }
    Sin seguimiento  { $untracked }{ $overlap }

    Usa Deshacer o la copia de seguridad de descartes de Acciones para recuperar los archivos.
panels-resolve-the-files-to-keep-the = Resuelve los archivos para conservar los cambios vueltos a aplicar.
panels-stash-pop-stopped-on-conflicts = La recuperación del stash se detuvo por conflictos
panels-stash-apply-stopped-on-conflicts = La aplicación del stash se detuvo por conflictos
panels-resolve-the-files-on-the-new = Resuelve los archivos en la rama nueva.
panels-stash-branch-stopped-on-conflicts = La rama del stash se detuvo por conflictos
panels-pull-completed-with-autostash-conflicts = Traer terminó con conflictos del autostash
panels-the-upstream-changes-are-on-the = Los cambios del upstream ya están en la rama. Resuelve los cambios locales que Git volvió a aplicar.
panels-other-conflicts-remain = Quedan otros conflictos
panels-stash-conflicts-resolved = Conflictos del stash resueltos
panels-recovery-summary =
    { $scope ->
        [stash] Rutas del stash · sin resolver: { $unresolved } · preparadas: { $staged } · sin preparar: { $unstaged }
       *[conflict] Rutas en conflicto · sin resolver: { $unresolved } · preparadas: { $staged } · sin preparar: { $unstaged }
    }
panels-retained-stash = Stash conservado · { $sha } · { $message }
panels-check-stashes-for-the-copy-git = Busca en Stashes la copia que guardó Git después del conflicto.
panels-the-original-stash-is-absent-from = El stash original no está en la lista actual de stashes.
panels-review-resolved-stash-paths =
    { $count ->
        [one] Revisa { $count } ruta resuelta y cualquier otro cambio vuelto a aplicar antes de confirmar o eliminar el stash.
       *[other] Revisa { $count } rutas resueltas y cualquier otro cambio vuelto a aplicar antes de confirmar o eliminar el stash.
    }
panels-review-stash = Revisar stash
panels-dismiss = Descartar
panels-partially-staged = Preparado en parte
panels-partially-staged-2 = { $path } (preparado en parte)
panels-partially-staged-this-file-has-staged =
    { "" }
    Preparado en parte · Este archivo tiene cambios preparados y sin preparar.
panels-collapse-all = Contraer todo
panels-expand-all = Expandir todo
panels-file-changes-in-working-directory =
    { $count ->
        [one] { $count } cambio de archivo en el directorio de trabajo
       *[other] { $count } cambios de archivos en el directorio de trabajo
    }
panels-view-changes = Ver cambios
panels-back-to-history = Volver al historial
panels-move-to-bottom = Mover abajo
panels-move-to-right = Mover a la derecha
panels-recompose-with-ai = Recomponer con IA
panels-sorted-by-path-click-to-sort = Ordenado por ruta (haz clic para ordenar por estado)
panels-sorted-by-status-click-to-sort = Ordenado por estado (haz clic para ordenar por ruta)
panels-path = Ruta
panels-tree = Árbol
panels-resolve-the-conflicts-or-abort-the = Resuelve los conflictos o cancela la operación antes de descartar cambios.
panels-checking-discard = Comprobando los cambios que se descartarán…
panels-review-discard = Revisar el descarte
panels-discard-all = Descartar todo
panels-discard-all-changes = ¿Descartar todos los cambios?
panels-cannot-preview-discard = No se puede previsualizar el descarte
panels-check-again = Volver a comprobar
panels-close = Cerrar
panels-pulled-branch = Rama traída
panels-stashed-local-changes = Cambios locales en el stash
panels-current-changes = Cambios actuales
panels-stashed-changes = Cambios del stash
panels-discard-all-changes-2 = Descartar todos los cambios
panels-file-changes-on-branch =
    { $count ->
        [one] { $count } cambio de archivo en
       *[other] { $count } cambios de archivos en
    }
panels-compose-commits-with-ai = Componer commits con IA
panels-conflicts-in-progress = Conflictos en curso
panels-file-conflicts-were-found =
    { $count ->
        [one] Se encontró un conflicto en un archivo
       *[other] Se encontraron conflictos en { $count } archivos
    }
panels-conflicted-files = Archivos en conflicto ({ $count })
panels-mark-all-resolved = Marcar todo como resuelto
panels-current = Actual
panels-incoming = Entrante
panels-take-current = Tomar el actual ({ $branch })
panels-take-incoming = Tomar el entrante ({ $branch })
panels-open-in-the-merge-tool = Abrir en la herramienta de fusión
panels-mark-resolved = Marcar como resuelto
panels-filter-changed-files = Filtrar los archivos modificados
panels-clear = Limpiar
panels-files-shown-of-total = { $label } ({ $shown } de { $total })
panels-unstaged-files = Archivos sin preparar
panels-stage-all-including-hidden = Preparar todos los cambios, incluidos los archivos que oculta el filtro
panels-stage-all = Preparar todo
panels-stage-all-changes = Preparar todos los cambios
panels-no-unstaged-changes = No hay cambios sin preparar
panels-no-unstaged-files-match-the-filter = Ningún archivo sin preparar coincide con el filtro
panels-working-directory-clean = Directorio de trabajo limpio
panels-stage-file = Preparar archivo
panels-staged-files = Archivos preparados
panels-unstage-all-including-hidden = Retirar todos los cambios, incluidos los archivos que oculta el filtro
panels-unstage-all = Retirar todo
panels-unstage-all-changes = Retirar todos los cambios
panels-unstage-file = Retirar archivo
panels-no-staged-files-match-the-filter = Ningún archivo preparado coincide con el filtro
panels-commit = Commit
panels-patch = Parche
panels-stash = Stash
panels-amend-previous-commit-option = Enmendar el commit anterior
panels-generate-a-commit-message-with-ai = Generar un mensaje de commit con IA
panels-review-ai-context = Revisar el contexto de IA…
panels-could-not-generate-a-commit-message = No se pudo generar un mensaje de commit. { $error }
panels-copy-error = Copiar error
panels-ai-settings = Configuración de IA
panels-share-your-uncommitted-changes-as-a = Comparte tus cambios sin confirmar como archivo .patch, sin enviar ninguna rama. Los archivos sin seguimiento se deben preparar antes. Cualquiera puede aplicarlo con GitCraft o con git apply.
panels-stash-title = Título del stash
panels-name-the-stash-with-ai = Poner nombre al stash con IA
panels-commit-options = Opciones del commit
panels-compose-with-ai = Componer con IA
panels-split-your-changes-into-focused-commits = Dividir tus cambios en commits concretos con IA
panels-explain-the-working-changes-with-ai = Explicar los cambios de trabajo con IA
panels-unavailable = No disponible
panels-git-default-key = Clave predeterminada de Git
panels-off = Desactivada
panels-author = Autor · { $author }
panels-this-amend-keeps-as-the-author = Esta enmienda mantiene a { $author } como autor.
panels-signing = Firma · { $signing }
panels-effective-git-signing-configuration-for-this =
    Configuración de firma de Git vigente en este worktree
    { $signing }
panels-reading-git-identity = Leyendo la identidad de Git…
panels-push-after-committing = Enviar después de confirmar
panels-co-authors = Coautores:
panels-adds-a-co-authored-by-line = Añade una línea Co-authored-by por cada persona (separa varias con comas)
panels-name-email = Nombre <correo>, …
panels-skip-git-hooks = Omitir los hooks de Git
panels-add-a-signed-off-by-trailer = Añadir un trailer Signed-off-by con tu identidad de Git
panels-sign-off-dco = Firmar (DCO)
panels-amend-message-only = Enmendar solo el mensaje
panels-staged-unstaged-stay =
    { $staged ->
        [one] { $staged } preparado
       *[other] { $staged } preparados
    } · { $unstaged ->
        [one] { $unstaged } sin preparar se queda
       *[other] { $unstaged } sin preparar se quedan
    }
panels-commit-includes-the-staged-changes-unstaged = El commit incluye los cambios preparados. Las ediciones sin preparar y los archivos sin seguimiento se quedan en la carpeta de trabajo.
panels-scope = Alcance
panels-waiting-for-git = Esperando a Git
panels-no-tracked-changes-for-a-patch = No hay cambios con seguimiento para un parche
panels-save-patch = Guardar parche
panels-no-changes-in-this-scope = No hay cambios en este alcance
panels-stash-changes-to-files =
    { $count ->
        [one] Guardar en un stash los cambios de { $count } archivo
       *[other] Guardar en un stash los cambios de { $count } archivos
    }
panels-resolve-conflicts-to-commit =
    { $count ->
        [one] Resuelve { $count } conflicto para confirmar
       *[other] Resuelve { $count } conflictos para confirmar
    }
panels-commit-and-merge = Confirmar y fusionar
panels-no-changes-to-commit = No hay cambios que confirmar
panels-stage-files-to-commit = Prepara archivos para confirmar
panels-type-a-message-to-commit = Escribe un mensaje para confirmar
panels-amend-previous-commit = Enmendar el commit anterior
panels-amend-previous-commit-and-push = Enmendar el commit anterior y enviar
panels-commit-changes-to-files =
    { $count ->
        [one] Confirmar cambios en { $count } archivo
       *[other] Confirmar cambios en { $count } archivos
    }
panels-commit-changes-to-files-and-push =
    { $count ->
        [one] Confirmar cambios en { $count } archivo y enviar
       *[other] Confirmar cambios en { $count } archivos y enviar
    }
panels-wait-for-the-running-commit-to = Espera a que termine el commit en curso antes de volver a confirmar.
panels-resolve-and-stage-every-conflicted-file = Resuelve y prepara cada archivo en conflicto antes de confirmar.
panels-amend-a-published-commit = ¿Enmendar un commit publicado?
panels-this-commit-is-already-on-its = Este commit ya está en su rama upstream. Enmendarlo cambia su id y puede requerir un envío forzado.
panels-amend-commit = Enmendar commit
panels-filter-visible-files = Filtrar los archivos visibles
panels-retry-folder-load = Reintentar la carga de la carpeta
panels-submodule-at = Submódulo en { $commit }
panels-this-path-contains-bytes-outside-utf = Esta ruta contiene bytes que no son UTF-8 y no se puede abrir.
panels-loading-commit = Cargando el commit…
panels-commit-label = commit:
panels-copy-commit-sha = Copiar SHA del commit
panels-close-esc = Cerrar (Esc)
panels-explain-this-commit-with-ai = Explicar este commit con IA
panels-verified-signature = Firma verificada
panels-bad-signature = Firma incorrecta
panels-valid-signature-unknown-trust = Firma válida, confianza desconocida
panels-expired-signature = Firma caducada
panels-signature-key-expired = La clave de la firma caducó
panels-signature-key-revoked = La clave de la firma se revocó
panels-signature-could-not-be-checked = No se pudo comprobar la firma
panels-authored-date = escrito el { $date }
panels-based-on = Basado en
panels-parent = Padre
panels-more-parents = +{ $count } más
panels-compare-with-2 = Comparar con
panels-parent-2 = Padre { $number } · { $sha }
panels-delete-reviewed-stash = Eliminar el stash revisado
panels-delete-the-saved-copy-after-reviewing = Eliminar la copia guardada después de revisar sus archivos
panels-resolve-the-conflicts-first = Resuelve primero los conflictos
panels-modified-count =
    { $count ->
        [one] { $count } modificado
       *[other] { $count } modificados
    }
panels-added-count =
    { $count ->
        [one] + { $count } añadido
       *[other] + { $count } añadidos
    }
panels-deleted-count =
    { $count ->
        [one] − { $count } eliminado
       *[other] − { $count } eliminados
    }
panels-files = Archivos
panels-include-unchanged-files = Incluir archivos sin cambios
panels-browse-every-file-in-this-commit = Ver todos los archivos de este commit, incluidos los que no cambió
panels-loading-files-2 = Cargando archivos…
panels-no-file-changes-to-show = No hay cambios en archivos que mostrar.
panels-the-stash-or-conflict-state-changed = El estado del stash o del conflicto cambió. Vuelve a revisarlo antes de eliminar.
panels-delete-the-saved-stash-after-reviewing = ¿Eliminar el stash guardado { $sha } ({ $message }) después de revisar los archivos vueltos a aplicar?
panels-delete-reviewed-stash-2 = ¿Eliminar el stash revisado?
panels-delete-stash = Eliminar stash
panels-resolve-the-current-conflicts-before-deleting = Resuelve los conflictos actuales antes de eliminar el stash guardado.
panels-compare-with-upstream = Comparar con el upstream
panels-viewing-diff-between-a-commit-and = Viendo el diff entre un commit y el WIP
panels-combined-changes = Cambios combinados
panels-viewing-diff-between-2-commits = Viendo el diff entre 2 commits
panels-close-comparison-esc = Cerrar la comparación (Esc)
panels-from = Desde
panels-to = Hasta
panels-working-directory = Directorio de trabajo
panels-copy = Copiar { $sha }
panels-the-upstream-is-a-local-branch = El upstream es una rama local.
panels-comparison-uses-a-snapshot-of-fetch = La comparación usa una instantánea de { $remote }. Estado de la obtención cuando se pidió: { $status }
panels-swap-endpoints = Intercambiar extremos
panels-files-changed =
    { $count ->
        [one] { $count } archivo cambiado
       *[other] { $count } archivos cambiados
    }
panels-clear-selection-esc = Quitar la selección (Esc)
panels-selected-commit-actions = Acciones de los commits seleccionados
panels-interactive-rebase = Rebase interactivo
panels-drop-commits =
    { $count ->
        [one] Descartar { $count } commit
       *[other] Descartar { $count } commits
    }
panels-commits-selected =
    { $count ->
        [one] { $count } commit seleccionado
       *[other] { $count } commits seleccionados
    }
panels-select-consecutive-commits-to-see-their = Selecciona commits consecutivos para ver sus cambios combinados.

panels-commit-summary = Resumen del commit
panels-description = Descripción
panels-no-spelling-suggestions = No hay sugerencias ortográficas
