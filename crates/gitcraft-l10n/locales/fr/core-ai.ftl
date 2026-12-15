# Messages des fournisseurs d’IA et des agents de codage (le cœur).
#
# Le français est une traduction de l’anglais. Voir docs/TRANSLATING.md avant de
# modifier un message : un sens différent demande un nouvel identifiant.


## agent_status.rs

core-ai-is-not-valid-json-so-gitcraft = { $file } n’est pas un JSON valide, GitCraft n’y a donc pas touché.
core-ai-claude-codes-settings-are-not-an = Les réglages de Claude Code ne sont pas un objet.
core-ai-claude-codes-hooks-are-not-an = Les hooks de Claude Code ne sont pas un objet.
core-ai-codex-already-runs-another-notify-program = Codex exécute déjà un autre programme de notification, GitCraft l’a donc laissé en place.

## agents.rs

core-ai-untitled-session = (session sans titre)

## ai.rs

core-ai-your-compatible-ai-server = votre serveur d’IA compatible
# Where AI settings live. Use the translated Preferences window title and AI section name. Other AI messages include this one, and GitCraft offers a button to open the settings when an error mentions it.
core-ai-settings = Préférences > IA
core-ai-choose-a-supported-provider-in-preferences = Choisissez un fournisseur pris en charge dans { core-ai-settings }.
core-ai-set-the-api-endpoint-url-in = Définissez l’URL du point de terminaison de l’API dans { core-ai-settings }.
core-ai-enter-a-complete-http-or-https = Saisissez un point de terminaison http:// ou https:// complet dans { core-ai-settings }.
core-ai-use-an-http-or-https-endpoint = Utilisez un point de terminaison HTTP ou HTTPS sans identifiants ni #fragment. Enregistrez la clé d’API séparément.
core-ai-set-a-default-model-in-preferences = Définissez un modèle par défaut dans { core-ai-settings }, ou un modèle imposé pour cette fonction.
core-ai-expected-a-json-object = Objet JSON attendu
core-ai-missing-field = Champ « { $name } » manquant
core-ai-unexpected-field = Champ « { $name } » inattendu
core-ai-expected-an-array = Tableau attendu
core-ai-expected-text = Texte attendu
core-ai-expected-true-or-false = true ou false attendu
core-ai-returned-an-invalid-json-answer-try = { $name } a renvoyé une réponse JSON non valide. Essayez un autre modèle ou mode de réponse dans { core-ai-settings }.
core-ai-returned-an-incomplete-answer-try-another = { $name } a renvoyé une réponse incomplète ({ $error }). Essayez un autre modèle.
core-ai-ai-features-are-turned-off-preferences = Les fonctions d’IA sont désactivées ({ core-ai-settings }).
core-ai-add-your-api-key-in-preferences = Ajoutez votre clé d’API { $name } dans { core-ai-settings }.
core-ai-the-model-declined-this-request = Le modèle a refusé cette requête.
core-ai-the-answer-was-cut-off-try = La réponse a été tronquée. Réessayez avec moins de modifications.
core-ai-request-failed = échec de la requête
core-ai-redirected-the-request-update-the-endpoint = { $name } a redirigé la requête. Mettez à jour le point de terminaison dans { core-ai-settings }.
core-ai-the-ai-response-exceeded-its-10 = La réponse de l’IA a dépassé sa limite de 10 Mo.
core-ai-returned-an-invalid-api-response = { $name } a renvoyé une réponse d’API non valide.
core-ai-rejected-the-size-of-the-request = { $name } a refusé la taille de la requête.
core-ai-rejected-access-check-the-api-key = { $name } a refusé l’accès. Vérifiez la clé d’API et le point de terminaison dans { core-ai-settings }.
core-ai-is-busy-or-its-rate-limit = { $name } est occupé ou sa limite de débit a été atteinte. Réessayez dans un instant.
# An error from an AI provider. $status is the HTTP status code; $message is the provider’s own text.
core-ai-provider-error = Erreur { $provider } { $status } : { $message }
core-ai-choose-a-response-mode-in-preferences = Choisissez un mode de réponse dans { core-ai-settings }.
core-ai-the-answer-was-cut-off-try-2 = La réponse a été tronquée. Réessayez avec moins de modifications ou augmentez la limite de sortie de votre serveur.
core-ai-the-server-could-not-produce-a = Le serveur n’a pas pu produire de réponse prise en charge. Choisissez un mode de réponse dans { core-ai-settings }.
core-ai-the-server-answered-but-did-not = Le serveur a répondu, mais n’a pas passé le test de connexion.
core-ai-connected-to-the-selected-model-answered = Connecté à { $name } — le modèle sélectionné a répondu correctement
core-ai-there-are-no-changes-to-describe = Aucune modification à décrire.
core-ai-provider-default = Valeur par défaut du fournisseur
core-ai-provider-model-instructions-first-request =
    Fournisseur · { $name }
    Modèle · { $model }

    Instructions
    { $instructions }

    Première requête
    { $prompt }
