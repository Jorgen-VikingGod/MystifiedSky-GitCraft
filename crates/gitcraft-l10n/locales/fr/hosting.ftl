# Pull requests, tickets, revues et Launchpad.
#
# Le français est une traduction de l’anglais. Voir docs/TRANSLATING.md avant de
# modifier un message : un sens différent demande un nouvel identifiant.


## hosting.rs

hosting-check-permissions-or-reconnect = Vérifiez les permissions ou reconnectez-vous
hosting-connection-check-failed = Échec de la vérification de la connexion
hosting-some-results-are-unavailable = Certains résultats sont indisponibles
hosting-results-unavailable = Résultats indisponibles
hosting-changes-requested = Modifications demandées
hosting-review-needed = Revue nécessaire
hosting-checks-blocked = Vérifications bloquées
hosting-merge-blocked = Fusion bloquée
hosting-ready = Prête
hosting-drafts = Brouillons
hosting-status-unavailable = État indisponible
hosting-unknown-repository = Dépôt inconnu
hosting-reviewer-unavailable = Relecteur indisponible
hosting-no-reviewers-requested = Aucun relecteur demandé
hosting-pull-request-stack = Pile de pull requests · #{ $number }
hosting-dependents = Dépendantes
hosting-parent = Parente
hosting-review-base-change = Vérifier le changement de base…
hosting-close = Fermer
hosting-the-pull-request-changed-refresh-launchpad = La pull request a changé. Actualisez le Launchpad et revérifiez sa pile.
hosting-change-the-base-of-pull-request = Changer la base de la pull request #{ $number } ?
hosting-source-current-base-new-base =
    { $title }

    Source · { $source }
    { $source_sha }

    Base actuelle · { $current_base }
    { $current_base_sha }

    Nouvelle base · { $requested_base }
    { $requested_base_sha }
hosting-change-base = Changer la base
hosting-pull-request-base-updated = Base de la pull request mise à jour.
hosting-github-accepted-the-base-update-launchpad = GitHub a accepté la mise à jour de la base. Le Launchpad actualise les extrémités des branches actuelles.
hosting-saved-views = Vues enregistrées
hosting-save-current-view = Enregistrer la vue actuelle…
hosting-rename = Renommer { $name }
hosting-delete = Supprimer { $name }
hosting-delete-the-saved-launchpad-view = Supprimer la vue enregistrée du Launchpad « { $name } » ?
hosting-delete-saved-view = Supprimer la vue enregistrée
hosting-delete-view = Supprimer la vue
hosting-rename-view = Renommer la vue
hosting-save-view = Enregistrer la vue
hosting-view-name = Nom de la vue
hosting-a-saved-view-already-uses-this = Une vue enregistrée utilise déjà ce nom.
hosting-this-saved-view-is-no-longer = Cette vue enregistrée n’est plus disponible.
hosting-use-up-to-48-characters-on = Utilisez jusqu’à 48 caractères sur une seule ligne.
hosting-merged = #{ $number } fusionnée
hosting-its-pull-request-was-merged-click = Sa pull request a été fusionnée. Cliquez pour l’ouvrir.
hosting-this-repositorys-remote-is-outside-the = Le distant de ce dépôt est en dehors des services d’hébergement configurés.
hosting-loading = Chargement…
# A section heading in the left panel for GitLab, in capitals where the language has them.
hosting-merge-requests-heading = MERGE REQUESTS
# A section heading in the left panel.
hosting-pull-requests-heading = PULL REQUESTS
hosting-start-a-pull-request = Démarrer une pull request
hosting-closed = Fermée
hosting-created-by-me = Créées par moi
hosting-merged-2 = Fusionnées
hosting-open = Ouvertes
hosting-review-requested = Revue demandée
# Tooltip on a pull request in the left panel: its source and target branches, then who opened it.
hosting-pull-request-tip =
    { $source } → { $target }
    par { $author }
