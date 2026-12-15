# Messages des services d’hébergement et des comptes (le cœur).
#
# Le français est une traduction de l’anglais. Voir docs/TRANSLATING.md avant de
# modifier un message : un sens différent demande un nouvel identifiant.


## accounts.rs

core-hosting-use-letters-numbers-hyphens-or-underscores = Utilisez des lettres, des chiffres, des tirets ou des traits de soulignement dans le nom de la clé SSH.
core-hosting-an-ssh-passphrase-cannot-contain-line = Une phrase secrète SSH ne peut pas contenir de sauts de ligne ni de caractères NUL.
core-hosting-already-exists = { $file } existe déjà
core-hosting-could-not-generate-the-ssh-key = Impossible de générer la clé SSH. { $message }
core-hosting-the-ssh-key-was-created-start = La clé SSH a été créée. Démarrez votre agent SSH pour l’ajouter. { $error }
core-hosting-choose-an-ssh-public-key-file = Choisissez un fichier de clé publique SSH (.pub).
core-hosting-avatar-response = Le service d’avatars a renvoyé { $status }.

## avatars.rs

core-hosting-the-picture-is-too-large = L’image est trop volumineuse.

## hosting.rs

# Where hosting accounts are connected. Use the translated Preferences window title and Integrations section name.
core-hosting-settings = Préférences > Intégrations
core-hosting-unlock-your-login-keychain-and-allow = Déverrouillez votre trousseau de connexion et autorisez GitCraft à y accéder.
core-hosting-check-access-to-windows-credential-manager = Vérifiez l’accès au Gestionnaire d’identifiants Windows et connectez-vous à votre session Windows.
core-hosting-start-and-unlock-a-secret-service = Démarrez et déverrouillez un trousseau Secret Service dans votre session de bureau.
core-hosting-gitcraft-could-not-access-the-system = GitCraft n’a pas pu accéder au magasin d’identifiants du système. { $advice } ({ $error })
core-hosting-unknown-integration = Intégration inconnue
core-hosting-this-service = ce service
core-hosting-enter-the-public-https-url-of = Saisissez l’URL HTTPS publique de votre instance Forgejo.
core-hosting-forgejo-did-not-accept-the-token = Forgejo n’a pas accepté le jeton. Générez un jeton d’accès personnel dans Paramètres > Applications sur cette instance.
core-hosting-the-address-did-not-return-a = L’adresse n’a renvoyé aucun compte Forgejo. Vérifiez l’URL de l’instance, y compris son chemin de proxy.
core-hosting-connect-first-preferences-integrations = Connectez d’abord { $service } ({ core-hosting-settings }).
core-hosting-the-integration-sign-in-was-refreshed = La connexion à l’intégration a été actualisée. Réessayez l’action.
core-hosting-invalid-service-url = URL de service non valide
core-hosting-invalid-http-method = Méthode HTTP non valide
core-hosting-http-scheduler-closed = Planificateur HTTP fermé
core-hosting-the-hosting-service-redirected-this-authenticate = Le service d’hébergement a redirigé cette requête authentifiée. Mettez à jour son adresse configurée ; les identifiants n’ont pas été transmis.
core-hosting-the-service-did-not-accept-the = Le service n’a pas accepté les identifiants. Reconnectez-vous dans { core-hosting-settings }.
core-hosting-could-not-read-the-hosting-response = Impossible de lire la réponse du service d’hébergement.
core-hosting-the-hosting-response-exceeded-its-10 = La réponse du service d’hébergement a dépassé sa limite de 10 Mo ; restreignez la requête.
# Added after an HTTP 403 error from a hosting service: "403: Forbidden - the token may be missing a permission".
core-hosting-the-token-may-be-missing-a = le jeton peut manquer d’une permission
core-hosting-the-request-timed-out = La requête a expiré.
core-hosting-the-request-contains-an-invalid-address = La requête contient une adresse ou un en-tête non valide.
core-hosting-tls-verification-failed-check-the-server = La vérification TLS a échoué. Vérifiez le certificat du serveur et le magasin de confiance du système.
core-hosting-dns-lookup-failed-check-the-server = La résolution DNS a échoué. Vérifiez le nom d’hôte du serveur.
core-hosting-the-proxy-connection-failed-check-the = La connexion au proxy a échoué. Vérifiez les réglages de proxy du système.
core-hosting-the-server-connection-failed-check-the = La connexion au serveur a échoué. Vérifiez l’adresse et la connexion.
core-hosting-the-server-response-could-not-be = La réponse du serveur n’a pas pu être lue.
core-hosting-the-service-is-rate-limited-until = Le service est limité en débit jusqu’à { $time }. Réessayez ensuite.
core-hosting-token-accepted = jeton accepté
core-hosting-git-credential-manager-timed-out = Git Credential Manager a expiré.
core-hosting-does-not-support-browser-sign-in = { $service } ne prend pas en charge la connexion par navigateur. Utilisez un jeton d’accès personnel.
core-hosting-git-credential-manager-is-unavailable-install = Git Credential Manager est indisponible. Installez-le pour votre plateforme ou collez un jeton d’accès.
core-hosting-the-sign-in-was-cancelled = La connexion a été annulée.
core-hosting-the-github-cli-gh-isnt-installed = La CLI GitHub (gh) n’est pas installée.
core-hosting-the-github-cli-isnt-signed-in = La CLI GitHub n’est pas connectée (exécutez `gh auth login`).
core-hosting-specify-a-connected-gitea-forgejo-or = Indiquez un service Gitea, Forgejo ou Codeberg connecté.
core-hosting-choose-a-server-remote-for-this = Choisissez un distant serveur pour cette branche avant de démarrer une pull request.
core-hosting-the-upstream-must-point-to-a = L’upstream doit pointer vers une branche.
core-hosting-the-push-remote-is-not-a = Le distant de push n’est pas un service d’hébergement pris en charge.

