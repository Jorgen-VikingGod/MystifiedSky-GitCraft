# Diffs, éditeur de fichiers, recherche et remplacement.
#
# Le français est une traduction de l’anglais. Voir docs/TRANSLATING.md avant de
# modifier un message : un sens différent demande un nouvel identifiant.


## diff.rs

diff-unstaged = Non indexé
diff-staged = Indexé
diff-working-folder = Dossier de travail
diff-copy-previous-path = Copier le chemin précédent
diff-previous-path = Chemin précédent
diff-copy-current-path = Copier le chemin actuel
diff-current-path = Chemin actuel
# $size has one decimal, written with a point (1.5).
diff-size-gib = { $size } Gio
# $size has one decimal, written with a point (1.5).
diff-size-mib = { $size } Mio
# $size has one decimal, written with a point (1.5).
diff-size-kib = { $size } Kio
diff-size-bytes =
    { $count ->
        [one] { $count } octet
       *[other] { $count } octets
    }
diff-cached-locally = En cache local
diff-download-required = Téléchargement requis
diff-git-lfs-status-unavailable = État Git LFS indisponible
diff-git-lfs-object = Objet Git LFS
diff-object = Objet { $oid }
diff-object-2 = Objet { $old } → { $oid }
diff-install-or-enable-git-lfs-to = Installez ou activez Git LFS pour récupérer l’objet stocké.
diff-the-working-file-contains-a-pointer = Le fichier de travail contient un pointeur. Téléchargez l’objet avant de le restaurer.
diff-gitcraft-could-not-verify-this-pointer = GitCraft n’a pas pu vérifier ce pointeur par rapport au fichier indexé et validé. Vérifiez ces versions et les éventuelles extensions Git LFS.
diff-restore-the-working-file-to-replace = Restaurez le fichier de travail pour remplacer son pointeur par le contenu en cache.
diff-download-this-revisions-object-to-the = Téléchargez l’objet de cette révision dans le cache local.
diff-the-object-is-available-in-the = L’objet est disponible dans le cache pour cette révision.
diff-download-object = Télécharger l’objet
diff-restore-working-file = Restaurer le fichier de travail
diff-reveal-working-file = Révéler le fichier de travail
diff-file-exceeds-the-preview-limit = Le fichier dépasse la limite d’aperçu de { $limit }
diff-binary-file = Fichier binaire
diff-after = Après
diff-before = Avant
diff-load-preview-up-to-20-mib = Charger l’aperçu (jusqu’à 20 Mio)
diff-the-file-no-longer-matches-the = Le fichier ne correspond plus à l’aperçu d’encodage. Revérifiez le format avant d’enregistrer.
diff-encoding = Encodage
diff-keep-current-encoding = Conserver l’encodage actuel
# A text encoding choice. BOM is the byte order mark.
diff-utf-8-with-bom = UTF-8 avec BOM
diff-line-endings = Fins de ligne
diff-keep-normal-save-behavior = Conserver le comportement d’enregistrement normal
diff-convert-all-to-lf = Tout convertir en LF
diff-convert-all-to-crlf = Tout convertir en CRLF
# $old and $new are crlf, lf or mixed: the line breaks before and after.
diff-only-the-line-endings-changed =
    Seules les fins de ligne ont changé, de { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF et LF mélangés
    } à { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF et LF mélangés
    }. Toutes les lignes sont affichées sans modification.
diff-preview = Aperçu
diff-review-file-format = Vérifier le format du fichier
diff-file-format-preview-unavailable = Aperçu du format de fichier indisponible
# $editor_endings is LF or CRLF; the lines values describe line endings.
diff-file-format-summary =
    { $file }

    Décodeur du dépôt · { $decoder }
    Fins de ligne du nouvel éditeur · { $editor_endings }

    Sur le disque
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } octet
       *[other] { $original_bytes } octets
    }

    Après enregistrement
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } octet
       *[other] { $output_bytes } octets
    }
