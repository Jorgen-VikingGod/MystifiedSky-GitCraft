# Panneau de gauche (branches, distants, étiquettes, stashes …) et panneau de détails (commits, modifications en cours, message de commit).
#
# Le français est une traduction de l’anglais. Voir docs/TRANSLATING.md avant de
# modifier un message : un sens différent demande un nouvel identifiant.


## conflict.rs

# A heading over the AI’s notes on a merge conflict, with how many there are.
panels-ai-notes = Notes de l’IA ({ $count })

## left.rs

panels-local-branches = Branches locales
panels-remotes = Distants
panels-worktrees = Worktrees
panels-stashes = Stashes
panels-patches = Patches
panels-pull-requests = Pull requests
panels-issues = Tickets
panels-teams-and-conflict-prevention = Équipes et prévention des conflits
panels-tags = Étiquettes
panels-submodules = Sous-modules
panels-sidebar-sections = Sections de la barre latérale
panels-choose-which-sections-appear-and-set = Choisissez les sections affichées et définissez leur ordre. Des avertissements actifs peuvent faire réapparaître une section.
panels-move-section =
    { $direction ->
        [up] Déplacer { $section } vers le haut
       *[down] Déplacer { $section } vers le bas
    }
panels-reset-to-default = Réinitialiser par défaut
panels-done = Terminé
panels-collapse-panel-ctrl-j = Replier le panneau (Ctrl+J)
panels-agents = Agents
panels-list = Liste
panels-loading = Chargement…
panels-viewing = Affichage
panels-customize-sidebar-sections = Personnaliser les sections de la barre latérale
panels-filter-ctrl-alt-f = Filtrer (Ctrl + Alt + f)
panels-clean-up-local-branches = Nettoyer les branches locales
# A section heading in the left panel.
panels-local-heading = LOCAL
panels-add-a-remote = Ajouter un distant
# A section heading in the left panel.
panels-remote-heading = DISTANT
panels-fetch = Récupérer { $remote }
panels-remote-details-for = Détails du distant { $remote }
panels-open-remote = Ouvrir le distant : { $remote }
panels-hide-all-remote-branches = Masquer toutes les branches de { $remote }
panels-show-all-remote-branches = Afficher toutes les branches de { $remote }
panels-remove = Supprimer { $remote }
panels-add-a-new-worktree = Ajouter un nouveau worktree
# A section heading in the left panel.
panels-worktrees-heading = WORKTREES
panels-main-worktree = worktree principal
panels-open-worktree = Ouvrir le worktree
panels-lock-worktree = Verrouiller le worktree
panels-unlock-worktree = Déverrouiller le worktree
panels-remove-worktree = Supprimer le worktree
panels-remove-worktree-and-delete-branch = Supprimer le worktree et la branche…
panels-gitflow-settings = Réglages Gitflow
panels-start-feature = Démarrer une fonctionnalité
panels-start-hotfix = Démarrer un correctif
panels-start-release = Démarrer une version
panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] Clic droit pour terminer cette fonctionnalité
        [release] Clic droit pour terminer cette version
       *[hotfix] Clic droit pour terminer ce correctif
    }