## hosting_api.rs

core-hosting-the-repository-service-returned-a-url = Le service du dépôt a renvoyé une URL en dehors du chemin d’API Forgejo configuré.
core-hosting-enter-a-github-repository-as-owner = Saisissez un dépôt GitHub sous la forme propriétaire/dépôt.
core-hosting-enter-the-name-of-an-existing = Saisissez le nom d’une branche de destination existante.
core-hosting-enter-a-patch-filename-ending-in = Saisissez un nom de fichier de patch se terminant par .patch. Utilisez des lettres, des chiffres, des points, des tirets ou des traits de soulignement.
core-hosting-choose-an-active-github-repository-with = Choisissez un dépôt GitHub actif à visibilité privée.
core-hosting-github-did-not-confirm-the-signed = GitHub n’a pas confirmé le compte connecté.
core-hosting-github-did-not-confirm-the-signed-2 = GitHub n’a pas confirmé le nom du compte connecté.
core-hosting-github-did-not-confirm-the-repository = GitHub n’a pas confirmé l’identité du dépôt.
core-hosting-choose-a-private-repository-that-you = Choisissez un dépôt privé dont vous êtes propriétaire ou administrateur et dans lequel vous pouvez écrire.
core-hosting-github-did-not-confirm-the-destination = GitHub n’a pas confirmé la branche de destination.
core-hosting-a-file-with-that-name-already = Un fichier portant ce nom existe déjà sur la branche de destination.
core-hosting-the-signed-in-account-repository-or = Le compte connecté, le dépôt ou l’extrémité de la branche a changé. Revérifiez le patch avant de le téléverser.
core-hosting-github-accepted-the-request-but-did = GitHub a accepté la requête mais n’a renvoyé aucun lien de commit. Vérifiez la branche de destination avant de réessayer.
core-hosting-connect-a-named-account-to-filter = Connectez un compte nommé pour filtrer par auteur ou relecteur.
core-hosting-choose-a-commit-with-a-full = Choisissez un commit avec un hash Git complet.
core-hosting-pipeline = Pipeline #{ $id }
core-hosting-this-hosting-service-does-not-publish = Ce service d’hébergement ne publie pas les vérifications de commit via GitCraft.
core-hosting-this-hosting-service-does-not-support = Ce service d’hébergement ne prend pas en charge l’extraction de pull request.
core-hosting-resolve-merge-conflicts-on-the-hosting = Résolvez les conflits de fusion sur le service d’hébergement.
core-hosting-the-hosting-service-is-checking-mergeability = Le service d’hébergement vérifie la possibilité de fusion. Actualisez pour vérifier à nouveau.
core-hosting-the-hosting-service-is-waiting-for = Le service d’hébergement attend des revues ou vérifications requises.
core-hosting-the-hosting-service-reports-that-this = Le service d’hébergement signale que cette pull request ne peut pas encore être fusionnée.
core-hosting-the-merge-request-needs-approval = La merge request nécessite une approbation.
core-hosting-rebase-the-source-branch-before-merging = Rebasez la branche source avant de fusionner.
core-hosting-the-hosting-service-reports-an-unmet = Le service d’hébergement signale une exigence de fusion non satisfaite. Vérifiez-la dans le navigateur.
core-hosting-the-hosting-service-reports-a-blocking = Le service d’hébergement signale une vérification de fusion bloquante. Vérifiez-la dans le navigateur.
core-hosting-this-hosting-service-does-not-support-2 = Ce service d’hébergement ne prend pas en charge les pull requests.
core-hosting-draft-pull-requests-cannot-be-merged = Les pull requests en brouillon ne peuvent pas être fusionnées.
core-hosting-this-pull-request-is-closed = Cette pull request est fermée.
core-hosting-the-pull-request-has-no-available = La pull request n’a aucun dépôt source ou commit disponible. Actualisez-la ou ouvrez-la dans le navigateur.
core-hosting-the-azure-repository-has-no-project = Le dépôt Azure n’a pas de projet.
core-hosting-invalid-work-item-continuation = Continuation d’élément de travail non valide
core-hosting-the-service-returned-a-repeated-work = Le service a renvoyé une page d’éléments de travail répétée.
core-hosting-set-your-azure-devops-organization-or = Définissez votre organisation ou collection Azure DevOps dans { core-hosting-settings }.
core-hosting-choose-an-issue-tracker = Choisissez un gestionnaire de tickets
core-hosting-this-repositorys-remote-isnt-on-a = Le distant de ce dépôt n’est pas sur un service connecté.
core-hosting-creating-issues-isnt-available-for-this = La création de tickets n’est pas disponible pour ce service.
core-hosting-not-supported-for-this-service = Non pris en charge pour ce service
core-hosting-this-pull-request-already-has-a = Cette pull request a déjà une merge request en cours.
core-hosting-stopped-waiting-for-the-rebase-the = Attente du rebase interrompue. Le serveur peut encore terminer le rebase en file d’attente ; aucune fusion n’a été envoyée par cette opération.
core-hosting-the-server-rebase-is-still-running = Le rebase côté serveur est toujours en cours. Actualisez la pull request avant de fusionner.
core-hosting-the-merge-request-source-or-target = La source ou la cible de la merge request a changé pendant le rebase. Actualisez-la avant de fusionner.
core-hosting-the-server-could-not-rebase-this = Le serveur n’a pas pu rebaser cette merge request : { $error }
core-hosting-the-server-did-not-report-a = Le serveur n’a signalé ni rebase terminé ni commit source. Actualisez avant de fusionner.
core-hosting-a-custom-squash-message-requires-the = Un message de squash personnalisé nécessite la stratégie Squash et doit tenir dans 64 Kio.
core-hosting-the-pull-request-source-is-invalid = La source de la pull request n’est pas valide. Actualisez-la avant de fusionner.
core-hosting-this-service-uses-its-configured-server = Ce service utilise sa stratégie de fusion par défaut configurée sur le serveur. Actualisez la pull request et sélectionnez Par défaut du serveur.
core-hosting-the-server-did-not-confirm-the = Le serveur n’a pas confirmé la fusion.
core-hosting-choose-a-supported-merge-method = Choisissez une méthode de fusion prise en charge.
core-hosting-merge-cancelled-before-it-was-sent = Fusion annulée avant son envoi.
core-hosting-the-server-has-not-confirmed-the = Le serveur n’a pas confirmé la fusion. Actualisez la pull request pour voir son état.
core-hosting-this-hosting-service-does-not-support-3 = Ce service d’hébergement ne prend pas en charge les revues de pull request via GitCraft.
# A team asked to review a pull request.
core-hosting-team-reviewer = Équipe { $team }
core-hosting-the-pull-request-must-be-open = La pull request doit être ouverte pour soumettre une revue.
core-hosting-review-the-selected-line-message-or = Vérifiez la ligne, le message ou les noms de relecteurs sélectionnés et réessayez.
core-hosting-invalid-gitlab-endpoint = Point de terminaison GitLab non valide.
core-hosting-gitlab-did-not-confirm-the-review = GitLab n’a pas confirmé la mise à jour de la revue.
core-hosting-the-merge-request-must-be-open = La merge request doit être ouverte pour soumettre une revue.
core-hosting-the-review-decision-was-saved-the = La décision de revue a été enregistrée. Le commentaire de synthèse n’a pas pu être publié : { $error }
core-hosting-gitlab-did-not-return-an-available = GitLab n’a renvoyé aucune version de diff disponible.
core-hosting-the-file-is-no-longer-in = Le fichier n’est plus dans le diff.
core-hosting-review-comparison-changed = Le dépôt ou la comparaison de la pull request a changé. Actualisez la revue avant de l’envoyer.
core-hosting-the-pull-request-source-changed-after = La source de la pull request a changé après la revue. Actualisez-la avant de fusionner.
core-hosting-the-hosting-service-has-not-confirmed = Le service d’hébergement n’a pas confirmé la fusion de cette pull request.
core-hosting-the-merged-source-is-different-from = La source fusionnée diffère du commit relu. Vérifiez la branche avant de la supprimer.
core-hosting-the-source-branch-cannot-be-safely = La branche source ne peut pas être identifiée en toute sécurité.
core-hosting-the-pull-request-is-no-longer = La pull request n’est plus ouverte dans le dépôt relu.
core-hosting-choose-a-different-existing-target-branch = Choisissez une autre branche cible existante dans ce dépôt.
core-hosting-the-source-commit-is-unavailable = Le commit source est indisponible.
core-hosting-the-current-base-commit-is-unavailable = Le commit de base actuel est indisponible.
core-hosting-the-requested-base-commit-is-unavailable = Le commit de base demandé est indisponible.
core-hosting-this-pull-request-cannot-be-retargeted = Cette pull request ne peut pas être reciblée ici.
core-hosting-the-source-or-a-base-branch = La source ou une branche de base a changé après la revue. Revérifiez la pull request.
core-hosting-a-connected-service-stopped-unexpectedly-other = Un service connecté s’est arrêté de façon inattendue ; d’autres résultats sont disponibles.
core-hosting-could-not-load-pipeline-details-for = { $service } n’a pas pu charger les détails du pipeline pour certaines merge requests.
core-hosting-doesnt-host-repositories = { $service } n’héberge pas de dépôts.
core-hosting-doesnt-accept-ssh-keys-from-other = { $service } n’accepte pas les clés SSH d’autres applications ; copiez la clé et collez-la sur sa page.

