# Messages des fichiers, worktrees, mises à jour, lancement d’outils, terminaux et réglages (le cœur).
#
# Le français est une traduction de l’anglais. Voir docs/TRANSLATING.md avant de
# modifier un message : un sens différent demande un nouvel identifiant.


## discard_backups.rs

core-system-could-not-identify-the-discarded-changes = Impossible d’identifier les modifications abandonnées.
core-system-choose-a-gitcraft-discard-backup = Choisissez une sauvegarde d’abandon GitCraft.
core-system-this-discard-backup-is-no-longer = Cette sauvegarde d’abandon n’est plus disponible.
core-system-could-not-read-the-files-in = Impossible de lire les fichiers de cette sauvegarde de restauration.
core-system-there-are-no-files-in-this = Cette sauvegarde de restauration ne contient aucun fichier.
core-system-the-files-have-changed-since-the = Les fichiers ont changé depuis la restauration. Enregistrez ces modifications avant de récupérer cette sauvegarde.
core-system-an-untracked-file-would-be-overwritten = Un fichier non suivi serait écrasé. Déplacez-le avant de récupérer cette sauvegarde.
core-system-could-not-reset-the-working-files =
    { $message }
    Impossible de réinitialiser les fichiers de travail après l’échec de la récupération : { $detail }
    La sauvegarde est toujours disponible.

## external.rs

core-system-could-not-start = Impossible de démarrer { $program } : { $error }
core-system-choose-an-editor-executable = Choisissez un exécutable d’éditeur.
core-system-the-executable-was-not-found-browse = L’exécutable est introuvable. Parcourez jusqu’à son chemin complet ou utilisez une commande du PATH.
core-system-this-editor-has-no-launcher-on = Cet éditeur n’a pas de lanceur sur cette plateforme.
core-system-via-launch-services-use-open-sample = { $app } via Launch Services. Utilisez Ouvrir l’exemple pour vérifier.
core-system-the-launcher-was-not-found-on = Le lanceur { $cmd } est introuvable dans le PATH. Choisissez un exécutable personnalisé si l’éditeur est installé.
core-system-could-not-create-a-temporary-folder = Impossible de créer un dossier temporaire : { $error }
core-system-could-not-write-the-sample-file = Impossible d’écrire le fichier d’exemple : { $error }
core-system-the-temporary-folder-path-is-not = Le chemin du dossier temporaire n’est pas un UTF-8 valide.
core-system-choose-the-editor-executable-in-preferences = Choisissez l’exécutable de l’éditeur dans Préférences > Outils externes.
core-system-choose-a-supported-editor-in-preferences = Choisissez un éditeur pris en charge dans Préférences > Outils externes.
core-system-editor-launcher-wasnt-found = Le lanceur d’éditeur { $cmd } est introuvable.
core-system-editor-launcher-wasnt-found-choose-its = Le lanceur d’éditeur { $cmd } est introuvable. Choisissez son exécutable dans Préférences > Outils externes.
core-system-could-not-open = Impossible d’ouvrir { $app } : { $stderr }
core-system-choose-the-terminal-executable-in-preferences = Choisissez l’exécutable du terminal dans Préférences > Outils externes.
core-system-choose-a-supported-terminal-in-preferences = Choisissez un terminal pris en charge dans Préférences > Outils externes.
core-system-no-terminal-launcher-found-choose-one = Aucun lanceur de terminal trouvé. Choisissez-en un dans Préférences > Outils externes.
core-system-git-bash-wasnt-found-next-to = Git Bash est introuvable à côté de l’exécutable Git configuré.
core-system-custom-flags-contain-an-unclosed-quote = Les options personnalisées contiennent un guillemet non fermé.

## extras.rs

