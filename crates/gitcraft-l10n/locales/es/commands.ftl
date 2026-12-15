# Spanish. A message missing here shows in English. See docs/TRANSLATING.md.

commands-select-a-commit-before-creating-a = Selecciona un commit antes de crear una etiqueta.
commands-git-signs-all-tags = Git firma todas las etiquetas
commands-git-signs-annotated-tags = Git firma las etiquetas anotadas
commands-git-tag-signing-is-off = La firma de etiquetas de Git está desactivada
commands-gits-default-key = La clave predeterminada de Git
commands-commit-signing-on-open =
    Commit { $sha }
    { $summary }

    Firma al abrir · { $signing }
commands-the-local-branch-is-no-longer = La rama local { $name } ya no está disponible.
commands-has-no-upstream-branch-configured = { $name } no tiene configurada ninguna rama upstream.
commands-the-upstream-is-missing-locally-fetch = El upstream { $upstream } no existe localmente. Obtén su remoto o actualiza el upstream de la rama.
commands-unresolved-gitlink-conflict = Conflicto de gitlink sin resolver
commands-no-checkout = Sin checkout
commands-checkout-has-local-changes = El checkout tiene cambios locales
commands-checkout-is-clean = El checkout está limpio
commands-checkout-status-unavailable = Estado del checkout no disponible
commands-path-configured-url-recorded-in-parent =
    Ruta  { $file }
    URL configurada  { $url }

    Registrado en el HEAD del padre  { $recorded }
    Preparado en el índice del padre  { $staged }
    Checkout  { $checked_out }
    { $status }
commands-submodule-details = Detalles del submódulo
commands-leave-empty-to-inspect-only = Déjalo vacío para solo inspeccionar
commands-new-remote-url = Nueva URL del remoto
commands-close = Cerrar
commands-review-url-change = Revisar el cambio de URL
commands-git-will-also-synchronize-the-remote = Git también sincronizará la URL del remoto de este submódulo registrado.
commands-git-will-use-the-new-url = Git usará la nueva URL la próxima vez que se inicialice este submódulo.
commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Actual
    { $url }

    Nueva
    { $new_url }

    { $sync }
    La revisión registrada y los archivos de trabajo se quedan como están.
commands-review-submodule-url-change = Revisar el cambio de URL del submódulo
commands-update-url = Actualizar URL
commands-copied-to-clipboard = Copiado al portapapeles
commands-name-already-exists =
    { $kind ->
        [branch] La rama { $name } ya existe.
       *[tag] La etiqueta { $name } ya existe.
    }