diff-preview-file-format = Prévisualiser le format du fichier
diff-save-reviewed-format = Enregistrer le format relu
diff-the-editor-changed-review-the-file = L’éditeur a changé. Revérifiez le format du fichier.
diff-saved = { $name } enregistré
diff-save-this-file-as-utf-8 = Enregistrer ce fichier en UTF-8 ?
diff-the-current-encoding-cannot-represent-every = L’encodage actuel ne peut pas représenter tous les caractères. Le fichier d’origine est inchangé. Convertir ce fichier en UTF-8 avec une marque d’ordre des octets pour préserver votre texte ?
diff-save-as-utf-8 = Enregistrer en UTF-8
diff-some-bytes-could-not-be-decoded = Certains octets n’ont pas pu être décodés. Choisissez l’encodage correct du dépôt avant de modifier.
diff-back-to-commit-details-esc = Retour aux détails du commit (Échap)
diff-back-to-comparison-esc = Retour à la comparaison (Échap)
diff-back-to-working-changes-esc = Retour aux modifications en cours (Échap)
diff-unstage-file = Désindexer le fichier
diff-stage-file = Indexer le fichier
diff-binary = Binaire
diff-previous-change = Modification précédente
diff-next-change = Modification suivante
diff-previous-change-shortcut = Modification précédente ({ $shortcut })
diff-next-change-shortcut = Modification suivante ({ $shortcut })
diff-diff-view = Vue diff
diff-file-view = Vue fichier
diff-hunk-view = Vue par blocs
diff-inline-view = Vue en ligne
diff-split-view = Vue côte à côte
diff-diff-display-settings = Réglages d’affichage du diff
diff-display = Affichage
diff-word-wrap = Retour à la ligne
diff-moved-to-line = Déplacé à la ligne { $line }
diff-moved-from-line = Déplacé depuis la ligne { $line }
diff-collapse-unchanged-lines = Réduire les lignes inchangées
diff-show-hidden-unchanged-lines =
    { $count ->
        [one] Afficher 1 ligne inchangée
       *[other] Afficher { $count } lignes inchangées
    }
diff-diff-options = Options du diff
diff-whitespace = Espaces
diff-show-all-whitespace-changes = Afficher toutes les modifications d’espaces
diff-ignore-whitespace-at-line-ends = Ignorer les espaces en fin de ligne
diff-ignore-changes-in-indentation-and-spacing = Ignorer les modifications d’indentation et d’espacement
diff-ignore-all-whitespace = Ignorer tous les espaces
diff-line-matching = Correspondance des lignes
diff-algorithm-git-default = Choix de Git
diff-algorithm-myers = Myers
diff-algorithm-minimal = Minimal
diff-algorithm-patience = Patience
diff-algorithm-histogram = Histogram
diff-context-lines = Lignes de contexte
diff-reset-diff-options = Réinitialiser les options du diff
diff-preview-the-markdown = Prévisualiser le Markdown
diff-show-the-markdown-code = Afficher le code Markdown
diff-find-in-file = Rechercher dans le fichier
diff-lfs-locked-by-you = Verrou LFS détenu par vous
diff-another-user = un autre utilisateur
diff-lfs-locked-by = Verrou LFS détenu par { $owner }
diff-could-not-verify-lfs-lock = Impossible de vérifier le verrou LFS
diff-checking-lfs-lock = Vérification du verrou LFS…
diff-lfs-read-only = LFS en lecture seule
diff-lock-file = Verrouiller le fichier
diff-edit-in-working-directory = Modifier dans le dossier de travail
diff-edit-this-file = Modifier ce fichier
diff-edit-the-working-folder-copy-of = Modifier la copie de ce fichier dans le dossier de travail
diff-save-changes = Enregistrer les modifications
diff-save-ctrl-s = Enregistrer (Ctrl+S)
diff-cancel = Annuler
diff-review-format = Vérifier le format…
diff-blame = Blame
diff-history = Historique
diff-open-the-current-file-in-your = Ouvrir le fichier actuel dans votre éditeur configuré
diff-open-working-copy = Ouvrir la copie de travail
diff-this-file-does-not-exist-in = Ce fichier n’existe pas dans le dossier de travail.
diff-loading = Chargement…
diff-this-diff-exceeded-the-hunk-limit = Ce diff a dépassé la limite de blocs. Affichage de la comparaison complète avec les actions sur le fichier entier.
diff-find-in-modified = Rechercher dans la version modifiée
diff-find-in-original = Rechercher dans l’original
diff-comparing = Comparaison…
diff-loading-diff = Chargement du diff…
diff-no-text-changes-to-show = Aucune modification de texte à afficher.
diff-show-unchanged-lines-above =
    { $count ->
        [one] Afficher 1 ligne inchangée de plus au-dessus
       *[other] Afficher { $count } lignes inchangées de plus au-dessus
    }
diff-show-unchanged-lines-below =
    { $count ->
        [one] Afficher 1 ligne inchangée de plus
       *[other] Afficher { $count } lignes inchangées de plus
    }
