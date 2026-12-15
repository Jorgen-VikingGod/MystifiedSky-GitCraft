# Commandes (palette de commandes et raccourcis clavier) et menus contextuels.
#
# Le français est une traduction de l’anglais. Voir docs/TRANSLATING.md avant de
# modifier un message : un sens différent demande un nouvel identifiant.


## commands.rs

commands-select-a-commit-before-creating-a = Sélectionnez un commit avant de créer une étiquette.
commands-git-signs-all-tags = Git signe toutes les étiquettes
commands-git-signs-annotated-tags = Git signe les étiquettes annotées
commands-git-tag-signing-is-off = La signature des étiquettes Git est désactivée
commands-gits-default-key = Clé par défaut de Git
commands-commit-signing-on-open =
    Commit { $sha }
    { $summary }

    Signature à l’ouverture · { $signing }
commands-the-local-branch-is-no-longer = La branche locale { $name } n’est plus disponible.
commands-has-no-upstream-branch-configured = { $name } n’a aucune branche upstream configurée.
commands-the-upstream-is-missing-locally-fetch = L’upstream { $upstream } est absent localement. Récupérez son distant ou mettez à jour l’upstream de la branche.
commands-unresolved-gitlink-conflict = Conflit de lien Git non résolu
commands-no-checkout = Aucune extraction
commands-checkout-has-local-changes = L’extraction a des modifications locales
commands-checkout-is-clean = L’extraction est propre
commands-checkout-status-unavailable = État de l’extraction indisponible
commands-path-configured-url-recorded-in-parent =
    Chemin  { $file }
    URL configurée  { $url }

    Enregistré dans le HEAD parent  { $recorded }
    Indexé dans l’index parent  { $staged }
    Extrait  { $checked_out }
    { $status }
commands-submodule-details = Détails du sous-module
commands-leave-empty-to-inspect-only = Laissez vide pour inspecter seulement
commands-new-remote-url = Nouvelle URL distante
commands-close = Fermer
commands-review-url-change = Vérifier le changement d’URL
commands-git-will-also-synchronize-the-remote = Git synchronisera aussi l’URL distante de ce sous-module enregistré.
commands-git-will-use-the-new-url = Git utilisera la nouvelle URL la prochaine fois que ce sous-module sera initialisé.
commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Actuelle
    { $url }

    Nouvelle
    { $new_url }

    { $sync }
    La révision enregistrée et les fichiers de travail restent inchangés.
commands-review-submodule-url-change = Vérifier le changement d’URL du sous-module
commands-update-url = Mettre à jour l’URL
commands-copied-to-clipboard = Copié dans le presse-papiers
# $kind is what the name is for: branch or tag.
commands-name-already-exists =
    { $kind ->
        [branch] La branche { $name } existe déjà.
       *[tag] L’étiquette { $name } existe déjà.
    }