commands-create-branch-2 = Crear rama
commands-create-branch-here = Crear rama aquí
commands-branch-name = Nombre de la rama
commands-create-annotated-tag = Crear etiqueta anotada
commands-create-tag-2 = Crear etiqueta
commands-reading-the-target-commit-and-tag = Leyendo el commit de destino y la configuración de firma de etiquetas…
commands-annotation-message = Mensaje de la anotación
commands-annotation-message-optional = Mensaje de la anotación (opcional)
commands-tag-name = Nombre de la etiqueta
commands-enter-an-annotation-message = Escribe un mensaje para la anotación.
commands-new-branch-name = Nombre de la nueva rama
commands-rename = Cambiar nombre de { $name }
commands-rename-2 = Cambiar nombre
commands-create-branch-from-stash = Crear rama a partir del stash
commands-stash-changes-and-keep-staged = Guardar los cambios en un stash y conservar los preparados
commands-stash-untracked-files-only-2 = Guardar en un stash solo los archivos sin seguimiento
commands-stash-changes = Guardar los cambios en un stash
commands-stash-title-optional = Título del stash (opcional)
commands-set-an-upstream-branch-before-pulling = Establece una rama upstream antes de traer.
commands-choose-the-remote-branch-this-local = Elige la rama remota de la que debe traer esta rama local.
commands-choose-upstream = Elegir upstream
commands-set-an-upstream-branch = ¿Establecer una rama upstream?
commands-compare-with-upstream = Comparar con el upstream
commands-reading-the-local-and-upstream-branch = Leyendo las puntas de la rama local y de su upstream…
commands-fetch-a-remote-to-list-its = Obtén un remoto para ver sus ramas.
commands-stop-tracking = Dejar de seguir
commands-remote-branch-2 = Rama remota
commands-choose-an-upstream-for = Elige un upstream para { $branch }.
commands-authors = Autores
commands-name-or-email-one-per-line = Nombre o correo, uno por línea
commands-committer-date-from-utc = Fecha del committer desde (UTC)
commands-committer-date-through-utc = Fecha del committer hasta (UTC)
commands-file-or-folder-path = Ruta de archivo o carpeta
commands-changes-containing = Cambios que contienen
commands-added-or-removed-lines-matching-a = Líneas añadidas o eliminadas que coinciden con una expresión regular
commands-added-or-removed-text = Texto añadido o eliminado
commands-content-search = Búsqueda de contenido
commands-filter-commit-history = Filtrar el historial de commits
commands-search-the-selected-branches-across-their = Busca en todo el historial de las ramas seleccionadas. Escribe un autor por línea para que coincida cualquiera de ellos.
commands-save-filter = Guardar filtro…
commands-enter-at-least-one-history-filter = Escribe al menos un filtro de historial antes de guardar.
commands-saved-filters = Filtros guardados…
commands-apply-filters = Aplicar filtros
commands-filter-name = Nombre del filtro
commands-save-and-apply = Guardar y aplicar
commands-save-history-filter = Guardar filtro de historial
commands-enter-a-filter-name-of-1 = Escribe un nombre de filtro de 1 a 80 caracteres.
commands-that-name-already-exists-choose-another = Ese nombre ya existe. Elige otro nombre o elimina el filtro guardado.
commands-saved-filter = Filtro guardado
commands-filters-are-saved-for-this-repository = Los filtros se guardan para este repositorio.
commands-saved-history-filters = Filtros de historial guardados
commands-delete-saved-filter = Eliminar filtro guardado
commands-apply-filter = Aplicar filtro
commands-remote-details = Detalles del remoto · { $name }
commands-reading-remote-destinations = Leyendo los destinos del remoto…
commands-fetch = Obtener
commands-tracking-branches = Ramas que lo siguen
commands-no-local-branches-track-this-remote = Ninguna rama local sigue a este remoto.
commands-current = Actual
commands-tracks = sigue a
commands-missing-locally = No existe localmente
commands-edit-remote = Editar remoto
commands-fetch-url = URL para obtener
commands-name = Nombre
commands-push-url = URL para enviar
commands-use-gits-configured-default = Usar el valor predeterminado configurado en Git
commands-save = Guardar
commands-enter-a-fetch-url = Escribe una URL para obtener.
commands-remove = ¿Eliminar { $name }?
commands-remove-2 = Eliminar
commands-the-remote-and-its-remote-tracking = Se eliminan de este repositorio el remoto y sus ramas de seguimiento remoto. En el servidor no cambia nada.
commands-create-a-new-branch-from = Crear una rama nueva a partir de { $start }
commands-create-this-as-a-new-branch = Crear esta como rama nueva a partir del commit actual
commands-folder-for-the-worktree = Carpeta del worktree
commands-branch = Rama
commands-existing-branch-or-a-new-branch = rama existente o nombre de rama nueva
commands-a-worktree-is-a-second-working = Un worktree es una segunda carpeta de trabajo del mismo repositorio, con su propia rama en checkout.
commands-create-worktree = Crear worktree
commands-checking-the-folder-and-branch = Comprobando la carpeta y la rama…
commands-worktree-already-exists = El worktree ya existe
commands-edit-details = Editar detalles
commands-open-worktree = Abrir worktree
commands-lock = Bloquear
commands-lock-worktree = Bloquear worktree
commands-message-optional = Mensaje (opcional):
commands-checking-the-folder-and-its-git = Comprobando la carpeta y su estado en Git…
commands-review-worktree-removal = Revisar la eliminación del worktree
commands-could-not-check-worktree = No se pudo comprobar el worktree
commands-this-worktree-is-locked-unlock-it =
    Este worktree está bloqueado. Desbloquéalo desde el menú Worktrees antes de eliminarlo.

    { $path }
commands-worktree-is-locked = El worktree está bloqueado
commands-the-worktree-folder-is-missing-only =
    Falta la carpeta del worktree. Solo se eliminará su registro obsoleto.

    { $path }
commands-the-git-link-is-missing-the =
    Falta el enlace de Git. Se conservarán la carpeta y sus archivos.

    { $path }
commands-unresolved-conflicts = { " " }· Conflictos sin resolver
commands-staged-unstaged-untracked-deleting-these-changes =
    { $staged ->
        [one] { $staged } preparado
       *[other] { $staged } preparados
    } · { $unstaged } sin preparar · { $untracked } sin seguimiento{ $conflicts }

    Para eliminar estos cambios hace falta confirmar aparte con Forzar eliminación.
commands-no-staged-unstaged-or-untracked-changes = No hay cambios preparados, sin preparar ni sin seguimiento. Se eliminarán la carpeta y sus archivos, incluidos los ignorados.
commands-remove-registration = Eliminar registro
commands-remove-worktree = Eliminar worktree
commands-remove-worktree-2 = ¿Eliminar el worktree?
commands-the-branch-will-be-kept =
    { $intro }

    Se conservará la rama.
commands-also-delete-the-branch = Eliminar también la rama { $branch }
commands-also-delete-from-the-remote = Eliminar también { $upstream } del remoto
commands-save-or-discard-open-editor-changes = Guarda o descarta los cambios abiertos en el editor del worktree antes de eliminarlo.
commands-local-branch-will-also-be-deleted =
    { "" }

    También se eliminará la rama local { $branch }.
commands-remote-branch-will-also-be-deleted = { " " }También se eliminará la rama remota { $remote_branch }.
commands-this-worktree-has-local-changes-force =
    Este worktree tiene cambios locales. Forzar la eliminación borra para siempre la carpeta y todos los archivos de:

    { $path }

    Se perderán los cambios preparados, los cambios sin preparar, los archivos sin seguimiento y los archivos ignorados de esta carpeta. Confirma o haz una copia de seguridad de lo que quieras conservar antes de continuar.{ $branches }