hosting-view-on = Voir sur { $service }
hosting-view-pull-request = Voir la pull request
hosting-load-more-pull-requests = Charger plus de pull requests
hosting-loading-more = Chargement de la suite…
# A section heading in the left panel.
hosting-issues-heading = TICKETS
hosting-no-matching-pull-requests = Aucune pull request correspondante.
hosting-no-matching-pull-requests-on-the = Aucune pull request correspondante sur les pages chargées.
hosting-view-issue = Voir le ticket
hosting-start-an-agent-session = Démarrer une session d’agent
hosting-create-branch-for-this-issue = Créer une branche pour ce ticket
hosting-view-issue-in = Voir le ticket dans { $service }
hosting-load-more-issues = Charger plus de tickets
hosting-no-open-issues = Aucun ticket ouvert.
hosting-branch-name = Nom de la branche
hosting-create-a-branch-for = Créer une branche pour { $issue }
hosting-create-and-checkout = Créer et extraire
# A section heading; the number of checks may follow in brackets.
hosting-checks = Vérifications
hosting-loading-checks = Chargement des vérifications…
hosting-no-checks-were-reported = Aucune vérification signalée.
hosting-refresh-checks = Actualiser les vérifications
hosting-this-branchs-remote-is-outside-the = Le distant de cette branche est en dehors des services d’hébergement configurés.
hosting-close-esc = Fermer (Échap)
hosting-open-in-browser = Ouvrir dans le navigateur
hosting-server-default = Par défaut du serveur
hosting-merge-without-squashing = Fusionner sans squash
hosting-merge-commit = Commit de fusion
hosting-squash-and-merge = Squasher et fusionner
hosting-rebase-and-merge = Rebaser et fusionner
hosting-fast-forward = Avance rapide
hosting-rebase-with-merge-commit = Rebaser avec commit de fusion
hosting-merge = Fusionner
hosting-draft-pull-requests-cannot-be-merged = Les pull requests en brouillon ne peuvent pas être fusionnées.
hosting-wants-to-merge = souhaite fusionner
# Between two branch names drawn as pills: <source branch> into <target branch>.
hosting-into-target-branch = dans
# Before how long ago the pull request was updated, which is drawn after it in another color.
hosting-updated = · mis à jour
hosting-draft = Brouillon
hosting-check-out-this-pull-request-s = Extraire le commit source exact de cette pull request en mode HEAD détachée
hosting-checkout = Extraire { $source }
hosting-merge-pull-request = Fusionner la pull request
hosting-server-default-strategy = stratégie par défaut du serveur
hosting-merge-2 = Fusionner #{ $number } ?
hosting-this-merges-into-on-the-server = Cela fusionne { $source } dans { $target } sur le serveur ({ $method }).
hosting-refresh-merge-status = Actualiser l’état de fusion
hosting-delete-remote-source-branch = Supprimer la branche source distante
hosting-delete-local-source-branch = Supprimer la branche source locale
hosting-squash-commit-message = Message du commit squash
hosting-leave-blank-to-use-the-server = Laissez vide pour utiliser la valeur par défaut du serveur
hosting-the-hosting-service-did-not-provide = Le service d’hébergement n’a fourni aucune méthode de fusion disponible. Vérifiez dans le navigateur.
hosting-no-description = Aucune description.
# The heading above the comments of a pull request or issue.
hosting-comments-heading = COMMENTAIRES
hosting-leave-a-comment = Laisser un commentaire
hosting-comment = Commentaire
hosting-loading-comments = Chargement des commentaires…
hosting-no-comments-yet = Aucun commentaire pour l’instant.
hosting-load-more-comments = Charger plus de commentaires
hosting-retry = Réessayer
hosting-review = Revue
hosting-loading-review = Chargement de la revue…
hosting-no-reviewers-requested-2 = Aucun relecteur demandé.
hosting-requested-reviewers = Relecteurs demandés · { $reviewers }
hosting-comma-separated-usernames = Noms d’utilisateur séparés par des virgules
hosting-request-review = Demander une revue
hosting-review-message = Message de revue
hosting-approve = Approuver
hosting-request-changes = Demander des modifications
hosting-choose-a-file = Choisissez un fichier
hosting-changed-file = Fichier modifié
hosting-select-this-line-for-an-inline = Sélectionnez cette ligne pour un commentaire en ligne
hosting-showing-the-first-1-500-diff = Affichage des 1 500 premières lignes du diff. Ouvrez la pull request dans votre navigateur pour vérifier les lignes suivantes.
# $side is RIGHT for the new version of the file, LEFT for the old one.
hosting-comment-on-line =
    { $side ->
        [RIGHT] Commenter la ligne { $number } (nouvelle)
       *[other] Commenter la ligne { $number } (ancienne)
    }