core-system-this-file-has-no-changes-to = Ce fichier n’a aucune modification à exporter.
core-system-there-are-no-uncommitted-changes-to = Aucune modification non validée à mettre dans un patch (les nouveaux fichiers doivent d’abord être indexés).
core-system-merge-commits-cannot-be-exported-as = Les commits de fusion ne peuvent pas être exportés en tant que patches de boîte aux lettres. Choisissez plutôt les commits individuels.
core-system-the-patch-series-exceeds-the-64 = La série de patches dépasse la limite d’export de 64 Mo. Sélectionnez moins de commits.
core-system-the-patch-contains-a-path-that = Le patch contient un chemin qui n’est pas un UTF-8 valide.
core-system-git-could-not-list-all-paths = Git n’a pas pu lister tous les chemins du patch.
core-system-git-could-not-identify-both-paths = Git n’a pas pu identifier les deux chemins d’un fichier renommé.
core-system-no-paths-found-in-the-patch = Aucun chemin trouvé dans le patch.
core-system-could-not-open-the-git-commit = Impossible d’ouvrir le modèle de commit Git : { $error }
core-system-git-commit-templates-must-be-text = Les modèles de commit Git doivent être du texte de moins de 64 Ko.
core-system-the-git-commit-template-is-not = Le modèle de commit Git n’est pas en UTF-8.
core-system-select-a-regular-file = Sélectionnez un fichier ordinaire
core-system-could-not-read-the-patch-for = Impossible de lire le patch à relire : { $error }
core-system-the-temporary-patch-path-contains-unsupported = Le chemin du patch temporaire contient des caractères non pris en charge.
core-system-could-not-read-the-patch-preview = Impossible de lire l’aperçu du patch : { $error }
core-system-the-file-summary-is-unavailable-for = Le résumé des fichiers est indisponible pour cette boîte aux lettres. Git décodera les messages lors de l’importation.
core-system-the-patch-file-changed-after-you = Le fichier de patch a changé après votre relecture. Rouvrez l’aperçu avant d’appliquer.
core-system-could-not-read-the-patch-file = Impossible de lire le fichier de patch : { $error }
core-system-the-patch-filename-contains-unsupported-characte = Le nom du fichier de patch contient des caractères non pris en charge.
core-system-finish-or-abort-the-current-git = Terminez ou abandonnez l’opération Git en cours avant d’importer un patch de boîte aux lettres.
core-system-the-saved-path-is-a-file = Le chemin enregistré est un fichier. Choisissez le dossier du dépôt.
core-system-the-repository-folder-could-not-be = Le dossier du dépôt est introuvable.
core-system-could-not-open-the-repository-folder = Impossible d’ouvrir le dossier du dépôt. { $error }
core-system-enter-each-range-as-base-tip = Saisissez chaque plage sous la forme base..tip, avec deux identifiants de commit, branches ou étiquettes.
core-system-git-could-not-resolve-to-a = Git n’a pas pu résoudre { $reference } en un commit.
core-system-conflict-prevention-is-off-while-is = La prévention des conflits est désactivée pendant que { $head } est extraite.
core-system-no-branch-matches-this-repositorys-base = Aucune branche ne correspond aux branches de base de ce dépôt.
core-system-no-target-branch-to-compare-with = Aucune branche cible avec laquelle comparer.
core-system-git-could-not-resolve-both-commits = Git n’a pas pu résoudre les deux commits pour l’aperçu.
core-system-git-reported-a-merge-conflict-without = Git a signalé un conflit de fusion sans nommer de fichier.

## files.rs