## pagination.rs

core-hosting-this-result-cursor-expired-refresh-the = Ce curseur de résultats a expiré ; actualisez la collection.
core-hosting-the-collection-exceeded-its-two-minute = La collection a dépassé sa limite de deux minutes ; actualisez la collection.
core-hosting-too-many-active-result-cursors-refresh = Trop de curseurs de résultats actifs ; actualisez ou restreignez la collection.
core-hosting-this-provider-needs-a-composite-result = Ce fournisseur nécessite un curseur de résultats composite.
core-hosting-the-collection-exceeded-its-two-minute-2 = La collection a dépassé sa limite de deux minutes ; restreignez la requête.
core-hosting-the-service-exceeded-1000-result-pages = Le service a dépassé 1 000 pages de résultats ; restreignez la requête.
core-hosting-the-service-repeated-a-pagination-url = Le service a répété une URL de pagination ; les résultats peuvent être incomplets.
core-hosting-the-collection-exceeded-its-64-mb = La collection a dépassé sa limite de 64 Mo ; restreignez la requête.
core-hosting-the-service-changed-its-pagination-format = Le service a changé son format de pagination.
core-hosting-the-service-returned-a-pagination-url = Le service a renvoyé une URL de pagination sur un autre hôte ; les identifiants n’ont pas été transmis.
core-hosting-the-service-repeated-or-exceeded-its = Le service a répété ou dépassé ses pages de résultats.
core-hosting-the-collection-exceeded-its-two-minute-3 = La collection a dépassé sa limite de deux minutes ; actualisez ou restreignez la requête.
core-hosting-the-service-repeated-a-pagination-url-2 = Le service a répété une URL de pagination.
core-hosting-result-cursors-exceeded-their-memory-budget = Les curseurs de résultats ont dépassé leur limite de mémoire ; actualisez ou restreignez la requête.
core-hosting-too-many-active-result-cursors-refresh-2 = Trop de curseurs de résultats actifs ; actualisez une collection après expiration des curseurs plus anciens.