hosting-inline-comment = Commentaire en ligne
hosting-post-inline-comment = Publier le commentaire en ligne
# After the author of a review comment on a line of code.
hosting-comment-line-number = · ligne { $line }
hosting-review-updated = Revue mise à jour.
hosting-the-repository-s-destination-remote-changed = Le distant de destination du dépôt a changé. Rouvrez la pull request.
hosting-delete-merged-source-local = Supprimer { $branch } de ce clone si elle correspond encore au commit fusionné ?
hosting-delete-merged-source-remote = Supprimer { $branch } du dépôt source si elle correspond encore au commit fusionné ?
hosting-delete-branch = Supprimer la branche
hosting-delete-merged-branch = Supprimer la branche fusionnée ?
hosting-the-hosting-service-did-not-return = Le service d’hébergement n’a renvoyé aucun dépôt source HTTPS vérifié.
hosting-the-source-branch-name-is-invalid = Le nom de la branche source n’est pas valide.
hosting-could-not-confirm-that-is-safe = Impossible de confirmer que { $source } peut être supprimée sans risque de { $repository }.
hosting-deleted-from-the-source-repository = { $name } supprimée du dépôt source
hosting-issue = Ticket
hosting-this-issue-is-no-longer-open = Ce ticket n’est plus ouvert.
hosting-opened-by = ouvert par
hosting-this-pull-request-stacks-on-so = Cette pull request s’empile sur #{ $number } ({ $title }), elle cible donc { $source }.
hosting-no-template = Aucun modèle
hosting-choose-a-pull-request-template = Choisissez un modèle de pull request
hosting-continue = Continuer
hosting-template = Modèle
hosting-into-branch = Vers la branche
hosting-title = Titre
hosting-description = Description
hosting-create-as-a-draft = Créer en brouillon
hosting-the-branch-is-pushed-first-if = La branche est d’abord poussée si le distant ne la possède pas encore.
hosting-start-a-pull-request-from = Démarrer une pull request depuis { $branch }
hosting-write-with-ai = Rédiger avec l’IA
hosting-create-pull-request = Créer la pull request
hosting-creating-pull-request = Création de la pull request…
hosting-created = #{ $number } créée : { $title }
hosting-check-out-pull-request = Extraire la pull request #{ $number } ?
hosting-gitcraft-will-check-out-the-pull =
    GitCraft extraira le commit source de la pull request en mode HEAD détachée dans :
    { $path }
hosting-check-out = Extraire
hosting-the-selected-repository-is-no-longer = Le dépôt sélectionné n’est plus ouvert.
hosting-open-the-pull-request-s-destination = Ouvrez le dépôt de destination de la pull request dans GitCraft avant de l’extraire.
hosting-launchpad = Launchpad
hosting-refresh = Actualiser
hosting-refreshing = Actualisation…
hosting-local-work = Travail local
hosting-all = Tout
hosting-issues = Tickets
hosting-pull-requests = Pull requests
hosting-search-title-repository-person-label-or = Rechercher un titre, dépôt, personne, libellé ou numéro
hosting-clear = Effacer
hosting-all-providers = Tous les fournisseurs
hosting-authored-by-me = Écrits par moi
hosting-review-requested-from-me = Revue demandée de ma part
hosting-assigned-to-me = Assignés à moi
hosting-any-role = Tous les rôles
hosting-all-workspaces = Tous les espaces de travail
hosting-by-attention = Par attention
hosting-by-repository = Par dépôt
hosting-by-reviewer = Par relecteur
hosting-flat-list = Liste plate
hosting-comfortable = Confortable
hosting-compact = Compacte
hosting-back-to-active = Retour à l’actif
hosting-snoozed = En veille ({ $count })
hosting-some-workspace-repositories-could-not-be = Certains dépôts de l’espace de travail n’ont pas pu être lus. Actualisez pour réessayer.
hosting-could-not-read-this-workspace-refresh = Impossible de lire cet espace de travail. Actualisez pour réessayer.
hosting-matching-workspace-repositories = Dépôts correspondants de l’espace de travail…
hosting-loaded-results-shown =
    { $shown ->
        [one] { $shown } résultat chargé sur { $total }
       *[other] { $shown } résultats chargés sur { $total }
    }