core-system-the-displayed-diff-has-changed-refresh = Le diff affiché a changé. Actualisez-le et sélectionnez à nouveau la modification.
core-system-partial-staging-requires-utf-8-text = L’indexation partielle nécessite du texte UTF-8. Indexez le fichier entier pour préserver son encodage d’origine.
core-system-that-change-is-no-longer-there = Cette modification n’existe plus. Le fichier a changé ; réessayez.
core-system-invalid-hunk-header = En-tête de bloc non valide
core-system-invalid-old-hunk-range = Plage de bloc ancienne non valide
core-system-invalid-new-hunk-range = Plage de bloc nouvelle non valide
core-system-hunk-at-line-did-not-apply = le bloc à la ligne { $start } n’a pas pu être appliqué
core-system-hunk-range-overflow = Dépassement de la plage du bloc
core-system-the-temporary-index-path-is-not = Le chemin de l’index temporaire n’est pas un UTF-8 valide.
core-system-the-original-path-already-exists-move = Le chemin d’origine existe déjà. Déplacez-le avant de remiser le renommage.
core-system-could-not-open-a-temporary-rename = Impossible d’ouvrir un patch de renommage temporaire.
core-system-there-are-no-unstaged-changes-to = Aucune modification non indexée à abandonner.
core-system-the-rename-or-its-working-file = Le renommage ou son fichier de travail a changé. Actualisez et réessayez.
core-system-git-kept-the-snapshot-in-stashes = Git a conservé l’instantané dans les stashes avant l’échec du nettoyage. { $message }
core-system-there-are-no-untracked-files-to = Aucun fichier non suivi à remiser.
core-system-could-not-read-all-untracked-paths = Impossible de lire tous les chemins non suivis en toute sécurité.
core-system-an-untracked-file-overlaps-a-staged = Un fichier non suivi chevauche une suppression indexée. Validez ou désindexez d’abord cette suppression.
core-system-the-displayed-diff-changed-refresh-it = Le diff affiché a changé. Actualisez-le et sélectionnez à nouveau la modification.
core-system-the-selected-hunk-is-unavailable = Le bloc sélectionné est indisponible.
core-system-the-selected-change-overlaps-staged-changes = La modification sélectionnée chevauche des modifications indexées. Remisez le fichier ou désindexez d’abord les modifications qui se chevauchent.
core-system-no-changed-lines-were-selected = Aucune ligne modifiée n’a été sélectionnée.
core-system-the-selection-was-saved-to-the = La sélection a été enregistrée dans le stash. Git n’a pas pu la retirer du dossier de travail : { $error }
core-system-the-file-is-too-large-for = Le fichier est trop volumineux pour l’aperçu de format.
# A text encoding. BOM is the byte order mark.
core-system-utf-8-with-bom = UTF-8 avec BOM
core-system-no-line-endings = Aucun saut de ligne
core-system-git-could-not-verify-the-file = Git n’a pas pu vérifier l’attribut working-tree-encoding du fichier.
core-system-git-specifies-a-working-tree-encoding = Git spécifie un encodage d’arbre de travail pour ce fichier. Vérifiez .gitattributes avant de le convertir en UTF-8.
core-system-the-file-changed-outside-this-editor = Le fichier a changé en dehors de cet éditeur. Votre brouillon a été conservé ; rouvrez le fichier et comparez avant d’enregistrer.
core-system-file-has-no-parent-directory = Le fichier n’a pas de dossier parent
core-system-file-has-no-name = Le fichier n’a pas de nom
core-system-the-file-resolves-outside-this-repository = Le fichier se résout en dehors de ce dépôt et ne peut pas y être enregistré.
core-system-the-file-resolves-into-the-repositorys = Le fichier se résout dans les métadonnées Git du dépôt et ne peut pas y être enregistré.
core-system-the-resolved-path-is-not-valid = Le chemin résolu n’est pas un UTF-8 valide et ses attributs ne peuvent pas être vérifiés.
core-system-could-not-verify-the-git-lfs = Impossible de vérifier le verrou Git LFS de { $file } : { $error }
core-system-lock-with-git-lfs-before-editing = Verrouillez { $file } avec Git LFS avant de le modifier.
core-system-the-output-format-or-destination-changed = Le format de sortie ou la destination a changé après l’aperçu. Revérifiez le format du fichier avant d’enregistrer.
# Shown after the code ENCODING_DECODE_LOSS, which stays in English.
core-system-existing-bytes-cannot-be-decoded = Les octets existants ne peuvent pas être décodés avec cet encodage. Choisissez l’encodage correct du dépôt ou convertissez explicitement le texte relu en UTF-8 ; le fichier d’origine a été conservé.
core-system-reload-the-file-history-to-continue = Rechargez l’historique du fichier pour continuer.
core-system-this-history-position-is-invalid = Cette position dans l’historique n’est pas valide.
core-system-choose-a-commit-to-blame = Choisissez un commit pour le blame.
core-system-could-not-read-this-file-for = Impossible de lire ce fichier pour le blame
core-system-this-file-exceeds-the-2-mb = Ce fichier dépasse la limite de blame de 2 Mo. Ouvrez-le dans un éditeur externe.
core-system-this-file-exceeds-the-100-000 = Ce fichier dépasse la limite de blame de 100 000 lignes.
core-system-is-not-a-file-in-this = « { $file } » n’est pas un fichier de ce dépôt
core-system-could-not-read-this-file-it = Impossible de lire ce fichier. Il a peut-être été déplacé ou supprimé.
core-system-this-file-is-too-large-to = Ce fichier est trop volumineux pour être copié.
core-system-this-is-a-binary-file-so = C’est un fichier binaire, il ne peut donc pas être copié comme texte.

## git.rs

core-system-git-version-check-timed-out = La vérification de la version de Git a expiré.
core-system-git-could-not-start-requirement = GitCraft requiert Git 2.38 ou une version plus récente. Git n’a pas pu démarrer. Vérifiez Préférences > Expérimental > Exécutable Git.
core-system-git-is-too-old = GitCraft requiert Git 2.38 ou une version plus récente. L’exécutable configuré signale Git { $version }.
core-system-git-reported-no-version = GitCraft requiert Git 2.38 ou une version plus récente. L’exécutable configuré n’a signalé aucune version de Git.
core-system-history-filters-must-be-at-most = Les filtres d’historique doivent faire au plus 4 096 octets et ne peuvent pas contenir de caractères NUL.
core-system-enter-dates-in-yyyy-mm-dd = Saisissez les dates au format AAAA-MM-JJ.
core-system-the-end-date-must-be-on = La date de fin doit être égale ou postérieure à la date de début.
core-system-choose-a-supported-content-search-mode = Choisissez un mode de recherche de contenu pris en charge.
core-system-enter-a-repository-relative-path-using = Saisissez un chemin relatif au dépôt avec des barres obliques.
core-system-a-git-read-stopped-unexpectedly = une lecture Git s’est arrêtée de façon inattendue
core-system-git-status-read-stopped-unexpectedly = la lecture de l’état Git s’est arrêtée de façon inattendue
# Shown above a diff. $old and $new are Git file modes such as 100644 and 100755.
core-system-file-mode-changed = Mode du fichier changé de { $old } à { $new }
core-system-partial-changes-and-text-patch-export = Les modifications partielles et l’export de patch texte nécessitent un contenu UTF-8. Indexez le fichier entier pour préserver ses octets d’origine, ou convertissez-le d’abord explicitement en UTF-8.
core-system-large-diff-use-the-virtualized-comparison = Diff volumineux : utilisez la comparaison virtualisée ou les actions sur le fichier entier.
core-system-binary-file = Fichier binaire
core-system-history-changed-reload-the-repository-to = L’historique a changé ; rechargez le dépôt pour continuer.