diff-stage-hunk = Indexer le bloc
diff-stage-lines =
    { $count ->
        [one] Indexer { $count } ligne
       *[other] Indexer { $count } lignes
    }
diff-discard-hunk = Abandonner le bloc
diff-discard-lines =
    { $count ->
        [one] Abandonner { $count } ligne
       *[other] Abandonner { $count } lignes
    }
diff-stash-hunk = Remiser le bloc
diff-stash-selected-lines = Remiser les lignes sélectionnées
diff-unstage-hunk = Désindexer le bloc
diff-unstage-lines =
    { $count ->
        [one] Désindexer { $count } ligne
       *[other] Désindexer { $count } lignes
    }
diff-stash-lines =
    { $count ->
        [one] Remiser { $count } ligne
       *[other] Remiser { $count } lignes
    }
diff-select-all-changes-in-hunk = Sélectionner toutes les modifications du bloc
diff-clear-line-selection = Effacer la sélection de lignes
diff-copy-lines =
    { $count ->
        [one] Copier { $count } ligne
       *[other] Copier { $count } lignes
    }
diff-copy-hunk = Copier le bloc
diff-revert-hunk-in-working-tree = Inverser le bloc dans l’arbre de travail
diff-revert-lines-in-working-tree =
    { $count ->
        [one] Inverser { $count } ligne dans l’arbre de travail
       *[other] Inverser { $count } lignes dans l’arbre de travail
    }
diff-apply-the-inverse-of-this-hunk = Appliquer l’inverse de ce bloc à votre dossier de travail
diff-discard-lines-confirm =
    { $count ->
        [one] Abandonner { $count } ligne ?
       *[other] Abandonner { $count } lignes ?
    }
diff-discard-this-hunk = Abandonner ce bloc ?
diff-discard = Abandonner
diff-these-changes-are-removed-from-the = Ces modifications sont retirées du dossier de travail. Vous pouvez les restaurer avec Annuler.
# What a screen reader says for the fold button in the margin. $action is fold or unfold; $line is the line number.
diff-fold-line =
    { $action ->
        [unfold] Déplier la ligne { $line }
       *[fold] Replier la ligne { $line }
    }
# What a screen reader says for a sticky line at the top of the file editor. $line is its line number.
diff-go-to-sticky-line = Aller à la ligne { $line }
diff-fold-all = Tout replier
diff-unfold-all = Tout déplier
diff-side-by-side = Côte à côte
# A picture comparison that slides the after picture over the before one behind a divider.
diff-swipe = Balayage
# A picture comparison that fades the after picture over the before one.
diff-onion-skin = Pelure d’oignon
# A picture comparison that highlights the pixels the two versions disagree on.
diff-difference = Différence
# The Image pane of a picture change, beside File and Diff.
diff-image-view = Image
# What a screen reader calls the swipe divider, and how to move and pan it.
diff-swipe-position = Position du séparateur
diff-swipe-how-to = Faites glisser pour déplacer le séparateur, maintenez Maj enfoncée et faites glisser pour déplacer les images, ou donnez-lui le focus et utilisez les touches fléchées.
# Why the Swipe, Onion skin and Difference modes are off when one version of the picture is missing.
diff-needs-both-versions = Nécessite les deux versions
diff-fit = Ajuster
diff-actual-size = Taille réelle
diff-show-one-image-pixel-per-screen = Afficher un pixel d’image par pixel d’écran
diff-linked-zoom = Zoom lié
diff-after-opacity = Opacité de l’image modifiée
diff-drag-to-pan-both-images = Faites glisser pour déplacer les deux images
diff-drag-to-pan = Faites glisser pour déplacer
# How large a difference per colour channel still counts as unchanged in Difference mode.
diff-image-sensitivity = Sensibilité
diff-image-sensitivity-tip = Écart à partir duquel un pixel est considéré comme modifié. Plus c’est bas, plus c’est strict.
# Shown while the two versions of a picture are compared off the interface thread.
diff-comparing-images = Comparaison des images…
# How much of the picture changed: $count pixels of $percent per cent.
diff-image-pixels-changed =
    { $count ->
        [one] { $count } pixel modifié ({ $percent } %)
        [many] { $count } de pixels modifiés ({ $percent } %)
       *[other] { $count } pixels modifiés ({ $percent } %)
    }