## publishing.rs

core-hosting-configure-the-server-or-organization-in = Configurez le serveur ou l’organisation dans { core-hosting-settings }.
core-hosting-missing-hosting-account = Compte d’hébergement manquant
# Where to publish a repository: the personal account, listed with organizations.
core-hosting-personal-account = { $name } (personnel)
core-hosting-missing-github-account = Compte GitHub manquant
core-hosting-missing-gitlab-account = Compte GitLab manquant
core-hosting-choose-a-supported-hosting-service = Choisissez un service d’hébergement pris en charge.
# A repository visibility choice.
core-hosting-inherited-from-the-project = Héritée du projet
# A repository visibility choice.
core-hosting-private = Privé
# A repository visibility choice.
core-hosting-internal = Interne
# A repository visibility choice.
core-hosting-public = Public
core-hosting-repository-names-may-contain-letters-numbers = Les noms de dépôt peuvent contenir des lettres, des chiffres, des tirets, des traits de soulignement et des points.
core-hosting-this-destination-does-not-support-the = Cette destination ne prend pas en charge la visibilité de dépôt sélectionnée.
core-hosting-this-destination-does-not-support-repository = Cette destination ne prend pas en charge les descriptions de dépôt.
core-hosting-choose-a-valid-organization = Choisissez une organisation valide.
core-hosting-choose-a-valid-gitlab-group = Choisissez un groupe GitLab valide.
core-hosting-the-service-created-the-repository-but = Le service a créé le dépôt mais n’a renvoyé aucune URL de clone. Vérifiez votre compte avant de réessayer.
core-hosting-the-created-repository-returned-an-invalid = Le dépôt créé a renvoyé une URL non valide. Vérifiez votre compte avant de réessayer.
core-hosting-the-created-repository-returned-an-unexpected = Le dépôt créé a renvoyé une URL inattendue. Vérifiez votre compte avant de réessayer.
core-hosting-the-created-repository-belongs-to-a = Le dépôt créé appartient à une autre collection Azure.
core-hosting-the-created-repository-url-is-outside = L’URL du dépôt créé est en dehors de l’instance Forgejo configurée. Vérifiez le réglage de l’URL publique de Forgejo.
core-hosting-enter-a-valid-remote-name = Saisissez un nom de distant valide.
core-hosting-the-checked-out-branch-or-commit = La branche ou le commit extrait a changé. Fermez ce panneau et vérifiez la branche avant de publier.
core-hosting-the-selected-account-workspace-or-project = Le compte, l’espace de travail ou le projet sélectionné n’est plus disponible.
core-hosting-check-your-account-for-the-repository =
    { $error }
    Vérifiez votre compte pour le dépôt avant de réessayer ; une réponse perdue peut survenir après la création.