## jobs.rs

core-system-could-not-create-a-cancellable-git = Impossible de créer une tâche Git annulable : { $error }
core-system-could-not-start-git = Impossible de démarrer git : { $error }

## lfs_preview.rs

core-system-could-not-read-the-selected-git = Impossible de lire le pointeur Git LFS sélectionné. Actualisez le fichier et réessayez.
core-system-the-lfs-pointer-changed-refresh-the = Le pointeur LFS a changé. Actualisez le fichier et vérifiez le nouvel identifiant d’objet.
core-system-git-lfs-kept-the-pointer-because = Git LFS a conservé le pointeur car il n’a pas pu mettre l’objet en cache. Vérifiez le point de terminaison LFS et les réglages de téléchargement.
core-system-the-working-copy-no-longer-has = La copie de travail n’a plus ce pointeur. Le contenu existant du fichier a été conservé.
core-system-this-pointer-uses-a-git-lfs = Ce pointeur utilise une extension Git LFS. Restaurez-le avec la configuration Git LFS du dépôt.
core-system-the-pointer-differs-from-the-current = Le pointeur diffère du commit actuel ou de la version indexée. Vérifiez le fichier avant de le restaurer.
core-system-the-working-pointer-is-unavailable = Le pointeur de travail est indisponible.
core-system-the-working-pointer-changed-review-the = Le pointeur de travail a changé. Vérifiez le fichier avant de le restaurer.
core-system-git-lfs-did-not-report-a = Git LFS n’a signalé aucun cache local.
core-system-download-the-git-lfs-object-before = Téléchargez l’objet Git LFS avant de remplacer son pointeur de copie de travail.
core-system-the-cached-lfs-object-is-larger = L’objet LFS en cache est plus volumineux que la taille vérifiée.
core-system-the-cached-lfs-object-failed-verification = L’objet LFS en cache n’a pas passé la vérification. Le pointeur de travail a été conservé.
core-system-the-working-pointer-changed-while-reading = Le pointeur de travail a changé pendant la lecture de l’objet en cache.

## manage.rs

core-system-repository-scan-canceled = Analyse du dépôt annulée.
core-system-could-not-scan-this-folder = Impossible d’analyser ce dossier : { $error }
core-system-branch-is-required = La branche { $branch } est requise
# $kind is the Gitflow branch type: feature, release or hotfix.
core-system-gitflow-name-is-required =
    { $kind ->
        [feature] Le nom de la fonctionnalité est requis
        [release] Le nom de la version est requis
       *[hotfix] Le nom du correctif est requis
    }
core-system-unknown-gitflow-branch-type = type de branche Gitflow inconnu
# $kind is the Gitflow branch type: feature, release or hotfix.
core-system-gitflow-branch-required-to-start =
    { $kind ->
        [feature] La branche { $branch } est requise pour démarrer une fonctionnalité
        [release] La branche { $branch } est requise pour démarrer une version
       *[hotfix] La branche { $branch } est requise pour démarrer un correctif
    }
core-system-unknown-gitflow-branch-type-2 = Type de branche Gitflow inconnu.
core-system-the-tag-is-invalid = L’étiquette { $tag } n’est pas valide.
core-system-tag-exists-and-does-not-point = L’étiquette { $tag } existe et ne pointe pas vers un commit.
# $kind is the Gitflow branch type: feature, release or hotfix.
core-system-gitflow-branch-required-to-finish-this =
    { $kind ->
        [feature] La branche { $branch } est requise pour terminer cette fonctionnalité.
        [release] La branche { $branch } est requise pour terminer cette version.
       *[hotfix] La branche { $branch } est requise pour terminer ce correctif.
    }
core-system-the-target-branch-is-checked-out = La branche cible { $branch } est extraite dans { $path }.
core-system-tag-already-exists-and-does-not = L’étiquette { $tag } existe déjà et ne correspond pas à cette opération inachevée.
# $kind is the Gitflow branch type: feature, release or hotfix.
core-system-gitflow-nothing-to-finish =
    { $kind ->
        [feature] Aucune fonctionnalité à terminer
        [release] Aucune version à terminer
       *[hotfix] Aucun correctif à terminer
    }
core-system-branch-is-required-to-finish-feature = La branche { $branch } est requise pour terminer la fonctionnalité
# $kind is the Gitflow branch type: feature, release or hotfix.
core-system-gitflow-branch-required-to-finish =
    { $kind ->
        [feature] La branche { $branch } est requise pour terminer la fonctionnalité
        [release] La branche { $branch } est requise pour terminer la version
       *[hotfix] La branche { $branch } est requise pour terminer le correctif
    }