panels-finish = Terminer { $branch }
panels-stop-tracking = Arrêter de suivre { $pattern }
panels-another-user = Un autre utilisateur
panels-you = Vous
panels-locked-by = Verrouillé par { $owner }
panels-unlock = Déverrouiller { $file }
panels-force-unlock = Forcer le déverrouillage
panels-force-unlock-2 = Forcer le déverrouillage
panels-force-unlock-this-file = Forcer le déverrouillage de ce fichier ?
panels-remove-the-git-lfs-lock-on = Retirer le verrou Git LFS sur { $file } ?
panels-could-not-verify-git-lfs-locks = Impossible de vérifier les verrous Git LFS.
panels-no-patterns-tracked-yet-right-click = Aucun motif suivi pour l’instant. Cliquez avec le bouton droit sur un fichier pour suivre son type avec LFS.
# A section heading in the left panel.
panels-stashes-heading = STASHES
# A section heading in the left panel.
panels-patches-heading = PATCHES
panels-save-uncommitted-changes-as-a-patch = Enregistrer les modifications non validées dans un patch…
panels-apply-a-patch-file = Appliquer un fichier de patch…
panels-share-a-private-patch = Partager un patch privé…
# A section heading in the left panel.
panels-teams-heading = ÉQUIPES
panels-checking-for-conflicts = Recherche de conflits…
panels-conflict-prevention-is-off-for-this = La prévention des conflits est désactivée pour ce dépôt.
panels-merge-target = Cible de fusion  { $target }
panels-last-checked = Dernière vérification  { $time }
panels-no-conflicts-in-the-committed-changes = Aucun conflit dans les commits.
panels-potential-conflicts-in-committed-changes-pick = Conflits potentiels dans les commits. Choisissez un fichier pour comparer les deux extrémités.
panels-compare = Comparer
panels-compare-with = Comparer { $file } avec { $target }
panels-compare-2 = Comparer { $file }
# A section heading in the left panel.
panels-tags-heading = ÉTIQUETTES
panels-add-submodule = Ajouter un sous-module
# A section heading in the left panel.
panels-submodules-heading = SOUS-MODULES
panels-this-submodule-is-in-sync-with = Ce sous-module est synchronisé avec votre dépôt.
panels-this-submodule-is-out-of-sync = Ce sous-module n’est pas synchronisé avec votre dépôt.
panels-your-submodule-directory-has-not-been = Le dossier de votre sous-module n’a pas été initialisé.
panels-this-submodule-has-a-conflict = Ce sous-module a un conflit.
panels-inspect-submodule = Inspecter le sous-module
panels-open-submodule = Ouvrir le sous-module : { $path }
panels-initialize = Initialiser { $path }
panels-update = Mettre à jour { $path }
panels-delete-this-submodule = Supprimer ce sous-module
panels-remove-2 = Supprimer
panels-remove-local-changes-must-be-committed = Supprimer { $path } ? Les modifications locales doivent d’abord être validées, remisées ou sauvegardées.
panels-remove-this-submodule = Supprimer ce sous-module ?
panels-upstream-gone = upstream disparu
panels-hide-in-the-graph = Masquer dans le graphe
panels-show-in-the-graph = Afficher dans le graphe
panels-the-upstream-branch-no-longer-exists = La branche upstream { $upstream } n’existe plus localement. Récupérez avec élagage ou définissez un nouvel upstream.
panels-checked-out = Extraite
panels-double-click-to-open-its-worktree = Double-cliquez pour ouvrir son worktree
panels-double-click-to-check-out-and = Double-cliquez pour extraire et avancer rapidement la branche locale si elle est en retard
panels-double-click-to-checkout = Double-cliquez pour extraire
panels-hide-all =
    { $what ->
        [local] Masquer toutes les branches locales
        [remote] Masquer tous les distants
       *[tag] Masquer toutes les étiquettes
    }
panels-show-all =
    { $what ->
        [local] Afficher toutes les branches locales
        [remote] Afficher tous les distants
       *[tag] Afficher toutes les étiquettes
    }
panels-local = Local
panels-remote = Distant
panels-pull-requests-2 = Pull requests
panels-teams = Équipes
panels-expand-panel-ctrl-j = Déplier le panneau (Ctrl+J)
panels-focus-section = Aller à la section { $section }
panels-restore-sidebar-sections = Restaurer les sections de la barre latérale

## right.rs