hosting-connect-a-hosting-or-issue-tracking = Connectez un compte d’hébergement ou de suivi de tickets pour voir vos pull requests et vos tickets ici.
hosting-open-accounts = Ouvrir les comptes
hosting-retrying = Nouvelle tentative…
hosting-retry-2 = Réessayer { $service }
hosting-account-settings = Réglages du compte
hosting-no-snoozed-items-match-this-view = Aucun élément en veille ne correspond à cette vue.
hosting-loading-results = Chargement des résultats…
hosting-no-loaded-results-match-these-filters = Aucun résultat chargé ne correspond à ces filtres.
hosting-some-connected-services-could-not-return = Certains services connectés n’ont pas pu renvoyer de résultats.
hosting-no-open-issues-assigned-to-you = Aucun ticket ouvert ne vous est assigné.
hosting-nothing-needs-you-right-now = Rien ne requiert votre attention pour l’instant.
hosting-view-pull-request-stack = Voir la pile de pull requests
hosting-checks-passed = Vérifications réussies
hosting-checks-pending = Vérifications en attente
hosting-checks-failed = Vérifications échouées
hosting-checks-unavailable = Vérifications indisponibles
hosting-open-check-details = { $checks } · Ouvrir les détails des vérifications
hosting-issue-actions = Actions du ticket
hosting-pull-request-actions = Actions de la pull request
hosting-copy-link = Copier le lien
hosting-open-in-browser-2 = Ouvrir dans le navigateur
hosting-open-pull-request = Ouvrir la pull request
hosting-check-out-2 = Extraire…
hosting-view-stack = Voir la pile
hosting-move-to-active = Déplacer vers l’actif
hosting-unpin = Désépingler
hosting-pin = Épingler
hosting-snooze-for-24-hours = Mettre en veille 24 heures
hosting-snooze-for-7-days = Mettre en veille 7 jours
hosting-snooze-until-updated = Mettre en veille jusqu’à mise à jour
hosting-pinned-pull-requests = Pull requests épinglées
hosting-pinned-issues = Tickets épinglés
hosting-pull-requests-2 = Pull requests
hosting-pull-requests-3 = Pull requests de { $repository }
# A heading in the Launchpad above the issues of one repository.
hosting-repository-issues = Tickets de { $repository }
hosting-issues-assigned-to-you = Tickets qui vous sont assignés
hosting-checking-account-connections = Vérification des connexions aux comptes…
hosting-loading-results-from-connected-services = Chargement des résultats des services connectés…
hosting-looking-for-a-matching-repository = Recherche d’un dépôt correspondant…
hosting-load-more-results = Charger plus de résultats
hosting-could-not-load-all-launchpad-results = { $service } n’a pas pu charger tous les résultats du Launchpad.
hosting-connect-an-integration = Connecter une intégration
hosting-select-an-integration = Sélectionner une intégration
hosting-is-in-draft = { $repository }#{ $number } est en brouillon
hosting-no-pull-requests = Aucune pull request
hosting-reviewed-file = Marquer comme vérifié
hosting-saved-review-count =
    { $total ->
        [one] Fichiers vérifiés dans ce profil : { $reviewed } sur { $total } fichier chargé
       *[other] Fichiers vérifiés dans ce profil : { $reviewed } sur { $total } fichiers chargés
    }