core-system-a-default-branch-could-not-be = Aucune branche par défaut n’a pu être déterminée. Le nettoyage des branches a besoin d’une branche par défaut pour comparer.
core-system-git-returned-an-incomplete-branch-record = Git a renvoyé un enregistrement de branche incomplet.
core-system-could-not-inspect-gitmodules = Impossible d’inspecter .gitmodules : { $error }
core-system-gitmodules-must-be-a-regular-file = .gitmodules doit être un fichier ordinaire.
core-system-could-not-read-gitmodules = Impossible de lire .gitmodules : { $error }
core-system-gitmodules-exceeds-the-1-mib-review = .gitmodules dépasse la limite de relecture de 1 Mio.
core-system-the-path-is-no-longer-listed = Le chemin n’est plus listé dans .gitmodules.
core-system-more-than-one-submodule-uses-this = Plusieurs sous-modules utilisent ce chemin dans .gitmodules.
core-system-enter-a-remote-url-or-path = Saisissez une URL ou un chemin distant sans caractères de contrôle.
core-system-could-not-resolve-repository-folder = Impossible de résoudre le dossier du dépôt : { $error }
core-system-resolve-the-linked-submodule-folder-before = Résolvez le dossier du sous-module lié avant de mettre à jour son URL.
core-system-gitmodules-changed-since-this-review-open = .gitmodules a changé depuis cette relecture. Rouvrez les détails du sous-module.
# "git lfs install" is a command; keep it as is.
core-system-this-revision-uses-git-lfs = Cette révision utilise Git LFS. Installez Git LFS, exécutez git lfs install, puis réessayez l’extraction.
core-system-git-lfs-version-check-timed-out = La vérification de la version de Git LFS a expiré.
core-system-could-not-check-the-target-tree = Impossible de vérifier les attributs Git LFS de l’arbre cible.
core-system-could-not-read-the-target-trees = Impossible de lire les attributs Git LFS de l’arbre cible.
core-system-git-lfs-configuration-check-timed-out = La vérification de la configuration de Git LFS a expiré.
core-system-git-lfs-did-not-report-its = Git LFS n’a pas signalé l’emplacement de son cache.
core-system-cache-cleanup-is-unavailable-for-a = Le nettoyage du cache est indisponible pour un dossier de stockage Git LFS personnalisé ou partagé.
core-system-git-lfs-returned-an-unrecognized-cache = Git LFS a renvoyé un candidat de cache non reconnu. Mettez à jour Git LFS et réessayez.
core-system-a-git-lfs-cache-object-points = Un objet du cache Git LFS pointe en dehors de son emplacement attendu.
core-system-git-lfs-returned-incomplete-cache-details = Git LFS a renvoyé des détails de cache incomplets. Mettez à jour Git LFS et réessayez.
core-system-git-returned-incomplete-lockable-attributes = Git a renvoyé des attributs verrouillables incomplets.
core-system-the-git-lfs-lock-server-did = Le serveur de verrous Git LFS n’a pas répondu.
core-system-the-git-lfs-server-did-not = Le serveur Git LFS n’a pas renvoyé de propriété de verrou vérifiée.
core-system-missing-git-lfs-lock-id = Identifiant de verrou Git LFS manquant.
core-system-missing-git-lfs-lock-path = Chemin de verrou Git LFS manquant.
core-system-an-ignore-rule-must-be-a = Une règle d’ignorance doit tenir sur une seule ligne de texte.
core-system-could-not-read-gitignore-its-contents = Impossible de lire .gitignore ; son contenu a été conservé : { $error }
core-system-this-gitignore-contains-binary-or-unsupported = Ce .gitignore contient des données binaires ou dans un encodage non pris en charge. Son contenu a été conservé.
core-system-choose-an-empty-folder-for-a = Choisissez un dossier vide pour un nouveau dépôt. Les fichiers existants n’ont pas été modifiés.
core-system-repository-created-but-git-lfs-setup = Dépôt créé, mais la configuration de Git LFS ne s’est pas terminée : { $message }. Vérifiez l’installation de Git LFS et le hook pre-push existant, puis réessayez Initialiser LFS dans les préférences du dépôt.

## prefs.rs

# Shown after the code ENCODING_UNREPRESENTABLE, which stays in English.
core-system-text-cannot-be-saved-as = Ce texte ne peut pas être enregistré en { $encoding }. Enregistrez en UTF-8 pour préserver tous les caractères.
core-system-set-your-name-and-email-profiles = Définissez d’abord votre nom et votre adresse e-mail (Profils ou Comptes).
core-system-a-gpg-passphrase-cannot-contain-line = Une phrase secrète GPG ne peut pas contenir de sauts de ligne.
core-system-the-key-was-created-but-could = La clé a été créée mais n’a pas pu être retrouvée ensuite.
core-system-no-public-key-found-for = Aucune clé publique trouvée pour { $key }
core-system-the-backup-files-or-git-operation = Les fichiers de sauvegarde ou l’opération Git ont changé. Revérifiez les candidats avant de les supprimer.