core-ai-the-ai-returned-an-empty-commit = L’IA a renvoyé un résumé de commit vide. Réessayez ou choisissez un autre modèle dans { core-ai-settings }.
core-ai-there-are-no-changes-to-stash = Aucune modification à mettre de côté.
core-ai-there-are-no-changes-to-tracked = Aucune modification de fichiers suivis à expliquer.
core-ai-has-no-changes-compared-with = { $branch } n’a aucune modification par rapport à { $base }.
core-ai-there-are-no-changes-to-compose = Aucune modification à composer en commits.
core-ai-there-are-no-tree-changes-to = Aucune modification d’arborescence à recomposer en commits.
core-ai-has-no-changes-compared-with-2 = { $source } n’a aucune modification par rapport à { $target }.

## ai_cli.rs

core-ai-was-not-found-install-it-or = { $name } est introuvable. Installez-le ou choisissez son exécutable dans { core-ai-settings }.
core-ai-run-codex-login-in-a-terminal = Exécutez `codex login` dans un terminal et choisissez ChatGPT, puis réessayez dans { core-ai-settings }.
core-ai-run-claude-auth-login-in-a = Exécutez `claude auth login` dans un terminal utilisant le même dossier Claude Code, connectez-vous avec votre compte Claude, puis réessayez dans { core-ai-settings }.
core-ai-sign-in-with-github-in-preferences = Connectez-vous avec GitHub dans { core-ai-settings }, ou exécutez `copilot login` avec le même dossier Copilot CLI, puis réessayez.
core-ai-choose-an-absolute-config-folder-in = Choisissez un dossier de configuration absolu dans { core-ai-settings }.
core-ai-choose-an-absolute-executable-path-in = Choisissez un chemin d’exécutable absolu dans { core-ai-settings }.
core-ai-node-js-is-needed-to-run = Node.js est nécessaire pour cette installation npm. Installez-le ou choisissez l’exécutable autonome de la CLI.
core-ai-choose-the-exe-file-in-preferences = Choisissez le fichier .exe de { $name } dans { core-ai-settings }.
core-ai-gitcraft-could-not-write-the-response = GitCraft n’a pas pu écrire le schéma de réponse.
core-ai-update-github-copilot-cli-to-use = Mettez à jour GitHub Copilot CLI pour l’utiliser avec GitCraft.
core-ai-could-not-prepare-a-temporary-folder = Impossible de préparer un dossier temporaire pour la connexion à Copilot.
core-ai-github-copilot-sign-in-did-not = La connexion à GitHub Copilot ne s’est pas terminée. Réessayez ou exécutez `copilot login` dans un terminal.
core-ai-could-not-prepare-a-temporary-folder-2 = Impossible de préparer un dossier temporaire pour la détection.
core-ai-found-a-program-but-it-did = Un programme a été trouvé, mais il ne s’est pas identifié comme { $name }. Choisissez son exécutable manuellement.
core-ai-could-not-prepare-a-temporary-folder-3 = Impossible de préparer un dossier temporaire pour lister les modèles.
core-ai-github-copilot-cli-did-not-return = GitHub Copilot CLI n’a pas renvoyé de liste de modèles.
core-ai-claude-code-did-not-return-a = Claude Code n’a pas renvoyé de liste de modèles. Mettez à jour Claude Code ou saisissez un identifiant de modèle manuellement.
core-ai-codex-did-not-return-a-model = Codex n’a pas renvoyé de liste de modèles.
core-ai-could-not-separate-local-codex-aliases = Impossible de séparer les alias Codex locaux des modèles ChatGPT. Mettez à jour Codex CLI ou saisissez un identifiant de modèle manuellement.
core-ai-the-codex-model-list-did-not = La récupération de la liste des modèles Codex ne s’est pas terminée. Réessayez.
core-ai-could-not-start = Impossible de démarrer { $name }.
core-ai-could-not-send-a-request-to = Impossible d’envoyer une requête à { $name }.
core-ai-did-not-answer-check-your-sign = { $name } n’a pas répondu. Vérifiez votre connexion et la version de la CLI.
core-ai-github-copilot-requested-a-tool-during = GitHub Copilot a demandé un outil lors d’une requête en texte seul.
core-ai-rejected-the-request-check-the-sign = { $name } a refusé la requête. Vérifiez la connexion, la version de la CLI et le modèle sélectionné.
core-ai-github-copilot-cli-did-not-start = GitHub Copilot CLI n’a pas démarré de session.
core-ai-github-copilot-cli-could-not-configure = GitHub Copilot CLI n’a pas pu configurer une session en texte seul.
core-ai-github-copilot-did-not-return-a = GitHub Copilot n’a pas renvoyé de réponse structurée complète. Essayez un ensemble de modifications plus petit ou un autre modèle.
core-ai-gitcraft-could-not-create-a-temporary = GitCraft n’a pas pu créer de dossier temporaire pour la requête IA.
core-ai-codex-returned-an-unreadable-response = Codex a renvoyé une réponse illisible.
core-ai-claude-did-not-return-a-complete = Claude n’a pas renvoyé de réponse structurée complète. Essayez un ensemble de modifications plus petit ou un autre modèle.
core-ai-your-usage-limit-was-reached-try = Votre limite d’utilisation de { $name } a été atteinte. Réessayez plus tard ou choisissez un autre fournisseur dans { core-ai-settings }.
core-ai-update-to-use-it-with-gitcraft = Mettez à jour { $name } pour l’utiliser avec GitCraft, puis réessayez dans { core-ai-settings }.
core-ai-could-not-finish-the-request-check = { $name } n’a pas pu terminer la requête. Vérifiez la connexion et le modèle dans { core-ai-settings }.
core-ai-gitcraft-could-not-start = GitCraft n’a pas pu démarrer { $name }.
core-ai-timed-out-try-again-or-send = { $name } a expiré. Réessayez ou envoyez un ensemble de modifications plus petit.
core-ai-gitcraft-could-not-wait-for = GitCraft n’a pas pu attendre { $name }.
core-ai-could-not-send-the-ai-prompt = Impossible d’envoyer l’invite IA.
core-ai-the-ai-process-did-not-receive = Le processus d’IA n’a pas reçu l’invite complète.
core-ai-could-not-read-the-ai-response = Impossible de lire la réponse de l’IA.
core-ai-the-ai-process-returned-too-much = Le processus d’IA a renvoyé trop de sortie.