panels-no-matching-files = Aucun fichier correspondant.
panels-this-folder-is-empty = Ce dossier est vide.
panels-loading-files = Chargement des fichiers…
panels-all-changes = Toutes les modifications
panels-tracked-changes-only = Modifications suivies uniquement
panels-keep-staged-changes = Conserver les modifications indexées
panels-untracked-files-only = Fichiers non suivis uniquement
panels-include-staged-unstaged-and-untracked-files = Inclure les fichiers indexés, non indexés et non suivis.
panels-new-untracked-files-stay-in-the = Les nouveaux fichiers non suivis restent dans le dossier de travail.
panels-stash-changes-and-new-files-while = Remiser les modifications et les nouveaux fichiers tout en conservant les modifications indexées en place.
panels-leave-tracked-edits-and-the-index = Laisser les modifications suivies et l’index en place.
panels-a-file-with-staged-and-unstaged =
    { "" }
    Un fichier avec des modifications indexées et non indexées apparaît dans les deux comptes.
# $overlap is empty or the note about files counted twice, on a line of its own.
panels-discard-summary =
    { $count ->
        [one] { $count } fichier concerné
       *[other] { $count } fichiers concernés
    }

    Indexés  { $staged }
    Non indexés  { $unstaged }
    Non suivis  { $untracked }{ $overlap }

    Utilisez Annuler ou la sauvegarde d’abandon dans Actions pour récupérer les fichiers.
panels-resolve-the-files-to-keep-the = Résolvez les fichiers pour conserver les modifications réappliquées.
panels-stash-pop-stopped-on-conflicts = La réapplication du stash s’est arrêtée sur des conflits
panels-stash-apply-stopped-on-conflicts = L’application du stash s’est arrêtée sur des conflits
panels-resolve-the-files-on-the-new = Résolvez les fichiers sur la nouvelle branche.
panels-stash-branch-stopped-on-conflicts = La création de branche depuis le stash s’est arrêtée sur des conflits
panels-pull-completed-with-autostash-conflicts = Pull terminé avec des conflits d’autostash
panels-the-upstream-changes-are-on-the = Les modifications de l’upstream sont sur la branche. Résolvez les modifications locales que Git a réappliquées.
panels-other-conflicts-remain = D’autres conflits subsistent
panels-stash-conflicts-resolved = Conflits de stash résolus
# While recovering from a conflict, how many of the paths are in each state. $scope is stash or conflict.
panels-recovery-summary =
    { $scope ->
        [stash] Chemins du stash · non résolus : { $unresolved } · indexés : { $staged } · non indexés : { $unstaged }
       *[conflict] Chemins en conflit · non résolus : { $unresolved } · indexés : { $staged } · non indexés : { $unstaged }
    }
panels-retained-stash = Stash conservé · { $sha } · { $message }
panels-check-stashes-for-the-copy-git = Consultez les stashes pour la copie enregistrée par Git après le conflit.
panels-the-original-stash-is-absent-from = Le stash d’origine est absent de la liste actuelle des stashes.
panels-review-resolved-stash-paths =
    { $count ->
        [one] Vérifiez { $count } chemin résolu et les autres modifications réappliquées avant de valider ou de supprimer le stash.
       *[other] Vérifiez { $count } chemins résolus et les autres modifications réappliquées avant de valider ou de supprimer le stash.
    }
panels-review-stash = Vérifier le stash
panels-dismiss = Ignorer
panels-partially-staged = Partiellement indexé
panels-partially-staged-2 = { $path } (partiellement indexé)
panels-partially-staged-this-file-has-staged =
    { "" }
    Partiellement indexé · Ce fichier a des modifications indexées et non indexées.
panels-collapse-all = Tout replier
panels-expand-all = Tout déplier
panels-file-changes-in-working-directory =
    { $count ->
        [one] { $count } modification de fichier dans le dossier de travail
       *[other] { $count } modifications de fichiers dans le dossier de travail
    }