## process_tree.rs

core-system-gitcraft-is-closing = GitCraft se ferme.

## read_jobs.rs

core-system-request-cancelled = Requête annulée
core-system-the-request-timed-out = La requête a expiré.
core-system-read-cancelled-or-timed-out = Lecture annulée ou expirée
core-system-git-command-timed-out-review-the = La commande Git a expiré. Vérifiez l’état du dépôt avant de réessayer.
core-system-git-read-cancelled-or-timed-out = Lecture Git annulée ou expirée
core-system-git-output-exceeded-the-read-budget = La sortie de Git a dépassé le budget de lecture

## rewrite.rs

core-system-these-commits-include-a-merge-interactive = Ces commits incluent une fusion. Le rebase interactif sur des commits de fusion n’est pas pris en charge.
core-system-could-not-locate-the-repositorys-git = Impossible de localiser le dossier Git du dépôt.
core-system-finish-or-abort-the-current-replay = Terminez ou abandonnez le rejeu en cours avant d’en démarrer un autre.
core-system-each-replay-step-must-identify-a = Chaque étape de rejeu doit identifier un commit par son hash complet.
core-system-a-replay-command-must-be-one = Une commande de rejeu doit être une seule ligne non vide d’au plus 8 192 octets.
core-system-the-replay-plan-contains-a-merge = Le plan de rejeu contient un commit de fusion. Appliquez-le individuellement avec cherry-pick pour choisir un parent.

## sample.rs

core-system-could-not-prepare-a-merge-conflict = Impossible de préparer un conflit de fusion. { $error }

## session.rs

core-system-the-folder-doesnt-exist = Le dossier { $path } n’existe pas
core-system-is-not-a-git-repository = { $path } n’est pas un dépôt Git
core-system-the-selected-commit-is-no-longer = Le commit sélectionné n’est plus disponible.
core-system-the-selected-commit-is-invalid = Le commit sélectionné n’est pas valide.
core-system-this-repositorys-remote-isnt-on-a = Le distant de ce dépôt n’est pas sur un service connecté ({ core-hosting-settings }).
core-system-enter-a-folder-name-without-parent = Saisissez un nom de dossier, sans dossier parent.
core-system-no-available-clone-folder-name-was = Aucun nom de dossier de clone disponible n’a été trouvé. Choisissez un autre nom ou dossier parent.
core-system-enter-a-repository-url-or-path = Saisissez une URL ou un chemin de dépôt, sans options de commande.
core-system-use-a-single-valid-folder-name = Utilisez un seul nom de dossier valide dans le dossier parent sélectionné.
core-system-folder-already-exists-try = Le dossier { $name } existe déjà. Essayez { $available }.
core-system-lfs-required-history-downloaded = { core-system-this-revision-uses-git-lfs } L’historique Git a été téléchargé dans { $folder }.
core-system-the-repository-was-cloned-but-its = Le dépôt a été cloné, mais ses sous-modules n’ont pas pu être initialisés : { $message }
core-system-the-repository-was-cloned-but-the = Le dépôt a été cloné, mais l’extraction partielle n’a pas pu être définie : { $message }

## settings_file.rs

core-system-settings-path-has-no-parent = Le chemin des réglages n’a pas de parent
core-system-invalid-preferences-were-preserved-in = Les préférences non valides ont été conservées dans { $saved }.
core-system-could-not-read-the-existing-preferences = Impossible de lire { $path } : { $error }. Les préférences existantes ont été conservées.
core-system-restored-preferences-from-the-last-readable = Préférences restaurées depuis la dernière sauvegarde lisible.
core-system-no-readable-backup-was-available = { $warning } Aucune sauvegarde lisible n’était disponible.
core-system-preferences-must-be-a-json-object = Les préférences doivent être un objet JSON.
core-system-preferences-on-disk-are-invalid-restart = Les préférences sur le disque ne sont pas valides. Redémarrez pour les récupérer avant d’enregistrer.
core-system-could-not-lock-the-preferences = Impossible de verrouiller les préférences : { $error }

## shell.rs

core-system-failed-to-open-path = Impossible d’ouvrir le chemin
core-system-failed-to-open = Impossible d’ouvrir : { $error }

## stash_log.rs

core-system-the-stash-message-contains-an-invalid = Le message du stash contient un caractère non valide.
core-system-git-could-not-resolve-the-stash = Git n’a pas pu résoudre le chemin du stash.
core-system-this-repository-does-not-have-a = Ce dépôt n’a pas de journal de stashes stocké en fichier que GitCraft puisse modifier en toute sécurité.
core-system-could-not-lock-the-stash-list = Impossible de verrouiller la liste des stashes : { $error }
core-system-that-stash-no-longer-exists = Ce stash n’existe plus.
core-system-the-selected-stash-moved-refresh-and = Le stash sélectionné a été déplacé. Actualisez et réessayez.
core-system-the-stash-log-is-incomplete = Le journal des stashes est incomplet.
core-system-the-stash-log-entry-has-no = L’entrée du journal des stashes n’a pas de champ de message.
core-system-the-stash-order-changed-refresh-and = L’ordre des stashes a changé. Actualisez et réessayez.