commands-create-branch-2 = Créer une branche
commands-create-branch-here = Créer une branche ici
commands-branch-name = Nom de la branche
commands-create-annotated-tag = Créer une étiquette annotée
commands-create-tag-2 = Créer une étiquette
commands-reading-the-target-commit-and-tag = Lecture du commit cible et des réglages de signature des étiquettes…
commands-annotation-message = Message d’annotation
commands-annotation-message-optional = Message d’annotation (facultatif)
commands-tag-name = Nom de l’étiquette
commands-enter-an-annotation-message = Saisissez un message d’annotation.
commands-new-branch-name = Nom de la nouvelle branche
commands-rename = Renommer { $name }
commands-rename-2 = Renommer
commands-create-branch-from-stash = Créer une branche depuis le stash
commands-stash-changes-and-keep-staged = Remiser les modifications et conserver l’index
commands-stash-untracked-files-only-2 = Remiser uniquement les fichiers non suivis
commands-stash-changes = Remiser les modifications
commands-stash-title-optional = Titre du stash (facultatif)
commands-set-an-upstream-branch-before-pulling = Définissez une branche upstream avant de tirer.
commands-choose-the-remote-branch-this-local = Choisissez la branche distante depuis laquelle cette branche locale doit tirer.
commands-choose-upstream = Choisir l’upstream
commands-set-an-upstream-branch = Définir une branche upstream ?
commands-compare-with-upstream = Comparer avec l’upstream
commands-reading-the-local-and-upstream-branch = Lecture des extrémités des branches locale et upstream…
commands-fetch-a-remote-to-list-its = Récupérez un distant pour lister ses branches.
commands-stop-tracking = Arrêter de suivre
commands-remote-branch-2 = Branche distante
commands-choose-an-upstream-for = Choisissez un upstream pour { $branch }.
commands-authors = Auteurs
commands-name-or-email-one-per-line = Nom ou e-mail, un par ligne
commands-committer-date-from-utc = Date de commit à partir de (UTC)
commands-committer-date-through-utc = Date de commit jusqu’à (UTC)
commands-file-or-folder-path = Chemin de fichier ou de dossier
commands-changes-containing = Modifications contenant
commands-added-or-removed-lines-matching-a = Lignes ajoutées ou supprimées correspondant à une expression régulière
commands-added-or-removed-text = Texte ajouté ou supprimé
commands-content-search = Recherche de contenu
commands-filter-commit-history = Filtrer l’historique des commits
commands-search-the-selected-branches-across-their = Recherchez dans tout l’historique des branches sélectionnées. Saisissez un auteur par ligne pour correspondre à l’un d’eux.
commands-save-filter = Enregistrer le filtre…
commands-enter-at-least-one-history-filter = Saisissez au moins un filtre d’historique avant d’enregistrer.
commands-saved-filters = Filtres enregistrés…
commands-apply-filters = Appliquer les filtres
commands-filter-name = Nom du filtre
commands-save-and-apply = Enregistrer et appliquer
commands-save-history-filter = Enregistrer le filtre d’historique
commands-enter-a-filter-name-of-1 = Saisissez un nom de filtre de 1 à 80 caractères.
commands-that-name-already-exists-choose-another = Ce nom existe déjà. Choisissez un autre nom ou supprimez le filtre enregistré.
commands-saved-filter = Filtre enregistré
commands-filters-are-saved-for-this-repository = Les filtres sont enregistrés pour ce dépôt.
commands-saved-history-filters = Filtres d’historique enregistrés
commands-delete-saved-filter = Supprimer le filtre enregistré
commands-apply-filter = Appliquer le filtre
commands-remote-details = Détails du distant · { $name }
commands-reading-remote-destinations = Lecture des destinations distantes…
commands-fetch = Récupérer
commands-tracking-branches = Branches suivies
commands-no-local-branches-track-this-remote = Aucune branche locale ne suit ce distant.
commands-current = Actuelle
commands-tracks = suit
commands-missing-locally = Absent localement
commands-edit-remote = Modifier le distant
commands-fetch-url = URL de récupération
commands-name = Nom
commands-push-url = URL de push
commands-use-gits-configured-default = Utiliser la valeur par défaut configurée de Git
commands-save = Enregistrer
commands-enter-a-fetch-url = Saisissez une URL de récupération.
commands-remove = Supprimer { $name } ?
commands-remove-2 = Supprimer
commands-the-remote-and-its-remote-tracking = Le distant et ses branches de suivi distant sont retirés de ce dépôt. Rien ne change sur le serveur.
commands-create-a-new-branch-from = Créer une nouvelle branche depuis { $start }
commands-create-this-as-a-new-branch = Créer ceci comme nouvelle branche à partir du commit extrait
commands-folder-for-the-worktree = Dossier du worktree
commands-branch = Branche
commands-existing-branch-or-a-new-branch = branche existante, ou nom de nouvelle branche
commands-a-worktree-is-a-second-working = Un worktree est un second dossier de travail pour le même dépôt, avec sa propre branche extraite.
commands-create-worktree = Créer le worktree
commands-checking-the-folder-and-branch = Vérification du dossier et de la branche…
commands-worktree-already-exists = Le worktree existe déjà
commands-edit-details = Modifier les détails
commands-open-worktree = Ouvrir le worktree
commands-lock = Verrouiller
commands-lock-worktree = Verrouiller le worktree
commands-message-optional = Message (facultatif) :
commands-checking-the-folder-and-its-git = Vérification du dossier et de son état Git…
commands-review-worktree-removal = Vérifier la suppression du worktree
commands-could-not-check-worktree = Impossible de vérifier le worktree
commands-this-worktree-is-locked-unlock-it =
    Ce worktree est verrouillé. Déverrouillez-le depuis le menu Worktrees avant de le supprimer.

    { $path }
commands-worktree-is-locked = Le worktree est verrouillé
commands-the-worktree-folder-is-missing-only =
    Le dossier du worktree est introuvable. Seul son enregistrement obsolète sera supprimé.

    { $path }
commands-the-git-link-is-missing-the =
    Le lien Git est absent. Le dossier et ses fichiers seront conservés.

    { $path }
commands-unresolved-conflicts = { " " }· Conflits non résolus
commands-staged-unstaged-untracked-deleting-these-changes =
    { $staged ->
        [one] { $staged } indexé
       *[other] { $staged } indexés
    } · { $unstaged ->
        [one] { $unstaged } non indexé
       *[other] { $unstaged } non indexés
    } · { $untracked ->
        [one] { $untracked } non suivi
       *[other] { $untracked } non suivis
    }{ $conflicts }

    Supprimer ces modifications nécessite une confirmation distincte de suppression forcée.
commands-no-staged-unstaged-or-untracked-changes = Aucune modification indexée, non indexée ou non suivie. Le dossier et ses fichiers, y compris les fichiers ignorés, seront supprimés.
commands-remove-registration = Supprimer l’enregistrement
commands-remove-worktree = Supprimer le worktree
commands-remove-worktree-2 = Supprimer le worktree ?
commands-the-branch-will-be-kept =
    { $intro }

    La branche sera conservée.
commands-also-delete-the-branch = Supprimer aussi la branche { $branch }
commands-also-delete-from-the-remote = Supprimer aussi { $upstream } du distant
commands-save-or-discard-open-editor-changes = Enregistrez ou abandonnez les modifications d’éditeur ouvertes dans le worktree avant de le supprimer.
commands-local-branch-will-also-be-deleted =
    { "" }

    La branche locale { $branch } sera aussi supprimée.
commands-remote-branch-will-also-be-deleted = { " " }La branche distante { $remote_branch } sera aussi supprimée.
commands-this-worktree-has-local-changes-force =
    Ce worktree a des modifications locales. La suppression forcée efface définitivement le dossier et tous les fichiers dans :

    { $path }

    Les modifications indexées, non indexées, les fichiers non suivis et les fichiers ignorés de ce dossier seront perdus. Validez ou sauvegardez tout ce que vous voulez conserver avant de continuer.{ $branches }