## ai_context.rs

core-ai-could-not-read-the-selected-changes = Impossible de lire les modifications sélectionnées pour le contexte de l’IA.
core-ai-the-ai-file-preview-expired-review = L’aperçu des fichiers pour l’IA a expiré. Vérifiez à nouveau les fichiers avant d’envoyer.

## ai_models.rs

core-ai-invalid-ai-endpoint-url = URL de point de terminaison de l’IA non valide.
core-ai-could-not-locate-the-model-list = Impossible de localiser la liste des modèles pour ce point de terminaison.
core-ai-save-your-api-key-first-then = Enregistrez d’abord votre clé d’API { $name }, puis récupérez les modèles.
core-ai-redirected-the-model-request-set-the = { $name } a redirigé la requête des modèles. Définissez le point de terminaison sur l’adresse finale.
core-ai-rejected-access-to-the-model-list = { $name } a refusé l’accès à la liste des modèles. Vérifiez la clé d’API enregistrée.
core-ai-does-not-expose-a-model-list = { $name } n’expose pas de liste de modèles à ce point de terminaison. Vous pouvez tout de même saisir un identifiant de modèle manuellement.
core-ai-returned-http-while-listing-models = { $name } a renvoyé HTTP { $code } lors de la récupération des modèles.
core-ai-returned-a-model-list-larger-than = { $name } a renvoyé une liste de modèles de plus de 4 Mo.
core-ai-did-not-return-a-readable-model = { $name } n’a pas renvoyé de liste de modèles lisible.
core-ai-did-not-return-a-model-list = { $name } n’a pas renvoyé de liste de modèles. Vous pouvez saisir un identifiant de modèle manuellement.
core-ai-the-model-list-did-not-include = La liste des modèles n’incluait pas sa page suivante.
core-ai-the-model-server-returned-the-same = Le serveur de modèles a renvoyé deux fois la même page.
core-ai-the-model-list-exceeded-the-page = La liste des modèles a dépassé la limite de pages. Saisissez un identifiant de modèle manuellement.
core-ai-could-not-read-codex-config = Impossible de lire la configuration de Codex dans { $file } : { $error }
core-ai-invalid-codex-config = La configuration de Codex dans { $file } n’est pas au format TOML valide. GitCraft l’a laissée intacte : { $error }