diff-images-identical = Les images sont identiques.
diff-image-different-sizes = Les images sont de tailles différentes ; les zones hors du chevauchement comptent comme modifiées.
diff-image-compared-reduced = Comparaison effectuée à taille réduite.
diff-could-not-compare-images = Impossible de comparer ces images : { $error }
# Shown when a picture's pixels are too many to compare pixel by pixel.
diff-image-too-large = { $width } × { $height } pixels sont trop grands pour être affichés
diff-no-image = Aucune image
diff-loading-image = Chargement de l’image…
diff-could-not-preview-this-image = Impossible de prévisualiser cette image

## editor_view.rs

diff-json-syntax-error = Erreur de syntaxe JSON. { $error }
diff-synchronize-scrolling = Synchroniser le défilement
diff-resize-comparison-panes = Redimensionner les volets de comparaison
diff-original = Original
diff-modified = Modifié
diff-cursor-undo = Annuler le déplacement du curseur
diff-cursor-redo = Refaire le déplacement du curseur
diff-copy-with-syntax-highlighting = Copier avec la coloration syntaxique

## find.rs

diff-previous = Précédent
diff-previous-match-shift-enter = Résultat précédent (Maj+Entrée)
diff-next = Suivant
diff-next-match-enter = Résultat suivant (Entrée)
diff-match-case = Respecter la casse
diff-word = Mot
diff-match-whole-word = Mot entier
diff-use-regular-expression = Utiliser une expression régulière
diff-invalid-regular-expression = Expression régulière non valide
diff-no-matches = Aucun résultat
diff-close-find = Fermer la recherche
diff-go-to-line-hint = Ligne (1–{ $lines }) ou ligne:colonne
diff-enter-a-line-from-1-to = Saisissez une ligne de 1 à { $lines }
diff-close-go-to-line = Fermer Aller à la ligne
diff-open-a-text-file-to-go-to = Ouvrez un fichier texte pour aller à une ligne
diff-replace = Remplacer
diff-show-replacement-controls = Afficher les options de remplacement
diff-replace-with = Remplacer par
diff-replace-match = Remplacer le résultat
diff-replace-all = Tout remplacer
diff-the-result-would-be-larger-than = Le résultat dépasserait 8 Mio, rien n’a donc été remplacé.

## preview_selection.rs

diff-copy = Copier
diff-select-all = Tout sélectionner

## split_view.rs

diff-diff-overview = Aperçu du diff
diff-minimap = Minimap
diff-minimap-status = À gauche, le vert indique les ajouts, le bleu les modifications et le rouge les suppressions. À droite, la première colonne indique les changements indexés et la seconde les changements non indexés.
diff-gutter-staged = Modification indexée. Faites un clic droit pour désindexer le bloc.
diff-gutter-unstaged = Modification non indexée. Faites un clic droit pour voir les actions disponibles sur le bloc.
diff-gutter-hunk = Bloc { $number }

## unicode_highlight.rs

diff-more-unicode-characters-in-this-file = D’autres caractères Unicode dans ce fichier. Affichage des 1 000 premières correspondances.
diff-invisible-unicode-character-u = Caractère Unicode invisible U+{ $code }
diff-unicode-character-u-resembles = Le caractère Unicode U+{ $code } ressemble à { $other }
diff-unicode-character-u-resembles-u = Le caractère Unicode U+{ $code } ressemble à U+{ $other }

diff-outline = Plan
diff-filter-symbols = Filtrer les déclarations et les titres
diff-outline-empty = Aucune déclaration ni aucun titre ne correspond.
diff-outline-limit = Résultats parmi les { $count } premières entrées.
diff-outline-entry = { $line }  { $label }

diff-search-every-line = Toutes les lignes
diff-search-deletions = Lignes supprimées
diff-search-additions = Lignes ajoutées
diff-search-context = Lignes inchangées

diff-inline-blame = Blame en ligne
diff-inline-blame-paused = Le blame en ligne est suspendu tant que ce fichier contient des modifications non enregistrées.
diff-inline-blame-stale = Les informations de blame ne correspondent plus à ce fichier. Actualisez le diff pour réessayer.

diff-json-compare = Comparer les valeurs JSON
diff-json-invalid = Les deux versions doivent contenir du JSON valide. Utilisez le diff textuel pour examiner ces modifications.
diff-json-same = Les valeurs JSON obtenues après analyse sont identiques. Consultez le diff textuel pour repérer les clés en double et les différences de précision numérique.
diff-json-shortened = … Ouvrez le diff textuel pour examiner les autres modifications.
diff-json-result =
    Chaque chemin indique l’ancienne valeur (-) et la nouvelle (+). Les éléments des tableaux sont comparés par position. Si une clé apparaît plusieurs fois, la dernière valeur est retenue.

    { $changes }