# $visibility is public, internal or private.
core-hosting-the-service-created-but-did-not =
    { $visibility ->
        [public] Le service a créé { $url } mais n’a pas confirmé la visibilité publique demandée. Vérifiez l’accès au dépôt avant de vous connecter ou de pousser.
        [internal] Le service a créé { $url } mais n’a pas confirmé la visibilité interne demandée. Vérifiez l’accès au dépôt avant de vous connecter ou de pousser.
       *[private] Le service a créé { $url } mais n’a pas confirmé la visibilité privée demandée. Vérifiez l’accès au dépôt avant de vous connecter ou de pousser.
    }
core-hosting-that-remote-already-exists-choose-another = Ce distant existe déjà. Choisissez un autre nom ou utilisez l’onglet URL.
core-hosting-the-remote-url-changed-review-it = L’URL du distant a changé. Vérifiez-la avant de pousser.
core-hosting-the-branch-was-pushed-but-its = La branche a été poussée, mais son upstream n’a pas pu être enregistré : { $message }
core-hosting-the-hosted-repository-was-created-at = Le dépôt hébergé a été créé à { $url }, mais la configuration ne s’est pas terminée. { $error }
core-hosting-the-local-repository-was-created-publishing = Le dépôt local a été créé. La publication ne s’est pas terminée. { $error }