panels-view-changes = Voir les modifications
panels-back-to-history = Retour à l’historique
panels-move-to-bottom = Déplacer en bas
panels-move-to-right = Déplacer à droite
panels-recompose-with-ai = Recomposer avec l’IA
panels-sorted-by-path-click-to-sort = Trié par chemin (cliquez pour trier par état)
panels-sorted-by-status-click-to-sort = Trié par état (cliquez pour trier par chemin)
panels-path = Chemin
panels-tree = Arborescence
panels-resolve-the-conflicts-or-abort-the = Résolvez les conflits ou abandonnez l’opération avant d’abandonner des modifications.
panels-checking-discard = Vérification des modifications à abandonner…
panels-review-discard = Vérifier l’abandon
panels-discard-all = Tout abandonner
panels-discard-all-changes = Abandonner toutes les modifications ?
panels-cannot-preview-discard = Impossible de prévisualiser l’abandon
panels-check-again = Vérifier à nouveau
panels-close = Fermer
panels-pulled-branch = Branche tirée
panels-stashed-local-changes = Modifications locales remisées
panels-current-changes = Modifications actuelles
panels-stashed-changes = Modifications remisées
panels-discard-all-changes-2 = Abandonner toutes les modifications
# The branch name is drawn right after this text.
panels-file-changes-on-branch =
    { $count ->
        [one] { $count } modification de fichier sur
       *[other] { $count } modifications de fichiers sur
    }
panels-compose-commits-with-ai = Composer des commits avec l’IA
panels-conflicts-in-progress = Conflits en cours
panels-file-conflicts-were-found =
    { $count ->
        [one] Un conflit de fichier a été trouvé
       *[other] { $count } conflits de fichiers ont été trouvés
    }
panels-conflicted-files = Fichiers en conflit ({ $count })
panels-mark-all-resolved = Tout marquer comme résolu
panels-current = Actuel
panels-incoming = Entrant
panels-take-current = Prendre l’actuel ({ $branch })
panels-take-incoming = Prendre l’entrant ({ $branch })
panels-open-in-the-merge-tool = Ouvrir dans l’outil de fusion
panels-mark-resolved = Marquer comme résolu
panels-filter-changed-files = Filtrer les fichiers modifiés
panels-clear = Effacer
# A file list heading while a filter hides some files.
panels-files-shown-of-total = { $label } ({ $shown } sur { $total })
panels-unstaged-files = Fichiers non indexés
panels-stage-all-including-hidden = Indexer toutes les modifications, y compris les fichiers masqués par le filtre
panels-stage-all = Tout indexer
panels-stage-all-changes = Indexer toutes les modifications
panels-no-unstaged-changes = Aucune modification non indexée
panels-no-unstaged-files-match-the-filter = Aucun fichier non indexé ne correspond au filtre
panels-working-directory-clean = Dossier de travail propre
panels-stage-file = Indexer le fichier
panels-staged-files = Fichiers indexés
panels-unstage-all-including-hidden = Désindexer toutes les modifications, y compris les fichiers masqués par le filtre
panels-unstage-all = Tout désindexer
panels-unstage-all-changes = Désindexer toutes les modifications
panels-unstage-file = Désindexer le fichier
panels-no-staged-files-match-the-filter = Aucun fichier indexé ne correspond au filtre
panels-commit = Commit
panels-patch = Patch
panels-stash = Stash
# A check box above the commit message box. The commit button then reads Amend Previous Commit.
panels-amend-previous-commit-option = Amender le commit précédent
panels-generate-a-commit-message-with-ai = Générer un message de commit avec l’IA
panels-review-ai-context = Vérifier le contexte de l’IA…
panels-could-not-generate-a-commit-message = Impossible de générer un message de commit. { $error }
panels-copy-error = Copier l’erreur
panels-ai-settings = Réglages de l’IA
panels-share-your-uncommitted-changes-as-a = Partagez vos modifications non validées dans un fichier .patch, sans pousser de branche. Les fichiers non suivis doivent d’abord être indexés. N’importe qui peut l’appliquer avec GitCraft ou git apply.
panels-stash-title = Titre du stash
panels-name-the-stash-with-ai = Nommer le stash avec l’IA
panels-commit-options = Options de commit
panels-compose-with-ai = Composer avec l’IA
panels-split-your-changes-into-focused-commits = Diviser vos modifications en commits ciblés avec l’IA
panels-explain-the-working-changes-with-ai = Expliquer les modifications en cours avec l’IA
panels-unavailable = Indisponible
panels-git-default-key = Clé par défaut de Git
panels-off = Désactivé
panels-author = Auteur · { $author }
panels-this-amend-keeps-as-the-author = Cet amendement conserve { $author } comme auteur.
panels-signing = Signature · { $signing }
panels-effective-git-signing-configuration-for-this =
    Configuration de signature Git effective pour ce worktree
    { $signing }