## terminal.rs

core-system-the-repository-window-has-closed = La fenêtre du dépôt s’est fermée.
core-system-paste-at-most-256-kb-at = Collez au plus 256 Ko à la fois dans le terminal.
core-system-that-terminal-has-closed = Ce terminal s’est fermé
core-system-terminal-input-is-busy-or-closed = L’entrée du terminal est occupée ou fermée. Attendez avant d’envoyer d’autres entrées.

## updates.rs

core-system-the-update-feed-names-an-invalid = Le flux de mise à jour nomme une version non valide.
core-system-the-newest-release-has-no-update = La dernière version publiée n’a pas de mise à jour pour cette plateforme.
core-system-the-update-feed-has-an-invalid = Le flux de mise à jour a une adresse de téléchargement non valide.
core-system-the-update-feed-has-an-insecure = Le flux de mise à jour a une adresse de téléchargement non sécurisée.
core-system-the-update-signature-is-malformed = La signature de la mise à jour est mal formée.
core-system-the-update-public-key-is-invalid = La clé publique de mise à jour n’est pas valide.
core-system-the-updates-signature-doesnt-match-it = La signature de la mise à jour ne correspond pas. Elle n’a pas été installée.
core-system-the-update-is-signed-for-version = La mise à jour est signée pour la version { $signed }, pas { $version }.
core-system-this-copy-was-installed-from-a = Cette copie a été installée depuis un paquet. Installez le paquet DEB ou RPM plus récent depuis les versions GitHub.
core-system-updates-arent-available-on-this-platform = Les mises à jour ne sont pas disponibles sur cette plateforme.
core-system-the-update-feed-answered = Le flux de mise à jour a répondu { $status }.
core-system-the-update-feed-is-too-large = Le flux de mise à jour est trop volumineux.
core-system-the-update-feed-is-not-valid = Le flux de mise à jour n’est pas valide.
core-system-could-not-save-the-update = Impossible d’enregistrer la mise à jour : { $error }
core-system-the-download-answered = Le téléchargement a répondu { $status }.
core-system-the-update-is-too-large = La mise à jour est trop volumineuse.
core-system-could-not-find-gitcraft = Impossible de trouver GitCraft : { $error }
core-system-could-not-identify-this-gitcraft-process = Impossible d’identifier ce processus GitCraft : { $error }
core-system-could-not-schedule-the-installer = Impossible de planifier le programme d’installation : { $error }
core-system-this-copy-is-not-an-appimage = Cette copie n’est pas un AppImage.
core-system-could-not-find-gitcrafts-application-bundle = Impossible de trouver le paquet d’application de GitCraft.
core-system-could-not-locate-windows-powershell = Impossible de localiser Windows PowerShell.
core-system-could-not-find-the-installed-gitcraft = Impossible de trouver GitCraft installé.
core-system-could-not-start-gitcraft-again = Impossible de redémarrer GitCraft : { $error }
core-system-the-update-is-not-an-appimage = La mise à jour n’est pas un AppImage.
core-system-the-appimage-has-no-folder = L’AppImage n’a pas de dossier.
core-system-could-not-write-the-update-next = Impossible d’écrire la mise à jour à côté de l’AppImage : { $error }
core-system-could-not-replace-the-appimage = Impossible de remplacer l’AppImage : { $error }
core-system-could-not-find-a-package-manager = Impossible de trouver un gestionnaire de paquets pour installer la mise à jour.
core-system-could-not-find-pkexec = Impossible de trouver pkexec qui demande l’autorisation administrateur. Installez la mise à jour avec votre gestionnaire de paquets.
core-system-could-not-ask-for-administrator-permission = Impossible de demander l’autorisation administrateur : { $error }
core-system-the-package-installer-failed = Le programme d’installation de paquets a échoué : { $error }
core-system-the-package-installer-exited-with = Le programme d’installation de paquets s’est arrêté avec le code { $code }.
core-system-the-application-has-no-folder = L’application n’a pas de dossier.
core-system-could-not-unpack-the-update-next = Impossible de décompresser la mise à jour à côté de GitCraft : { $error }
core-system-could-not-unpack-the-update = Impossible de décompresser la mise à jour : { $error }
core-system-the-update-holds-no-application = La mise à jour ne contient aucune application.
core-system-could-not-move-the-current-gitcraft = Impossible de déplacer le GitCraft actuel : { $error }
core-system-could-not-install-the-update = Impossible d’installer la mise à jour : { $error }

## watch_plan.rs