commands-force-remove = Supprimer de force
commands-force-remove-worktree = Supprimer de force le worktree ?
commands-path = Chemin
commands-remote-url = URL distante
commands-reading-revisions-and-working-tree = Lecture des révisions et de l’arbre de travail…
commands-initialize-gitflow = Initialiser Gitflow
commands-update-gitflow-config = Mettre à jour la configuration Gitflow
commands-main-master = Branche principale (main/master)
commands-develop = Branche de développement (develop)
commands-feature-prefix = Préfixe des fonctionnalités
commands-release-prefix = Préfixe des versions
commands-hotfix-prefix = Préfixe des correctifs
commands-version-tag-prefix = Préfixe des étiquettes de version
commands-changing-these-prefixes-will-cause-any = Changer ces préfixes fera ignorer par Gitflow les branches existantes qui utilisent d’autres préfixes.
# $kind is the Gitflow branch type: feature, release or hotfix.
commands-gitflow-name =
    { $kind ->
        [feature] Nom de la fonctionnalité
        [release] Version à publier
       *[hotfix] Version du correctif
    }
# $kind is the Gitflow branch type: feature, release or hotfix.
commands-gitflow-start =
    { $kind ->
        [feature] Démarrer une fonctionnalité
        [release] Démarrer une version
       *[hotfix] Démarrer un correctif
    }
# $kind is the Gitflow branch type: feature, release or hotfix.
commands-gitflow-finish-named =
    { $kind ->
        [feature] Terminer la fonctionnalité · { $name }
        [release] Terminer la version · { $name }
       *[hotfix] Terminer le correctif · { $name }
    }
commands-delete-branch = Supprimer la branche
commands-tag-message = Message de l’étiquette
commands-tag-message-2 = message de l’étiquette
commands-review-finish = Vérifier la fin
commands-gitflow-finish-unavailable = Fin Gitflow indisponible
commands-review-gitflow-finish = Vérifier la fin Gitflow · { $name }
commands-source =
    Source · { $branch }
    { $sha }
commands-previously-merged-into =
    { "" }

    Déjà fusionnée dans { $branch }
commands-merge-into =
    { "" }

    Fusionner dans { $branch }
    { $sha }
# $kind is the Gitflow branch type: feature, release or hotfix.
commands-gitflow-finish =
    { $kind ->
        [feature] Terminer la fonctionnalité
        [release] Terminer la version
       *[hotfix] Terminer le correctif
    }
commands-reuse-tag-at =
    { "" }
    Réutiliser l’étiquette { $tag } sur { $existing }
commands-create-annotated-tag-on-the-merge =
    { "" }
    Créer l’étiquette annotée { $tag } sur le résultat de la fusion.
commands-delete-the-source-branch-after-the =
    { "" }

    Supprimer la branche source après la réussite des fusions.
commands-keep-the-source-branch =
    { "" }

    Conserver la branche source.