panels-reading-git-identity = Lecture de l’identité Git…
panels-push-after-committing = Pousser après validation
panels-co-authors = Coauteurs :
panels-adds-a-co-authored-by-line = Ajoute une ligne Co-authored-by pour chaque personne (séparez-en plusieurs par des virgules)
panels-name-email = Nom <e-mail>, …
panels-skip-git-hooks = Ignorer les hooks Git
panels-add-a-signed-off-by-trailer = Ajouter une ligne Signed-off-by avec votre identité Git
panels-sign-off-dco = Signer (DCO)
panels-amend-message-only = Amender uniquement le message
panels-staged-unstaged-stay =
    { $staged ->
        [one] { $staged } indexé
       *[other] { $staged } indexés
    } · { $unstaged ->
        [one] { $unstaged } non indexé reste
       *[other] { $unstaged } non indexés restent
    }
panels-commit-includes-the-staged-changes-unstaged = Le commit inclut les modifications indexées. Les modifications non indexées et les fichiers non suivis restent dans le dossier de travail.
panels-scope = Portée
panels-waiting-for-git = En attente de Git
panels-no-tracked-changes-for-a-patch = Aucune modification suivie pour un patch
panels-save-patch = Enregistrer le patch
panels-no-changes-in-this-scope = Aucune modification dans cette portée
panels-stash-changes-to-files =
    { $count ->
        [one] Remiser les modifications de { $count } fichier
       *[other] Remiser les modifications de { $count } fichiers
    }
panels-resolve-conflicts-to-commit =
    { $count ->
        [one] Résoudre { $count } conflit pour valider
       *[other] Résoudre { $count } conflits pour valider
    }
panels-commit-and-merge = Valider et fusionner
panels-no-changes-to-commit = Aucune modification à valider
panels-stage-files-to-commit = Indexer des fichiers à valider
panels-type-a-message-to-commit = Saisissez un message à valider
panels-amend-previous-commit = Amender le commit précédent
panels-amend-previous-commit-and-push = Amender le commit précédent et pousser
panels-commit-changes-to-files =
    { $count ->
        [one] Valider les modifications de { $count } fichier
       *[other] Valider les modifications de { $count } fichiers
    }
panels-commit-changes-to-files-and-push =
    { $count ->
        [one] Valider les modifications de { $count } fichier et pousser
       *[other] Valider les modifications de { $count } fichiers et pousser
    }