diff-external-update = Le fichier a été modifié en dehors de GitCraft ou n’a pas pu être vérifié. Vérifiez la version sur le disque avant d’enregistrer.
diff-copy-unsaved = Copier le texte non enregistré
diff-reload-working = Recharger depuis le disque
diff-format-buffer = Formater avec un outil externe
diff-formatter-error = Échec du formatage
diff-formatter-unchanged = L’outil de formatage a renvoyé le même texte.
diff-formatter-title = Aperçu du texte formaté
diff-formatter-review = Vérifiez le texte formaté. L’appliquer modifie le brouillon. Enregistrez ensuite le fichier pour écrire les modifications sur le disque.
diff-formatter-apply = Appliquer au brouillon
diff-formatter-final-newline = avec saut de ligne final
diff-formatter-no-final-newline = sans saut de ligne final
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = Fins de ligne actuelles : { $details }
diff-formatter-endings-after = Fins de ligne après formatage : { $details }
diff-ignore-blank-lines = Ignorer les modifications des lignes vides
diff-character-marks = Surligner les caractères modifiés dans les mots

diff-recovery-found = GitCraft a trouvé un brouillon non enregistré pour ce fichier. Sa restauration laisse le fichier sur le disque intact.
diff-recovery-restore = Restaurer le brouillon
diff-recovery-remove = Supprimer le brouillon enregistré
diff-recovery-unavailable = La copie de sauvegarde du brouillon est indisponible. Le fichier est peut-être en cours de modification dans une autre fenêtre ou l’écriture de la copie a échoué.
diff-recovery-conflict = Le fichier sur le disque a changé. Copiez le texte ci-dessous avant de fermer ce brouillon. GitCraft conservera la version sur le disque.
diff-recovery-loading = Recherche d’un brouillon non enregistré…
diff-recovery-cleanup = GitCraft n’a pas pu supprimer la copie de sauvegarde. Rouvrez le fichier pour examiner le brouillon enregistré ou réessayez de le supprimer.
diff-recovery-retry = Réessayer de sauvegarder le brouillon

diff-structure-title = Modifications de la structure de { $file }
diff-structure-limit = La comparaison accepte jusqu’à 1 Mio par version du fichier.
diff-compare-toml = Comparer les valeurs TOML
diff-compare-json-lines = Comparer des fichiers JSON Lines
diff-compare-blocks = Comparer les déclarations
diff-json-lines-invalid = Chaque ligne des deux fichiers doit contenir une seule valeur JSON.
diff-json-lines-result =
    Le premier nombre du chemin est l’indice de l’enregistrement, à partir de zéro. Le signe - indique les anciennes valeurs et le signe + les nouvelles. Si une clé apparaît plusieurs fois, la dernière valeur est retenue.

    { $changes }
diff-toml-limit = Les entrées TOML sont trop nombreuses ou leurs chemins sont trop longs. Utilisez le diff textuel.
diff-toml-invalid = Les deux versions doivent contenir du TOML valide.
diff-toml-same = Les valeurs TOML obtenues après analyse sont identiques. Les commentaires et l’ordre des clés sont ignorés.
diff-toml-result =
    Chaque chemin indique l’ancienne valeur (-) et la nouvelle (+). Les indices des tableaux commencent à zéro.

    { $changes }
diff-structure-source-limit = La comparaison accepte jusqu’à 20 000 lignes par version, avec au maximum 2 000 octets par ligne.
diff-structure-no-blocks = Aucun bloc nommé n’a été reconnu. Consultez le diff textuel.
diff-structure-order = L’ordre des déclarations a changé.
diff-structure-other = Le texte ou la mise en page a changé en dehors des blocs reconnus.
diff-structure-same-blocks = Les déclarations reconnues sont identiques. Consultez le diff textuel pour plus de détails.
diff-structure-blocks =
    Plages de lignes avant (-) et après (+) modification des déclarations. Ce résumé reconnaît les blocs nommés dont l’accolade ouvrante se trouve sur la ligne de déclaration. Il compare leur texte, y compris la mise en forme.

    { $changes }

diff-hunk-only-line-endings =
    Seules les fins de ligne ont changé.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF et LF mélangés
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF et LF mélangés
    }