commands-force-remove = Forzar eliminación
commands-force-remove-worktree = ¿Forzar la eliminación del worktree?
commands-path = Ruta
commands-remote-url = URL del remoto
commands-reading-revisions-and-working-tree = Leyendo revisiones y árbol de trabajo…
commands-initialize-gitflow = Inicializar Gitflow
commands-update-gitflow-config = Actualizar configuración de Gitflow
commands-main-master = Rama principal (main/master)
commands-develop = Rama de desarrollo (develop)
commands-feature-prefix = Prefijo de funcionalidad
commands-release-prefix = Prefijo de versión
commands-hotfix-prefix = Prefijo de corrección urgente
commands-version-tag-prefix = Prefijo de etiqueta de versión
commands-changing-these-prefixes-will-cause-any = Si cambias estos prefijos, Gitflow ignorará las ramas existentes que tengan otros prefijos.
commands-gitflow-name =
    { $kind ->
        [feature] Nombre de la funcionalidad
        [release] Versión de la release
       *[hotfix] Versión de la corrección urgente
    }
commands-gitflow-start =
    { $kind ->
        [feature] Iniciar funcionalidad
        [release] Iniciar release
       *[hotfix] Iniciar corrección urgente
    }
commands-gitflow-finish-named =
    { $kind ->
        [feature] Terminar funcionalidad · { $name }
        [release] Terminar release · { $name }
       *[hotfix] Terminar corrección urgente · { $name }
    }
commands-delete-branch = Eliminar rama
commands-tag-message = Mensaje de la etiqueta
commands-tag-message-2 = mensaje de la etiqueta
commands-review-finish = Revisar el cierre
commands-gitflow-finish-unavailable = No se puede terminar con Gitflow
commands-review-gitflow-finish = Revisar el cierre de Gitflow · { $name }
commands-source =
    Origen · { $branch }
    { $sha }
commands-previously-merged-into =
    { "" }

    Ya fusionada en { $branch }
commands-merge-into =
    { "" }

    Fusionar en { $branch }
    { $sha }
commands-gitflow-finish =
    { $kind ->
        [feature] Terminar funcionalidad
        [release] Terminar release
       *[hotfix] Terminar corrección urgente
    }
commands-reuse-tag-at =
    { "" }
    Reutilizar la etiqueta { $tag } en { $existing }
commands-create-annotated-tag-on-the-merge =
    { "" }
    Crear la etiqueta anotada { $tag } en el resultado de la fusión.
commands-delete-the-source-branch-after-the =
    { "" }

    Eliminar la rama de origen cuando las fusiones terminen bien.
commands-keep-the-source-branch =
    { "" }

    Conservar la rama de origen.