panels-wait-for-the-running-commit-to = Attendez la fin du commit en cours avant de valider à nouveau.
panels-resolve-and-stage-every-conflicted-file = Résolvez et indexez chaque fichier en conflit avant de valider.
panels-amend-a-published-commit = Amender un commit publié ?
panels-this-commit-is-already-on-its = Ce commit est déjà sur sa branche upstream. L’amender change son identifiant et peut nécessiter un push forcé.
panels-amend-commit = Amender le commit
panels-filter-visible-files = Filtrer les fichiers visibles
panels-retry-folder-load = Réessayer le chargement du dossier
panels-submodule-at = Sous-module à { $commit }
panels-this-path-contains-bytes-outside-utf = Ce chemin contient des octets hors UTF-8 et ne peut pas être ouvert.
panels-loading-commit = Chargement du commit…
# At the top of the commit details, before the short commit SHA.
panels-commit-label = commit :
panels-copy-commit-sha = Copier le SHA du commit
panels-close-esc = Fermer (Échap)
panels-explain-this-commit-with-ai = Expliquer ce commit avec l’IA
panels-verified-signature = Signature vérifiée
panels-bad-signature = Mauvaise signature
panels-valid-signature-unknown-trust = Signature valide, confiance inconnue
panels-expired-signature = Signature expirée
panels-signature-key-expired = Clé de signature expirée
panels-signature-key-revoked = Clé de signature révoquée
panels-signature-could-not-be-checked = La signature n’a pas pu être vérifiée
# In the commit details, when the commit was written. $date is a formatted date and time.
panels-authored-date = écrit le { $date }
panels-based-on = Basé sur
panels-parent = Parent
# A menu with the other parents of a merge commit.
panels-more-parents = +{ $count } de plus
panels-compare-with-2 = Comparer avec
panels-parent-2 = Parent { $number } · { $sha }
panels-delete-reviewed-stash = Supprimer le stash vérifié
panels-delete-the-saved-copy-after-reviewing = Supprimer la copie enregistrée après avoir vérifié ses fichiers
panels-resolve-the-conflicts-first = Résolvez d’abord les conflits
# How many files a commit modified.
panels-modified-count = { $count } modifiés
# How many files a commit added.
panels-added-count = + { $count } ajoutés
# How many files a commit deleted.
panels-deleted-count = − { $count } supprimés
panels-files = Fichiers
panels-include-unchanged-files = Inclure les fichiers inchangés
panels-browse-every-file-in-this-commit = Parcourir tous les fichiers de ce commit, y compris ceux qu’il n’a pas modifiés
panels-loading-files-2 = Chargement des fichiers…
panels-no-file-changes-to-show = Aucune modification de fichier à afficher.
panels-the-stash-or-conflict-state-changed = L’état du stash ou du conflit a changé. Revérifiez-le avant de supprimer.
panels-delete-the-saved-stash-after-reviewing = Supprimer le stash enregistré { $sha } ({ $message }) après avoir vérifié les fichiers réappliqués ?
panels-delete-reviewed-stash-2 = Supprimer le stash vérifié ?
panels-delete-stash = Supprimer le stash
panels-resolve-the-current-conflicts-before-deleting = Résolvez les conflits actuels avant de supprimer le stash enregistré.
panels-compare-with-upstream = Comparer avec l’upstream
panels-viewing-diff-between-a-commit-and = Affichage du diff entre un commit et les modifications en cours
panels-combined-changes = Modifications combinées
panels-viewing-diff-between-2-commits = Affichage du diff entre 2 commits
panels-close-comparison-esc = Fermer la comparaison (Échap)
panels-from = De
panels-to = Vers
panels-working-directory = Dossier de travail
panels-copy = Copier { $sha }
panels-the-upstream-is-a-local-branch = L’upstream est une branche locale.
panels-comparison-uses-a-snapshot-of-fetch = La comparaison utilise un instantané de { $remote }. État du distant au moment de la demande : { $status }
panels-swap-endpoints = Inverser les extrémités
# How many files differ between two compared commits.
panels-files-changed =
    { $count ->
        [one] { $count } fichier modifié
       *[other] { $count } fichiers modifiés
    }
panels-clear-selection-esc = Effacer la sélection (Échap)
panels-selected-commit-actions = Actions sur le commit sélectionné
panels-interactive-rebase = Rebase interactif
panels-drop-commits =
    { $count ->
        [one] Abandonner { $count } commit
       *[other] Abandonner { $count } commits
    }
panels-commits-selected =
    { $count ->
        [one] { $count } commit sélectionné
       *[other] { $count } commits sélectionnés
    }
panels-select-consecutive-commits-to-see-their = Sélectionnez des commits consécutifs pour voir leurs modifications combinées.

## spelling.rs

panels-commit-summary = Résumé du commit
panels-description = Description
panels-no-spelling-suggestions = Aucune suggestion orthographique