commands-optimize-local-git-data-rebuild-the = Optimisez les données Git locales, reconstruisez le graphe des commits ou nettoyez les branches de suivi distant obsolètes.
commands-run-garbage-collection = Exécuter le ramasse-miettes
commands-run-git-garbage-collection = Exécuter le ramasse-miettes Git ?
commands-git-may-remove-unreachable-objects-according = Git peut supprimer les objets inaccessibles selon son délai d’expiration configuré. Les branches nommées, les étiquettes et les entrées de stash restent disponibles.
commands-run-maintenance = Exécuter la maintenance
commands-write-commit-graph = Écrire le graphe des commits
commands-fetch-and-prune-remotes = Récupérer et élaguer les distants
commands-add-a-remote-before-fetching-history = Ajoutez un distant avant de récupérer l’historique.
commands-fetch-500-more-commits = Récupérer 500 commits de plus
commands-fetch-all-history = Récupérer tout l’historique
commands-download-filtered-objects = Télécharger les objets filtrés
commands-this-repository-already-has-complete-history = Ce dépôt a déjà un historique complet.
commands-choose-how-much-to-download-full = Choisissez la quantité à télécharger. L’historique complet ou les objets filtrés peuvent être volumineux.
commands-no-discarded-changes-to-recover = Aucune modification abandonnée à récupérer.
commands-backup = Sauvegarde
commands-recover-discarded-changes = Récupérer les modifications abandonnées
commands-restores-the-files-and-staging-from = Restaure les fichiers et l’indexation depuis cette sauvegarde. Si vos modifications actuelles se chevauchent, Git peut refuser la restauration ou signaler des conflits.
commands-restore = Restaurer
commands-after = Après
commands-before = Avant
commands-compare = Comparer
commands-compare-two-versions-of-a-series = Comparez deux versions d’une série de commits, par exemple avant et après un rebase.
commands-no-commits-to-compare = Aucun commit à comparer.
commands-compare-commit-ranges-2 = Comparer des plages de commits : { $before } → { $after }
commands-search-the-last-200-entries = Rechercher dans les 200 dernières entrées
commands-pattern-for-example-psd-or-assets = Motif (par exemple *.psd ou assets/**)
commands-track = Suivre
commands-track-with-git-lfs = Suivre avec Git LFS
commands-checking-the-local-cache = Vérification du cache local…
commands-git-lfs-cache = Cache Git LFS
commands-git-lfs-found-no-cached-objects = Git LFS n’a trouvé aucun objet en cache éligible au nettoyage.
commands-git-lfs-found-cached-totaling-older =
    { $path }

    Git LFS a trouvé { $count ->
        [one] { $count } objet en cache
       *[other] { $count } objets en cache
    } pour un total de { $size }. Les révisions plus anciennes peuvent devoir télécharger à nouveau ces fichiers.
commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } n’a pas de point de terminaison par lots Git LFS pour vérifier ces sauvegardes. Le cache peut être vérifié ici.
commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    Avant de vider le cache, Git LFS vérifie que chaque candidat est sauvegardé sur { $remote }. Si la vérification échoue, le nettoyage s’arrête.
commands-review-git-lfs-cache-cleanup-2 = Vérifier le nettoyage du cache Git LFS
commands-verify-and-prune = Vérifier et élaguer

## ctxmenu.rs

commands-more-actions = Plus d’actions
commands-reset-to-this-commit = Réinitialiser { $branch } sur ce commit
commands-soft-keep-all-changes = Douce - conserver toutes les modifications
commands-mixed-keep-working-copy-but-reset = Mixte - conserver la copie de travail mais réinitialiser l’index
commands-hard-discard-all-changes = Stricte - abandonner toutes les modifications
commands-reset-to-this-commit-2 = Réinitialiser { $branch } sur ce commit ?
commands-hard-reset-throws-away-all-uncommitted = La réinitialisation stricte supprime toutes les modifications non validées. Annuler peut ramener la branche, mais ne peut pas restaurer le travail abandonné.
commands-reset-hard = Réinitialisation stricte
commands-fast-forward-to = Avancer rapidement { $branch } jusqu’à { $to }
commands-merge-into-2 = Fusionner { $branch } dans { $into }
commands-rebase-onto = Rebaser { $branch } sur { $onto }
commands-push-2 = Pousser { $branch }
commands-move-to-without-a-merge-commit = Déplacer { $branch } vers { $to } sans commit de fusion.
commands-merge-into-git-fast-forwards-when = Fusionner { $branch } dans { $into }. Git avance rapidement lorsque c’est possible.
commands-replay-s-commits-on-top-of = Rejouer les commits de { $branch } par-dessus { $onto }.
commands-send-to-its-configured-push-destination = Envoyer { $branch } vers sa destination de push configurée.
commands-runs-in = { " " }S’exécute dans { $worktree }.
commands-checks-out-in-this-worktree = { " " }Extrait { $branch } dans ce worktree.
commands-updates-the-current-worktree = { " " }Met à jour le worktree actuel.
commands-one-of-the-selected-refs-is = L’une des références sélectionnées n’est plus disponible.
commands-one-of-the-selected-branches-changed = L’une des branches sélectionnées a changé. Vérifiez les branches actuelles et réessayez.
commands-check-out-or-first-to-merge = Extrayez d’abord { $target } ou { $source } pour les fusionner ou les rebaser.
commands-start-a-pull-request-from-into = Démarrer une pull request de { $source } vers { $into }
commands-open-the-pull-request-form-with = Ouvrir le formulaire de pull request avec ces branches sélectionnées.
commands-branch-actions-2 = Actions de branche…
commands-checkout-2 = Extraire { $name }
commands-open-worktree-for = Ouvrir le worktree de { $name }
commands-squash-merge-into = Squasher et fusionner { $branch } dans { $into }
commands-interactive-rebase-onto = Rebase interactif de { $branch } sur { $onto }
commands-push-3 = Pousser { $name }
commands-compare-with-upstream-2 = Comparer avec l’upstream · { $upstream }
commands-pull-fast-forward-only = Tirer { $name } (avance rapide uniquement)
commands-start-a-pull-request-from = Démarrer une pull request depuis { $name }
commands-the-hosting-service = le service d’hébergement
commands-view-pull-request-on = Voir la pull request #{ $number } sur { $host }
commands-copy-link-for-pull-request = Copier le lien de la pull request #{ $number }
commands-explain-branch-changes-preview = Expliquer les modifications de la branche (aperçu)
commands-set-upstream-now-deleted = Définir l’upstream (désormais { $upstream }, supprimé)
commands-set-upstream-now = Définir l’upstream (désormais { $upstream })
commands-create-worktree-from = Créer un worktree depuis { $name }
commands-rename-commit = Renommer le commit
commands-create-tag-here = Créer une étiquette ici
commands-remove-worktree-and-delete = Supprimer le worktree et { $name }…
commands-delete = Supprimer { $name }
commands-delete-2 = Supprimer { $n } ?
commands-delete-3 = Supprimer
commands-the-branch-label-is-removed-you = Le libellé de la branche est retiré. Vous pouvez annuler avec Annuler.
commands-delete-and = Supprimer { $branch } et { $upstream }…
commands-delete-and-2 = Supprimer { $branch } et { $upstream } ?
commands-the-local-branch-is-removed-undo = La branche locale est supprimée (Annuler la restaure) et { $upstream } est supprimée sur le serveur distant pour tout le monde.
commands-delete-both = Supprimer les deux
commands-delete-from-the-remote = Supprimer { $branch } du distant ?
commands-this-removes-the-branch-on-the = Cela supprime la branche sur le serveur distant pour tout le monde.
commands-hide-in-the-graph = Masquer dans le graphe
commands-show-in-the-graph = Afficher dans le graphe
commands-solo = Isoler
commands-stop-soloing-this-branch = Arrêter d’isoler cette branche
commands-pin-to-left = Épingler à gauche
commands-unpin-from-left = Désépingler de la gauche
commands-stop-soloing-all-branches = Arrêter d’isoler toutes les branches
commands-copy-branch-name = Copier le nom de la branche
commands-copy-commit-sha = Copier le SHA du commit
commands-copy-link-to-branch = Copier le lien vers la branche
commands-checkout-the-commit-at = Extraire le commit de { $name }
commands-stop-solo = Arrêter l’isolation
commands-show-annotation = Afficher l’annotation
commands-this-tag-has-no-annotation = Cette étiquette n’a pas d’annotation.
commands-push-to-remote = Pousser { $name } vers le distant
commands-delete-from-remote = Supprimer { $name } du distant
commands-delete-from = Supprimer { $tag } de { $remote } ?
commands-delete-remote-tag = Supprimer l’étiquette distante
commands-this-deletes-the-tag-on-the = Cela supprime l’étiquette sur le distant pour tout le monde. Votre étiquette locale est conservée.
commands-delete-locally = Supprimer { $name } localement
commands-copy-tag-name = Copier le nom de l’étiquette
commands-copy-link-to-this-tag = Copier le lien vers cette étiquette
commands-cherry-pick-commit = Appliquer le commit avec cherry-pick
commands-revert-commit = Inverser le commit
commands-relative-to-parent = Par rapport au parent { $number } : { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } par rapport au parent { $number } ?
commands-cherry-pick-merge-against-parent = Appliquer les modifications de la fusion par rapport au parent { $number } ({ $parent }).
commands-revert-merge-against-parent = Inverser les modifications de la fusion par rapport au parent { $number } ({ $parent }).
commands-cherry-pick = Cherry-pick
commands-revert = Inverser
commands-bisect = Recherche dichotomique
commands-mark-this-commit-good = Marquer ce commit comme bon
commands-mark-this-commit-bad = Marquer ce commit comme mauvais
commands-skip-this-commit = Ignorer ce commit
commands-start-bisect-here-bad = Démarrer la recherche ici (mauvais)
commands-known-good-commit-branch-or-tag = Commit, branche ou étiquette connu comme bon
commands-start-bisect = Démarrer la recherche dichotomique
commands-squash-commits =
    { $count ->
        [one] Squasher { $count } commit
       *[other] Squasher { $count } commits
    }
commands-cherry-pick-commits =
    { $count ->
        [one] Appliquer { $count } commit avec cherry-pick
       *[other] Appliquer { $count } commits avec cherry-pick
    }
commands-checkout-branch = Extraire la branche
commands-checkout-this-commit-detached-head = Extraire ce commit (HEAD détachée)
commands-this-commit = ce commit
commands-create-worktree-from-2 = Créer un worktree depuis
commands-create-annotated-tag-here = Créer une étiquette annotée ici
commands-copy-commit-message = Copier le message du commit
commands-copy-link-to-this-commit = Copier le lien vers ce commit
commands-create-fixup-commit-for-this-commit = Créer un commit de correction pour ce commit
commands-commit-the-currently-staged-changes-as = Valider les modifications actuellement indexées comme correction de « { $summary } » ?
commands-create-fixup = Créer la correction
commands-create-fixup-commit = Créer un commit de correction
commands-rebase-onto-this-commit = Rebaser { $branch } sur ce commit
commands-edit-commit-history = Modifier l’historique des commits
commands-create-patch-from-commit = Créer un patch depuis le commit
commands-share-a-private-patch = Partager un patch privé
commands-push-and-start-a-pull-request = Pousser { $branch } et démarrer une pull request
commands-compare-commit-against-working-directory = Comparer le commit au dossier de travail
commands-copy-branch-name-2 = Copier le nom de la branche : { $name }
commands-pin-to-left-2 = Épingler à gauche : { $name }
commands-unpin-from-left-2 = Désépingler { $name } de la gauche
commands-solo-2 = Isoler : { $name }
commands-select-a-commit-on-the-checked = Sélectionnez un commit sur la branche extraite
commands-interactive-rebase-children-of =
    { $count ->
        [one] Rebase interactif de { $count } enfant de { $sha }
       *[other] Rebase interactif de { $count } enfants de { $sha }
    }
commands-interactive-rebase-from-here = Rebase interactif de { $branch } à partir d’ici
commands-recompose-commits-with-ai =
    { $count ->
        [one] Recomposer { $count } commit à partir d’ici avec l’IA
       *[other] Recomposer { $count } commits à partir d’ici avec l’IA
    }
commands-squash-into-the-commit-below = Squasher dans le commit du dessous
commands-drop-commit = Abandonner le commit
commands-move-commit-up = Déplacer le commit vers le haut
commands-move-commit-down = Déplacer le commit vers le bas
commands-apply-stash = Appliquer le stash
commands-create-branch-from-stash-2 = Créer une branche depuis le stash…
commands-edit-stash-message = Modifier le message du stash
commands-stash-message = Message du stash
commands-delete-stash = Supprimer le stash
commands-delete-this-stash = Supprimer ce stash ?
commands-copy-stash-sha = Copier le SHA du stash
commands-apply-stashed-file = Appliquer le fichier remisé
commands-restore-file-from-this-commit = Restaurer le fichier depuis ce commit
commands-replace-in-the-working-folder-with = Remplacer { $file } dans le dossier de travail par sa version de { $sha } ? Ses modifications actuelles sont conservées comme sauvegarde restaurable depuis Actions.
commands-restore-this-file = Restaurer ce fichier ?
commands-unstage = Désindexer
commands-stage = Indexer
commands-stash-file = Remiser le fichier
commands-discard-changes = Abandonner les modifications
commands-discard-unstaged-changes-to-the-rename = Abandonner les modifications non indexées de { $file } ? Le renommage restera indexé. Vous pouvez annuler.
commands-discard-all-changes-to-you-can = Abandonner toutes les modifications de { $file } ? Vous pouvez annuler.
commands-discard = Abandonner
commands-discard-changes-2 = Abandonner les modifications ?
commands-ignore-this-file = Ignorer ce fichier
commands-ignore-all-files-in = Ignorer tous les fichiers de « { $folder } »
commands-ignore-all-files-with-extension = Ignorer tous les fichiers d’extension { $extension }
commands-ignore = Ignorer
commands-ignore-and-stop-tracking = Ignorer et arrêter de suivre
commands-track-files-with-git-lfs = Suivre les fichiers { $extension } avec Git LFS
commands-create-patch-from-file-changes = Créer un patch à partir des modifications de fichier
commands-delete-file = Supprimer le fichier
commands-delete-file-2 = Supprimer le fichier
commands-delete-this-file = Supprimer ce fichier ?
commands-permanently-delete-from-the-working-directory = Supprimer définitivement { $file } du dossier de travail ? Les contenus non indexés ou non suivis seront perdus. Les modifications indexées sont conservées.
commands-lock-file = Verrouiller le fichier
commands-unlock-file = Déverrouiller le fichier
commands-track-this-extension-and-require-a = Suivre cette extension et exiger un verrou
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Ouvrir dans l’outil de diff externe
commands-open-in-external-merge-tool = Ouvrir dans l’outil de fusion externe
commands-copy-file-path = Copier le chemin du fichier
commands-stage-files =
    { $count ->
        [one] Indexer { $count } fichier
       *[other] Indexer { $count } fichiers
    }
commands-unstage-files =
    { $count ->
        [one] Désindexer { $count } fichier
       *[other] Désindexer { $count } fichiers
    }
commands-stash-files =
    { $count ->
        [one] Remiser { $count } fichier
       *[other] Remiser { $count } fichiers
    }
commands-discard-changes-to-files =
    { $count ->
        [one] Abandonner les modifications de { $count } fichier
       *[other] Abandonner les modifications de { $count } fichiers
    }
commands-discard-all-changes-to-files =
    { $count ->
        [one] Abandonner toutes les modifications de { $count } fichier ? Vous pourrez annuler cette action.
       *[other] Abandonner toutes les modifications de { $count } fichiers ? Vous pourrez annuler cette action.
    }
commands-delete-files =
    { $count ->
        [one] Supprimer { $count } fichier
       *[other] Supprimer { $count } fichiers
    }
commands-delete-these-files = Supprimer ces fichiers ?
commands-permanently-delete-files =
    { $count ->
        [one] Supprimer définitivement { $count } fichier du répertoire de travail ?
       *[other] Supprimer définitivement { $count } fichiers du répertoire de travail ?
    }
commands-delete-files-2 = Supprimer les fichiers
commands-copy-file-paths = Copier les chemins des fichiers
commands-copy-file-contents-to-clipboard = Copier le contenu du fichier dans le presse-papiers
commands-open-in = Ouvrir dans { $editor }
commands-open-file-in-default-program = Ouvrir le fichier dans le programme par défaut
commands-file-history-2 = Historique du fichier
commands-containing-folder-history = Historique du dossier contenant

## keys.rs

commands-repo-actions = Actions du dépôt
commands-navigation = Navigation
commands-command-palette = Palette de commandes
commands-ui = Interface
commands-fetch-all = Tout récupérer
commands-pull = Tirer
commands-push = Pousser
commands-create-branch = Créer une branche
commands-checkout = Extraire
commands-switch-branch = changer de branche
commands-branch-actions = Actions de branche
commands-merge-rebase-fast-forward-compare-branches = fusion rebase avance rapide comparer branches glisser déposer
commands-create-tag = Créer une étiquette
commands-stash = Stash
commands-stash-and-keep-staged-changes = Remiser et conserver les modifications indexées
commands-stash-untracked-files-only = Remiser uniquement les fichiers non suivis
commands-pop-stash = Réappliquer le stash
commands-stage-all-changes = Indexer toutes les modifications
commands-unstage-all-changes = Désindexer toutes les modifications
commands-discard-all-changes = Abandonner toutes les modifications
commands-reset-hard-all = réinitialisation stricte tout
commands-undo = Annuler
commands-redo = Refaire
commands-focus-commit-message = Aller au message de commit
commands-view-working-directory-changes-wip = voir les modifications du dossier de travail wip
commands-search-commits = Rechercher des commits
commands-review-commit-ai-context = Vérifier le contexte IA du commit
commands-file-history = historique du fichier
commands-history = Historique
commands-blame = Blame
commands-open-repo-in-vs-code = Ouvrir le dépôt dans VS Code
commands-command-line-console = console en ligne de commande
commands-open-external-terminal = Ouvrir un terminal externe
commands-folder-explorer-finder = explorateur de dossiers finder
commands-open-in-file-manager = Ouvrir dans le gestionnaire de fichiers
commands-open-in-external-diff-merge-tool = Ouvrir dans l’outil de diff/fusion externe
commands-configure-gitflow = Configurer Gitflow
commands-configure-lfs = configurer lfs
commands-initialize-lfs-on-this-repo = Initialiser LFS sur ce dépôt
commands-prune-lfs-storage = élaguer le stockage lfs
commands-review-git-lfs-cache-cleanup = Vérifier le nettoyage du cache Git LFS
commands-configure-commit-signing = Configurer la signature des commits
commands-gpg-ssh-accounts-identity = gpg ssh comptes identité
commands-add-remote = Ajouter un distant
commands-set-upstream = Définir l’upstream
commands-add-a-new-worktree = Ajouter un nouveau worktree
commands-add-submodule = Ajouter un sous-module
commands-compare-commit-ranges = Comparer des plages de commits
commands-repository-maintenance = Maintenance du dépôt
commands-go-to-head = Aller à HEAD
commands-go-to-line = Aller à la ligne
commands-next-change = Modification suivante
commands-previous-change = Modification précédente
commands-fetch-more-repository-history = Récupérer plus d’historique du dépôt
commands-recover-commits-from-reflog = Récupérer des commits depuis le reflog
commands-clean-up-local-branches = Nettoyer les branches locales
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello connecter
commands-integrations = Intégrations
commands-sparse-checkout = Extraction partielle
commands-new-tab = Nouvel onglet
commands-close-tab = Fermer l’onglet
commands-reopen-closed-tab = Rouvrir l’onglet fermé
commands-open-tabs-list = Ouvrir la liste des onglets
commands-jump-to-the-next-open-tab = Aller à l’onglet ouvert suivant
commands-jump-to-the-previous-open-tab = Aller à l’onglet ouvert précédent
commands-move-tab-left = Déplacer l’onglet vers la gauche
commands-reorder-rearrange = réordonner réarranger
commands-move-tab-right = Déplacer l’onglet vers la droite
commands-select-tab-1 = Sélectionner l’onglet 1
commands-select-tab-2 = Sélectionner l’onglet 2
commands-select-tab-3 = Sélectionner l’onglet 3
commands-select-tab-4 = Sélectionner l’onglet 4
commands-select-tab-5 = Sélectionner l’onglet 5
commands-select-tab-6 = Sélectionner l’onglet 6
commands-select-tab-7 = Sélectionner l’onglet 7
commands-select-tab-8 = Sélectionner l’onglet 8
commands-select-tab-9 = Sélectionner l’onglet 9
commands-open-repo = Ouvrir un dépôt
commands-search-for-a-repository-to-open = Rechercher un dépôt à ouvrir
commands-clone-repo = Cloner un dépôt
commands-init-repo = Initialiser un dépôt
commands-initialize-create = initialiser créer
commands-open-workspaces = Ouvrir les espaces de travail
commands-manage-workspaces = Gérer les espaces de travail
commands-workspace-group-repositories-create-delete-expor = espace de travail groupe dépôts créer supprimer exporter
commands-open-repo-management = Ouvrir la gestion des dépôts
commands-repositories-favorites-recent-fetch-all-pull = dépôts favoris récents tout récupérer tout tirer
commands-open-favorite-repo-1 = Ouvrir le dépôt favori 1
commands-open-favorite-repo-2 = Ouvrir le dépôt favori 2
commands-open-favorite-repo-3 = Ouvrir le dépôt favori 3
commands-open-favorite-repo-4 = Ouvrir le dépôt favori 4
commands-open-favorite-repo-5 = Ouvrir le dépôt favori 5
commands-open-favorite-repo-6 = Ouvrir le dépôt favori 6
commands-open-favorite-repo-7 = Ouvrir le dépôt favori 7
commands-open-favorite-repo-8 = Ouvrir le dépôt favori 8
commands-open-favorite-repo-9 = Ouvrir le dépôt favori 9
commands-toggle-command-palette = Afficher ou masquer la palette de commandes
commands-toggle-left-panel = Afficher ou masquer le panneau de gauche
commands-toggle-commit-details-panel = Afficher ou masquer le panneau des détails du commit
commands-in-app-terminal-command-line-console = terminal intégré console en ligne de commande
commands-toggle-terminal-panel = Afficher ou masquer le panneau du terminal
commands-new-terminal-tab = Nouvel onglet de terminal
commands-close-terminal-tab = Fermer l’onglet de terminal
commands-next-terminal-tab = Onglet de terminal suivant
commands-previous-terminal-tab = Onglet de terminal précédent
commands-select-terminal-tab-1 = Sélectionner l’onglet de terminal 1
commands-select-terminal-tab-2 = Sélectionner l’onglet de terminal 2
commands-select-terminal-tab-3 = Sélectionner l’onglet de terminal 3
commands-select-terminal-tab-4 = Sélectionner l’onglet de terminal 4
commands-select-terminal-tab-5 = Sélectionner l’onglet de terminal 5
commands-select-terminal-tab-6 = Sélectionner l’onglet de terminal 6
commands-select-terminal-tab-7 = Sélectionner l’onglet de terminal 7
commands-select-terminal-tab-8 = Sélectionner l’onglet de terminal 8
commands-select-terminal-tab-9 = Sélectionner l’onglet de terminal 9
commands-increase-zoom = Zoom avant
commands-decrease-zoom = Zoom arrière
commands-reset-zoom = Réinitialiser le zoom
commands-toggle-toolbar-labels = Afficher ou masquer les libellés de la barre d’outils
commands-toggle-menus-in-title-bar = Afficher ou masquer les menus dans la barre de titre
commands-switch-theme = Changer de thème
commands-switch-to-profile = Passer au profil
commands-keyboard-shortcuts = Raccourcis clavier
commands-preferences-options = préférences options
commands-settings = Réglages
commands-activity-log = Journal d’activité
commands-logs = journaux
commands-filter-the-left-panel = Filtrer le panneau de gauche
commands-toggle-full-screen = Afficher ou masquer le plein écran
commands-global = Global
commands-repository = Dépôt
commands-terminal = Terminal
commands-open-a-repository-first = Ouvrez d’abord un dépôt
commands-open-a-files-changes-first = Ouvrez d’abord les modifications d’un fichier
commands-external-comparison-of-saved-commits-ranges = La comparaison externe de commits, plages et stashes enregistrés n’est pas disponible. Utilisez le diff intégré pour cette sélection.
commands-there-is-no-favorite-repository = Il n’y a pas de dépôt favori { $number }.
commands-editor-ide = { $group } éditeur ide
commands-open-repo-in = Ouvrir le dépôt dans { $name }
commands-local-branch = branche locale
commands-remote-branch = branche distante
commands-tag = étiquette
commands-current-choice = actuelle
commands-workspace = Espace de travail
commands-workspace-repositories =
    { $count ->
        [one] { $count } dépôt
       *[other] { $count } dépôts
    }
commands-local = Local
commands-remote = Distant
commands-branches = Branches
commands-tags = Étiquettes
commands-files = Fichiers
commands-search-for-commands-and-actions-e = Rechercher des commandes et des actions (par ex. Ouvrir un dépôt)
commands-search-for-a-branch-to-checkout = Rechercher une branche à extraire
commands-choose-the-source-branch = Choisir la branche source
commands-choose-the-target-branch-or-tag = Choisir la branche ou l’étiquette cible
commands-search-for-a-file-to-view = Rechercher un fichier pour voir son historique / blame
commands-search-for-a-file-to-view-2 = Rechercher un fichier pour voir qui a fait quoi (son blame)
commands-search-for-a-theme-to-switch = Rechercher un thème vers lequel basculer
commands-search-for-a-profile-to-switch = Rechercher un profil vers lequel basculer
commands-search-for-a-workspace-to-open = Rechercher un espace de travail à ouvrir
commands-loading-files = Chargement des fichiers…
commands-no-matches = Aucun résultat
commands-filter-shortcuts-f = Filtrer les raccourcis ({ $menu } + F)
commands-preview-default-for = Aperçu de la valeur par défaut pour { $command }
commands-reset = Réinitialiser
commands-press-keys = Appuyez sur les touches…
commands-click-then-press-the-new-keys = Cliquez, puis appuyez sur les nouvelles touches (Échap annule, Retour arrière supprime)
commands-same-scope-conflict = Conflit de même portée
commands-context-overlap = Chevauchement de contexte
commands-available-throughout-gitcraft-including-its-text = Disponible dans tout GitCraft, y compris ses champs de texte.
commands-available-throughout-gitcraft-when-a-text = Disponible dans tout GitCraft quand aucun champ de texte n’est actif.
commands-requires-an-open-repository-editor-shortcuts = Nécessite un dépôt ouvert. Les raccourcis de l’éditeur sont prioritaires quand leur panneau gère la touche.
commands-controls-the-built-in-terminal-for = Contrôle le terminal intégré du dépôt actif.
commands-also-assigned-to =
    { $scope }
    { $hint }

    Également assigné à
    { $others }
commands-no-shortcut = Aucun raccourci
commands-default = Par défaut · { $shortcut }
commands-restore-default = Restaurer la valeur par défaut
commands-cancel = Annuler
commands-default-also-assigned-to = Valeur par défaut également assignée à { $overlaps }
commands-built-in = Intégré
commands-select-a-graph-row = Sélectionner une ligne du graphe
commands-stage-or-unstage-the-file-in = Indexer ou désindexer le fichier dans le diff
commands-save-file-edits = Enregistrer les modifications du fichier
commands-custom-shortcuts-need-ctrl-alt-or = Les raccourcis personnalisés nécessitent Ctrl, Alt ou la touche de modification de la plateforme (ou une touche F).
# Keys in the keyboard shortcuts list; translate only "or".
commands-arrow-keys-or-j-k = ↑ / ↓ ou J / K
# The Home and End keys, named as the keyboard labels them.
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = Sélectionner la première ou la dernière ligne chargée du graphe
commands-clear-the-graph-selection-or-close = Effacer la sélection du graphe ou fermer la vue active
commands-commit-from-the-summary-or-description = Valider depuis le résumé ou la description
commands-discard-review-details =
    { $prompt }

    { $items }
commands-discard-inverse-preview =
    Modifications qui seront appliquées à { $file } (+ rétablit une ligne, - la supprime)

    { $changes }
commands-discard-preview-limited = L’aperçu a été abrégé. L’action porte sur toute la sélection.
commands-select-the-line-in-the-file-editor = Sélectionner la ligne dans l’éditeur de fichiers, puis la suivante
commands-insert-a-line-below-or-above-in-the = Insérer une ligne en dessous ou au-dessus dans l’éditeur de fichiers
commands-indent-or-outdent-lines-in-the-file = Augmenter ou réduire le retrait des lignes dans l’éditeur de fichiers
commands-expand-or-shrink-the-selection-in-the = Étendre ou réduire la sélection dans l’éditeur de fichiers
commands-discard-inverse-with-mode =
    L’abandon de ces lignes dans { $file } annule aussi la modification suivante du mode du fichier.
    { $mode }

    Lignes à rétablir (+) ou à supprimer (-)
    { $changes }