core-system-cannot-watch = Impossible de surveiller { $directory } : { $error }

## workspace.rs

core-system-workspace = Espace de travail
core-system-could-not-write-the-workspace = Impossible d’écrire l’espace de travail : { $error }
core-system-the-workspace-file-is-larger-than = Le fichier d’espace de travail fait plus de 1 Mio.
core-system-could-not-read-the-workspace = Impossible de lire l’espace de travail : { $error }
core-system-this-is-not-a-gitcraft-workspace = Ce n’est pas un fichier d’espace de travail GitCraft.
core-system-imported-workspace = Espace de travail importé

## workspace_import.rs

core-system-the-workspace-file-is-larger-than-2 = Le fichier d’espace de travail fait plus de 8 Mio.
core-system-could-not-read-the-workspace-folders = Impossible de lire les dossiers de l’espace de travail : { $error }
core-system-folder-path-is-missing = Le chemin du dossier est manquant
core-system-a-block-comment-in-the-workspace = Un commentaire de bloc dans l’espace de travail est incomplet.

## worktrees.rs

core-system-this-linked-worktree-is-no-longer = Ce worktree lié n’est plus enregistré.
core-system-choose-a-worktree-folder-and-enter = Choisissez un dossier de worktree et saisissez un nom de branche valide.
core-system-the-folder-already-has-a-worktree = Le dossier { $path } a déjà un worktree.
core-system-is-already-checked-out-at = { $branch } est déjà extraite dans { $path }.
core-system-the-folder-already-contains-files-choose = Le dossier { $path } contient déjà des fichiers. Choisissez un dossier vide ou nouveau.
core-system-could-not-use = Impossible d’utiliser { $path }. { $error }
core-system-enter-a-valid-name-for-the = Saisissez un nom valide pour la nouvelle branche.
core-system-the-branch-already-exists-choose-the = La branche { $branch } existe déjà. Choisissez la branche existante ou saisissez un nouveau nom.
core-system-the-worktree-is-locked-disconnected-or = Le worktree est verrouillé, déconnecté ou a été déplacé. Actualisez et revérifiez-le.
core-system-could-not-remove-the-stale-worktree = Impossible de supprimer l’enregistrement du worktree obsolète. { $error }
core-system-the-worktree-registry-is-outside-the = Le registre des worktrees est en dehors du dépôt.
core-system-the-worktree-is-locked-or-its = Le worktree est verrouillé ou son lien Git a changé.
core-system-the-worktree-registration-is-ambiguous-or = L’enregistrement du worktree est ambigu ou redirigé.
core-system-gits-registration-for-this-folder-could = L’enregistrement Git de ce dossier est introuvable.
core-system-the-worktree-was-reconnected-or-locked = Le worktree a été reconnecté ou verrouillé. Actualisez et réessayez.
core-system-runtime-directory-not-private = Le répertoire d’exécution { $path } doit appartenir à l’utilisateur actuel et avoir les permissions 0700.
core-system-storage-directory-changed = Le répertoire de stockage { $path } a changé. Redémarrez GitCraft avant d’y enregistrer des données.
core-system-storage-entry-not-file = L’entrée de stockage { $path } n’est pas un fichier ordinaire.
core-system-storage-entry-not-owned = L’entrée de stockage { $path } doit appartenir à l’utilisateur actuel. Les autres utilisateurs ne doivent pas pouvoir y écrire.
core-system-storage-record-invalid = Les métadonnées de stockage dans { $path } sont invalides ou incompatibles. Restaurez-les avant de continuer.
core-system-storage-lock-not-owned = Le verrou de stockage { $path } doit appartenir à l’utilisateur actuel.
core-system-storage-directory-not-owned = Le répertoire de stockage { $path } doit appartenir à l’utilisateur actuel.

core-system-migration-conflict = La migration consignée dans { $path } entre en conflit avec ce profil. Rétablissez les emplacements d’origine ou récupérez manuellement le profil incomplet.
core-system-migration-no-readable-preferences = Impossible de lire les préférences ou la sauvegarde de l’ancien profil sélectionné. Récupérez ses paramètres avant de démarrer GitCraft.
core-system-sample-path-not-utf8 = Le chemin du dossier de données { $path } contient des caractères que GitCraft ne peut pas transmettre à Git. Impossible d’y créer le projet d’exemple.

core-system-formatter-executable = Sélectionnez l’exécutable de l’outil de formatage en indiquant son chemin absolu.
core-system-formatter-input-limit = L’outil de formatage externe accepte les fichiers jusqu’à 1 Mio.
core-system-formatter-failed = L’outil de formatage externe a échoué. { $error }
core-system-formatter-invalid = L’outil de formatage a renvoyé un texte vide ou un encodage UTF-8 invalide.
core-system-formatter-output-limit = L’outil de formatage a dépassé la limite de sortie.
core-system-duplicate-job = Cette opération Git est déjà en cours.