commands-optimize-local-git-data-rebuild-the = Optimiza los datos locales de Git, reconstruye el gráfico de commits o limpia las ramas de seguimiento remoto obsoletas.
commands-run-garbage-collection = Ejecutar la recolección de basura
commands-run-git-garbage-collection = ¿Ejecutar la recolección de basura de Git?
commands-git-may-remove-unreachable-objects-according = Git puede eliminar los objetos inalcanzables según la caducidad que tenga configurada. Las ramas con nombre, las etiquetas y los stashes siguen disponibles.
commands-run-maintenance = Ejecutar mantenimiento
commands-write-commit-graph = Escribir el gráfico de commits
commands-fetch-and-prune-remotes = Obtener y podar los remotos
commands-add-a-remote-before-fetching-history = Añade un remoto antes de obtener historial.
commands-fetch-500-more-commits = Obtener 500 commits más
commands-fetch-all-history = Obtener todo el historial
commands-download-filtered-objects = Descargar los objetos filtrados
commands-this-repository-already-has-complete-history = Este repositorio ya tiene el historial completo.
commands-choose-how-much-to-download-full = Elige cuánto descargar. El historial completo o los objetos filtrados pueden ocupar mucho.
commands-no-discarded-changes-to-recover = No hay cambios descartados que recuperar.
commands-backup = Copia de seguridad
commands-recover-discarded-changes = Recuperar cambios descartados
commands-restores-the-files-and-staging-from = Restaura los archivos y lo preparado a partir de esta copia de seguridad. Si tus cambios actuales se solapan, Git puede rechazar la restauración o informar de conflictos.
commands-restore = Restaurar
commands-after = Después
commands-before = Antes
commands-compare = Comparar
commands-compare-two-versions-of-a-series = Compara dos versiones de una serie de commits, por ejemplo antes y después de un rebase.
commands-no-commits-to-compare = No hay commits que comparar.
commands-compare-commit-ranges-2 = Comparar rangos de commits: { $before } → { $after }
commands-search-the-last-200-entries = Buscar en las últimas 200 entradas
commands-pattern-for-example-psd-or-assets = Patrón (por ejemplo *.psd o assets/**)
commands-track = Seguir
commands-track-with-git-lfs = Seguir con Git LFS
commands-checking-the-local-cache = Comprobando la caché local…
commands-git-lfs-cache = Caché de Git LFS
commands-git-lfs-found-no-cached-objects = Git LFS no encontró objetos en caché que se puedan limpiar.
commands-git-lfs-found-cached-totaling-older =
    { $path }

    Git LFS encontró { $count ->
        [one] { $count } objeto en caché
       *[other] { $count } objetos en caché
    } que suman { $size }. Puede que las revisiones antiguas tengan que volver a descargar estos archivos.
commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } no tiene un endpoint batch de Git LFS para verificar estas copias. Aquí se puede revisar la caché.
commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    Antes de vaciar la caché, Git LFS comprueba que cada candidato tenga copia en { $remote }. Si la verificación falla, la limpieza se detiene.
commands-review-git-lfs-cache-cleanup-2 = Revisar la limpieza de la caché de Git LFS
commands-verify-and-prune = Verificar y podar

commands-more-actions = Más acciones
commands-reset-to-this-commit = Restablecer { $branch } a este commit
commands-soft-keep-all-changes = Soft: conservar todos los cambios
commands-mixed-keep-working-copy-but-reset = Mixed: conservar la copia de trabajo pero restablecer el índice
commands-hard-discard-all-changes = Hard: descartar todos los cambios
commands-reset-to-this-commit-2 = ¿Restablecer { $branch } a este commit?
commands-hard-reset-throws-away-all-uncommitted = Un restablecimiento hard tira todos los cambios sin confirmar. Deshacer puede devolver la rama a su sitio, pero no recupera el trabajo descartado.
commands-reset-hard = Restablecer (hard)
commands-fast-forward-to = Avance rápido de { $branch } a { $to }
commands-merge-into-2 = Fusionar { $branch } en { $into }
commands-rebase-onto = Rebase de { $branch } sobre { $onto }
commands-push-2 = Enviar { $branch }
commands-move-to-without-a-merge-commit = Mover { $branch } a { $to } sin commit de fusión.
commands-merge-into-git-fast-forwards-when = Fusionar { $branch } en { $into }. Git hace avance rápido cuando puede.
commands-replay-s-commits-on-top-of = Volver a aplicar los commits de { $branch } sobre { $onto }.
commands-send-to-its-configured-push-destination = Enviar { $branch } a su destino de envío configurado.
commands-runs-in = { " " }Se ejecuta en { $worktree }.
commands-checks-out-in-this-worktree = { " " }Hace checkout de { $branch } en este worktree.
commands-updates-the-current-worktree = { " " }Actualiza el worktree actual.
commands-one-of-the-selected-refs-is = Una de las referencias seleccionadas ya no está disponible.
commands-one-of-the-selected-branches-changed = Una de las ramas seleccionadas cambió. Revisa las ramas actuales y vuelve a intentarlo.
commands-check-out-or-first-to-merge = Cambia primero a { $target } o a { $source } para fusionarlas o hacer rebase.
commands-start-a-pull-request-from-into = Crear un pull request de { $source } a { $into }
commands-open-the-pull-request-form-with = Abrir el formulario de pull request con estas ramas seleccionadas.
commands-branch-actions-2 = Acciones de rama…
commands-checkout-2 = Cambiar a { $name }
commands-open-worktree-for = Abrir el worktree de { $name }
commands-squash-merge-into = Fusionar { $branch } en { $into } con squash
commands-interactive-rebase-onto = Rebase interactivo de { $branch } sobre { $onto }
commands-push-3 = Enviar { $name }
commands-compare-with-upstream-2 = Comparar con el upstream · { $upstream }
commands-pull-fast-forward-only = Traer { $name } (solo avance rápido)
commands-start-a-pull-request-from = Crear un pull request desde { $name }
commands-the-hosting-service = el servicio de alojamiento
commands-view-pull-request-on = Ver el pull request #{ $number } en { $host }
commands-copy-link-for-pull-request = Copiar el enlace del pull request #{ $number }
commands-explain-branch-changes-preview = Explicar los cambios de la rama (vista previa)
commands-set-upstream-now-deleted = Establecer upstream (ahora { $upstream }, eliminado)
commands-set-upstream-now = Establecer upstream (ahora { $upstream })
commands-create-worktree-from = Crear worktree a partir de { $name }
commands-rename-commit = Cambiar mensaje del commit
commands-create-tag-here = Crear etiqueta aquí
commands-remove-worktree-and-delete = Eliminar el worktree y borrar { $name }…
commands-delete = Eliminar { $name }
commands-delete-2 = ¿Eliminar { $n }?
commands-delete-3 = Eliminar
commands-the-branch-label-is-removed-you = Se quita la etiqueta de la rama. Puedes deshacerlo con Deshacer.
commands-delete-and = Eliminar { $branch } y { $upstream }…
commands-delete-and-2 = ¿Eliminar { $branch } y { $upstream }?
commands-the-local-branch-is-removed-undo = Se elimina la rama local (Deshacer la restaura) y se borra { $upstream } en el servidor remoto para todo el mundo.
commands-delete-both = Eliminar ambas
commands-delete-from-the-remote = ¿Eliminar { $branch } del remoto?
commands-this-removes-the-branch-on-the = Esto elimina la rama en el servidor remoto para todo el mundo.
commands-hide-in-the-graph = Ocultar en el gráfico
commands-show-in-the-graph = Mostrar en el gráfico
commands-solo = Aislar
commands-stop-soloing-this-branch = Dejar de aislar esta rama
commands-pin-to-left = Fijar a la izquierda
commands-unpin-from-left = Desfijar de la izquierda
commands-stop-soloing-all-branches = Dejar de aislar todas las ramas
commands-copy-branch-name = Copiar nombre de la rama
commands-copy-commit-sha = Copiar SHA del commit
commands-copy-link-to-branch = Copiar enlace a la rama
commands-checkout-the-commit-at = Hacer checkout del commit de { $name }
commands-stop-solo = Dejar de aislar
commands-show-annotation = Mostrar anotación
commands-this-tag-has-no-annotation = Esta etiqueta no tiene anotación.
commands-push-to-remote = Enviar { $name } al remoto
commands-delete-from-remote = Eliminar { $name } del remoto
commands-delete-from = ¿Eliminar { $tag } de { $remote }?
commands-delete-remote-tag = Eliminar etiqueta remota
commands-this-deletes-the-tag-on-the = Esto elimina la etiqueta en el remoto para todo el mundo. Tu etiqueta local se conserva.
commands-delete-locally = Eliminar { $name } localmente
commands-copy-tag-name = Copiar nombre de la etiqueta
commands-copy-link-to-this-tag = Copiar enlace a esta etiqueta
commands-cherry-pick-commit = Aplicar commit con cherry-pick
commands-revert-commit = Revertir commit
commands-relative-to-parent = Respecto al padre { $number }: { $sha }{ $summary }
commands-relative-to-parent-2 = ¿{ $action } respecto al padre { $number }?
commands-cherry-pick-merge-against-parent = Aplicar los cambios de la fusión comparados con el padre { $number } ({ $parent }).
commands-revert-merge-against-parent = Deshacer los cambios de la fusión comparados con el padre { $number } ({ $parent }).
commands-cherry-pick = Cherry-pick
commands-revert = Revertir
commands-bisect = Bisect
commands-mark-this-commit-good = Marcar este commit como bueno
commands-mark-this-commit-bad = Marcar este commit como malo
commands-skip-this-commit = Omitir este commit
commands-start-bisect-here-bad = Iniciar bisect aquí (malo)
commands-known-good-commit-branch-or-tag = Commit, rama o etiqueta que se sabe buena
commands-start-bisect = Iniciar bisect
commands-squash-commits =
    { $count ->
        [one] Combinar { $count } commit con squash
       *[other] Combinar { $count } commits con squash
    }
commands-cherry-pick-commits =
    { $count ->
        [one] Aplicar { $count } commit con cherry-pick
       *[other] Aplicar { $count } commits con cherry-pick
    }
commands-checkout-branch = Cambiar a la rama
commands-checkout-this-commit-detached-head = Hacer checkout de este commit (HEAD separado)
commands-this-commit = este commit
commands-create-worktree-from-2 = Crear worktree a partir de
commands-create-annotated-tag-here = Crear etiqueta anotada aquí
commands-copy-commit-message = Copiar mensaje del commit
commands-copy-link-to-this-commit = Copiar enlace a este commit
commands-create-fixup-commit-for-this-commit = Crear un commit fixup para este commit
commands-commit-the-currently-staged-changes-as = ¿Confirmar los cambios preparados como fixup de «{ $summary }»?
commands-create-fixup = Crear fixup
commands-create-fixup-commit = Crear commit fixup
commands-rebase-onto-this-commit = Rebase de { $branch } sobre este commit
commands-edit-commit-history = Editar el historial de commits
commands-create-patch-from-commit = Crear parche a partir del commit
commands-share-a-private-patch = Compartir un parche privado
commands-push-and-start-a-pull-request = Enviar { $branch } y crear un pull request
commands-compare-commit-against-working-directory = Comparar el commit con el directorio de trabajo
commands-copy-branch-name-2 = Copiar nombre de la rama: { $name }
commands-pin-to-left-2 = Fijar a la izquierda: { $name }
commands-unpin-from-left-2 = Desfijar { $name } de la izquierda
commands-solo-2 = Aislar: { $name }
commands-select-a-commit-on-the-checked = Selecciona un commit de la rama actual
commands-interactive-rebase-children-of =
    { $count ->
        [one] Rebase interactivo de { $count } hijo de { $sha }
       *[other] Rebase interactivo de { $count } hijos de { $sha }
    }
commands-interactive-rebase-from-here = Rebase interactivo de { $branch } desde aquí
commands-recompose-commits-with-ai =
    { $count ->
        [one] Recomponer { $count } commit desde aquí con IA
       *[other] Recomponer { $count } commits desde aquí con IA
    }
commands-squash-into-the-commit-below = Combinar con el commit de abajo (squash)
commands-drop-commit = Descartar commit
commands-move-commit-up = Subir commit
commands-move-commit-down = Bajar commit
commands-apply-stash = Aplicar stash
commands-create-branch-from-stash-2 = Crear rama a partir del stash…
commands-edit-stash-message = Editar mensaje del stash
commands-stash-message = Mensaje del stash
commands-delete-stash = Eliminar stash
commands-delete-this-stash = ¿Eliminar este stash?
commands-copy-stash-sha = Copiar SHA del stash
commands-apply-stashed-file = Aplicar archivo del stash
commands-restore-file-from-this-commit = Restaurar archivo desde este commit
commands-replace-in-the-working-folder-with = ¿Reemplazar { $file } en la carpeta de trabajo por su versión de { $sha }? Sus cambios actuales se guardan como copia de seguridad que puedes restaurar desde Acciones.
commands-restore-this-file = ¿Restaurar este archivo?
commands-unstage = Retirar
commands-stage = Preparar
commands-stash-file = Guardar archivo en un stash
commands-discard-changes = Descartar cambios
commands-discard-unstaged-changes-to-the-rename = ¿Descartar los cambios sin preparar de { $file }? El cambio de nombre seguirá preparado. Puedes deshacerlo.
commands-discard-all-changes-to-you-can = ¿Descartar todos los cambios de { $file }? Puedes deshacerlo.
commands-discard = Descartar
commands-discard-changes-2 = ¿Descartar los cambios?
commands-ignore-this-file = Ignorar este archivo
commands-ignore-all-files-in = Ignorar todos los archivos de «{ $folder }»
commands-ignore-all-files-with-extension = Ignorar todos los archivos con la extensión { $extension }
commands-ignore = Ignorar
commands-ignore-and-stop-tracking = Ignorar y dejar de seguir
commands-track-files-with-git-lfs = Seguir los archivos { $extension } con Git LFS
commands-create-patch-from-file-changes = Crear parche a partir de los cambios del archivo
commands-delete-file = Eliminar archivo
commands-delete-file-2 = Eliminar archivo
commands-delete-this-file = ¿Eliminar este archivo?
commands-permanently-delete-from-the-working-directory = ¿Eliminar para siempre { $file } del directorio de trabajo? Se perderá el contenido sin preparar o sin seguimiento. Los cambios preparados se conservan.
commands-lock-file = Bloquear archivo
commands-unlock-file = Desbloquear archivo
commands-track-this-extension-and-require-a = Seguir esta extensión y exigir un bloqueo
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Abrir en la herramienta de diff externa
commands-open-in-external-merge-tool = Abrir en la herramienta de fusión externa
commands-copy-file-path = Copiar ruta del archivo
commands-stage-files =
    { $count ->
        [one] Preparar { $count } archivo
       *[other] Preparar { $count } archivos
    }
commands-unstage-files =
    { $count ->
        [one] Quitar { $count } archivo del área de preparación
       *[other] Quitar { $count } archivos del área de preparación
    }
commands-stash-files =
    { $count ->
        [one] Guardar { $count } archivo en un stash
       *[other] Guardar { $count } archivos en un stash
    }
commands-discard-changes-to-files =
    { $count ->
        [one] Descartar los cambios de { $count } archivo
       *[other] Descartar los cambios de { $count } archivos
    }
commands-discard-all-changes-to-files =
    { $count ->
        [one] ¿Descartar todos los cambios de { $count } archivo? Puedes deshacerlo.
       *[other] ¿Descartar todos los cambios de { $count } archivos? Puedes deshacerlo.
    }
commands-delete-files =
    { $count ->
        [one] Eliminar { $count } archivo
       *[other] Eliminar { $count } archivos
    }
commands-delete-these-files = ¿Eliminar estos archivos?
commands-permanently-delete-files =
    { $count ->
        [one] ¿Eliminar permanentemente { $count } archivo del directorio de trabajo?
       *[other] ¿Eliminar permanentemente { $count } archivos del directorio de trabajo?
    }
commands-delete-files-2 = Eliminar archivos
commands-copy-file-paths = Copiar las rutas de los archivos
commands-copy-file-contents-to-clipboard = Copiar el contenido del archivo al portapapeles
commands-open-in = Abrir en { $editor }
commands-open-file-in-default-program = Abrir el archivo con el programa predeterminado
commands-file-history-2 = Historial del archivo
commands-containing-folder-history = Historial de la carpeta que lo contiene

commands-repo-actions = Acciones del repositorio
commands-navigation = Navegación
commands-command-palette = Paleta de comandos
commands-ui = Interfaz
commands-fetch-all = Obtener todo
commands-pull = Traer
commands-push = Enviar
commands-create-branch = Crear rama
commands-checkout = Cambiar de rama
commands-switch-branch = cambiar rama checkout
commands-branch-actions = Acciones de rama
commands-merge-rebase-fast-forward-compare-branches = fusionar rebase avance rápido comparar ramas arrastrar soltar
commands-create-tag = Crear etiqueta
commands-stash = Guardar en un stash
commands-stash-and-keep-staged-changes = Guardar en un stash y conservar los cambios preparados
commands-stash-untracked-files-only = Guardar en un stash solo los archivos sin seguimiento
commands-pop-stash = Recuperar stash
commands-stage-all-changes = Preparar todos los cambios
commands-unstage-all-changes = Retirar todos los cambios
commands-discard-all-changes = Descartar todos los cambios
commands-reset-hard-all = restablecer hard todo
commands-undo = Deshacer
commands-redo = Rehacer
commands-focus-commit-message = Ir al mensaje del commit
commands-view-working-directory-changes-wip = ver cambios directorio de trabajo wip
commands-search-commits = Buscar commits
commands-review-commit-ai-context = Revisar el contexto de IA del commit
commands-file-history = historial del archivo
commands-history = Historial
commands-blame = Autoría
commands-open-repo-in-vs-code = Abrir repositorio en VS Code
commands-command-line-console = línea de comandos consola
commands-open-external-terminal = Abrir terminal externa
commands-folder-explorer-finder = carpeta explorador finder
commands-open-in-file-manager = Abrir en el gestor de archivos
commands-open-in-external-diff-merge-tool = Abrir en la herramienta externa de diff o fusión
commands-configure-gitflow = Configurar Gitflow
commands-configure-lfs = configurar lfs
commands-initialize-lfs-on-this-repo = Inicializar LFS en este repositorio
commands-prune-lfs-storage = podar almacenamiento lfs
commands-review-git-lfs-cache-cleanup = Revisar la limpieza de la caché de Git LFS
commands-configure-commit-signing = Configurar la firma de commits
commands-gpg-ssh-accounts-identity = gpg ssh cuentas identidad
commands-add-remote = Añadir remoto
commands-set-upstream = Establecer upstream
commands-add-a-new-worktree = Añadir un worktree nuevo
commands-add-submodule = Añadir submódulo
commands-compare-commit-ranges = Comparar rangos de commits
commands-repository-maintenance = Mantenimiento del repositorio
commands-go-to-head = Ir a HEAD
commands-go-to-line = Ir a la línea
commands-next-change = Cambio siguiente
commands-previous-change = Cambio anterior
commands-fetch-more-repository-history = Obtener más historial del repositorio
commands-recover-commits-from-reflog = Recuperar commits del reflog
commands-clean-up-local-branches = Limpiar ramas locales
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello conectar
commands-integrations = Integraciones
commands-sparse-checkout = Checkout parcial
commands-new-tab = Nueva pestaña
commands-close-tab = Cerrar pestaña
commands-reopen-closed-tab = Reabrir pestaña cerrada
commands-open-tabs-list = Abrir la lista de pestañas
commands-jump-to-the-next-open-tab = Ir a la siguiente pestaña abierta
commands-jump-to-the-previous-open-tab = Ir a la pestaña abierta anterior
commands-move-tab-left = Mover pestaña a la izquierda
commands-reorder-rearrange = reordenar recolocar
commands-move-tab-right = Mover pestaña a la derecha
commands-select-tab-1 = Seleccionar pestaña 1
commands-select-tab-2 = Seleccionar pestaña 2
commands-select-tab-3 = Seleccionar pestaña 3
commands-select-tab-4 = Seleccionar pestaña 4
commands-select-tab-5 = Seleccionar pestaña 5
commands-select-tab-6 = Seleccionar pestaña 6
commands-select-tab-7 = Seleccionar pestaña 7
commands-select-tab-8 = Seleccionar pestaña 8
commands-select-tab-9 = Seleccionar pestaña 9
commands-open-repo = Abrir repositorio
commands-search-for-a-repository-to-open = Busca un repositorio para abrirlo
commands-clone-repo = Clonar repositorio
commands-init-repo = Inicializar repositorio
commands-initialize-create = inicializar crear
commands-open-workspaces = Abrir espacios de trabajo
commands-manage-workspaces = Gestionar espacios de trabajo
commands-workspace-group-repositories-create-delete-expor = espacio de trabajo grupo repositorios crear eliminar exportar
commands-open-repo-management = Abrir gestión de repositorios
commands-repositories-favorites-recent-fetch-all-pull = repositorios favoritos recientes obtener todo traer todo
commands-open-favorite-repo-1 = Abrir repositorio favorito 1
commands-open-favorite-repo-2 = Abrir repositorio favorito 2
commands-open-favorite-repo-3 = Abrir repositorio favorito 3
commands-open-favorite-repo-4 = Abrir repositorio favorito 4
commands-open-favorite-repo-5 = Abrir repositorio favorito 5
commands-open-favorite-repo-6 = Abrir repositorio favorito 6
commands-open-favorite-repo-7 = Abrir repositorio favorito 7
commands-open-favorite-repo-8 = Abrir repositorio favorito 8
commands-open-favorite-repo-9 = Abrir repositorio favorito 9
commands-toggle-command-palette = Mostrar u ocultar la paleta de comandos
commands-toggle-left-panel = Mostrar u ocultar el panel izquierdo
commands-toggle-commit-details-panel = Mostrar u ocultar el panel de detalles del commit
commands-in-app-terminal-command-line-console = terminal integrada línea de comandos consola
commands-toggle-terminal-panel = Mostrar u ocultar el panel de terminal
commands-new-terminal-tab = Nueva pestaña de terminal
commands-close-terminal-tab = Cerrar pestaña de terminal
commands-next-terminal-tab = Siguiente pestaña de terminal
commands-previous-terminal-tab = Pestaña de terminal anterior
commands-select-terminal-tab-1 = Seleccionar pestaña de terminal 1
commands-select-terminal-tab-2 = Seleccionar pestaña de terminal 2
commands-select-terminal-tab-3 = Seleccionar pestaña de terminal 3
commands-select-terminal-tab-4 = Seleccionar pestaña de terminal 4
commands-select-terminal-tab-5 = Seleccionar pestaña de terminal 5
commands-select-terminal-tab-6 = Seleccionar pestaña de terminal 6
commands-select-terminal-tab-7 = Seleccionar pestaña de terminal 7
commands-select-terminal-tab-8 = Seleccionar pestaña de terminal 8
commands-select-terminal-tab-9 = Seleccionar pestaña de terminal 9
commands-increase-zoom = Aumentar zoom
commands-decrease-zoom = Reducir zoom
commands-reset-zoom = Restablecer zoom
commands-toggle-toolbar-labels = Mostrar u ocultar las etiquetas de la barra de herramientas
commands-toggle-menus-in-title-bar = Mostrar u ocultar los menús en la barra de título
commands-switch-theme = Cambiar tema
commands-switch-to-profile = Cambiar a un perfil
commands-keyboard-shortcuts = Atajos de teclado
commands-preferences-options = preferencias opciones
commands-settings = Ajustes
commands-activity-log = Registro de actividad
commands-logs = registros
commands-filter-the-left-panel = Filtrar el panel izquierdo
commands-toggle-full-screen = Pantalla completa
commands-global = Global
commands-repository = Repositorio
commands-terminal = Terminal
commands-open-a-repository-first = Abre primero un repositorio
commands-open-a-files-changes-first = Abre primero los cambios de un archivo
commands-external-comparison-of-saved-commits-ranges = La comparación externa de commits guardados, rangos y stashes no está disponible. Usa el diff de la aplicación para esta selección.
commands-there-is-no-favorite-repository = No hay repositorio favorito { $number }.
commands-editor-ide = { $group } editor ide entorno de desarrollo
commands-open-repo-in = Abrir repositorio en { $name }
commands-local-branch = rama local
commands-remote-branch = rama remota
commands-tag = etiqueta
commands-current-choice = actual
commands-workspace = Espacio de trabajo
commands-workspace-repositories =
    { $count ->
        [one] { $count } repositorio
       *[other] { $count } repositorios
    }
commands-local = Local
commands-remote = Remoto
commands-branches = Ramas
commands-tags = Etiquetas
commands-files = Archivos
commands-search-for-commands-and-actions-e = Busca comandos y acciones (p. ej., Abrir repositorio)
commands-search-for-a-branch-to-checkout = Busca una rama a la que cambiar
commands-choose-the-source-branch = Elige la rama de origen
commands-choose-the-target-branch-or-tag = Elige la rama o etiqueta de destino
commands-search-for-a-file-to-view = Busca un archivo para ver su historial o autoría
commands-search-for-a-file-to-view-2 = Busca un archivo para ver quién hizo qué (es decir, su autoría)
commands-search-for-a-theme-to-switch = Busca un tema al que cambiar
commands-search-for-a-profile-to-switch = Busca un perfil al que cambiar
commands-search-for-a-workspace-to-open = Busca un espacio de trabajo para abrirlo
commands-loading-files = Cargando archivos…
commands-no-matches = Sin coincidencias
commands-filter-shortcuts-f = Filtrar atajos ({ $menu } + F)
commands-preview-default-for = Vista previa del valor predeterminado de { $command }
commands-reset = Restablecer
commands-press-keys = Pulsa las teclas…
commands-click-then-press-the-new-keys = Haz clic y pulsa las teclas nuevas (Esc cancela, Retroceso las quita)
commands-same-scope-conflict = Conflicto en el mismo ámbito
commands-context-overlap = Solapamiento de contexto
commands-available-throughout-gitcraft-including-its-text = Disponible en todo GitCraft, incluidos sus campos de texto.
commands-available-throughout-gitcraft-when-a-text = Disponible en todo GitCraft cuando ningún campo de texto tiene el foco.
commands-requires-an-open-repository-editor-shortcuts = Necesita un repositorio abierto. Los atajos del editor tienen prioridad cuando su panel gestiona la tecla.
commands-controls-the-built-in-terminal-for = Controla la terminal integrada del repositorio activo.
commands-also-assigned-to =
    { $scope }
    { $hint }

    También asignado a
    { $others }
commands-no-shortcut = Sin atajo
commands-default = Predeterminado · { $shortcut }
commands-restore-default = Restaurar el predeterminado
commands-cancel = Cancelar
commands-default-also-assigned-to = El predeterminado también está asignado a { $overlaps }
commands-built-in = Integrado
commands-select-a-graph-row = Seleccionar una fila del gráfico
commands-stage-or-unstage-the-file-in = Preparar o retirar el archivo del diff
commands-save-file-edits = Guardar los cambios del archivo
commands-custom-shortcuts-need-ctrl-alt-or = Los atajos personalizados necesitan Ctrl, Alt o el modificador de la plataforma (o una tecla F).
commands-arrow-keys-or-j-k = ↑ / ↓ o J / K
commands-home-end-keys = Inicio / Fin
commands-select-the-first-or-last-graph-row = Seleccionar la primera o la última fila cargada del gráfico
commands-clear-the-graph-selection-or-close = Quitar la selección del gráfico o cerrar la vista activa
commands-commit-from-the-summary-or-description = Confirmar desde el resumen o la descripción
commands-discard-review-details =
    { $prompt }

    { $items }
commands-discard-inverse-preview =
    Cambios que se aplicarán a { $file } (+ restaura una línea y - la elimina)

    { $changes }
commands-discard-preview-limited = Se acortó la vista previa. La acción incluye toda la selección.
commands-select-the-line-in-the-file-editor = Seleccionar la línea en el editor de archivos, y después la siguiente
commands-insert-a-line-below-or-above-in-the = Insertar una línea debajo o encima en el editor de archivos
commands-indent-or-outdent-lines-in-the-file = Aumentar o reducir la sangría de las líneas en el editor de archivos
commands-expand-or-shrink-the-selection-in-the = Ampliar o reducir la selección en el editor de archivos
commands-discard-inverse-with-mode =
    Al descartar estas líneas de { $file }, también se revierte el siguiente cambio de modo del archivo.
    { $mode }

    Líneas que se restaurarán (+) o eliminarán (-)
    { $changes }
