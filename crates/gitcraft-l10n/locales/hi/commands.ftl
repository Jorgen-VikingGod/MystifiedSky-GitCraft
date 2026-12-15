commands-select-a-commit-before-creating-a = टैग बनाने से पहले एक कमिट चुनें.
commands-git-signs-all-tags = Git सभी टैग पर हस्ताक्षर करता है
commands-git-signs-annotated-tags = Git एनोटेटेड टैग पर हस्ताक्षर करता है
commands-git-tag-signing-is-off = Git टैग हस्ताक्षर बंद है
commands-gits-default-key = Git की डिफ़ॉल्ट कुंजी

commands-commit-signing-on-open =
    कमिट { $sha }
    { $summary }

    ओपन पर हस्ताक्षर · { $signing }

commands-the-local-branch-is-no-longer = लोकल ब्रांच { $name } अब उपलब्ध नहीं है।
commands-has-no-upstream-branch-configured = { $name } के लिए कोई अपस्ट्रीम ब्रांच कॉन्फ़िगर नहीं है।
commands-the-upstream-is-missing-locally-fetch = अपस्ट्रीम { $upstream } स्थानीय रूप से गायब है। इसके रिमोट को फ़ेच करें या ब्रांच के अपस्ट्रीम को अपडेट करें।
commands-unresolved-gitlink-conflict = अपरिभाषित gitlink संघर्ष
commands-no-checkout = कोई चेकआउट नहीं
commands-checkout-has-local-changes = चेकआउट में स्थानीय परिवर्तन हैं
commands-checkout-is-clean = चेकआउट साफ है
commands-checkout-status-unavailable = चेकआउट स्थिति अनुपलब्ध

commands-path-configured-url-recorded-in-parent =
    पथ { $file }
    कॉन्फ़िगर किया गया URL { $url }

    पैरेंट HEAD में रिकॉर्ड किया गया { $recorded }
    पैरेंट इंडेक्स में स्टेज की गई { $staged }
    चेक आउट किया गया { $checked_out }
    { $status }

commands-submodule-details = सब- मॉड्यूल विवरण
commands-leave-empty-to-inspect-only = खाली छोड़ें सिर्फ जांच के लिए
commands-new-remote-url = नया रिमोट URL
commands-close = बंद करें
commands-review-url-change = समीक्षा URL परिवर्तन
commands-git-will-also-synchronize-the-remote = Git इस पंजीकृत सबमॉड्यूल के लिए रिमोट URL को भी सिंक्रनाइज़ करेगा।
commands-git-will-use-the-new-url = अगली बार जब इस सबमॉड्यूल को इनिशियलाइज़ किया जाएगा तो Git नए URL का उपयोग करेगा।

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    वर्तमान
    { $url }

    नया
    { $new_url }

    { $sync }
    रिकॉर्ड किए गए संशोधन और कार्यशील फ़ाइलें वैसे ही रहेंगे जैसा वे हैं.

commands-review-submodule-url-change = समीक्षा सबमॉड्यूल URL परिवर्तन
commands-update-url = URL अपडेट करें
commands-copied-to-clipboard = क्लिपबोर्ड पर कॉपी किया गया

commands-name-already-exists =
    { $kind ->
        [branch] ब्रांच { $name } पहले से मौजूद है।
       *[tag] टैग { $name } पहले से मौजूद है।
    }

commands-create-branch-2 = ब्रांच बनाएँ
commands-create-branch-here = यहाँ शाखा बनाएँ
commands-branch-name = ब्रांच का नाम
commands-create-annotated-tag = एनोटेड टैग बनाएँ
commands-create-tag-2 = टैग बनाएँ
commands-reading-the-target-commit-and-tag = लक्ष्य कमिट और टैग हस्ताक्षर विन्यास पढ़ रहा है…
commands-annotation-message = एनोटेशन संदेश
commands-annotation-message-optional = एनोटेशन संदेश (वैकल्पिक)
commands-tag-name = टैग नाम
commands-enter-an-annotation-message = एनोटेशन संदेश भरें.
commands-new-branch-name = नया शाखा नाम
commands-rename = नाम बदलें { $name }
commands-rename-2 = नाम बदलें
commands-create-branch-from-stash = स्टैश से ब्रांच बनाएं
commands-stash-changes-and-keep-staged = स्टेज किए गए बदलाव बनाए रखते हुए स्टैश करें
commands-stash-untracked-files-only-2 = केवल ट्रैक न की गई फ़ाइलें स्टैश करें
commands-stash-changes = बदलाव स्टैश करें
commands-stash-title-optional = स्टैश शीर्षक (वैकल्पिक)
commands-set-an-upstream-branch-before-pulling = खींचे जाने से पहले अपस्ट्रीम शाखा सेट करें.
commands-choose-the-remote-branch-this-local = चुनें कि स्थानीय ब्रांच को किस रिमोट ब्रांच से पुल करना चाहिए।
commands-choose-upstream = अपस्ट्रीम चुनें
commands-set-an-upstream-branch = अपस्ट्रीम शाखा सेट करें?
commands-compare-with-upstream = अपस्ट्रीम के साथ तुलना करें
commands-reading-the-local-and-upstream-branch = स्थानीय तथा अपस्ट्रीम शाखा संकेत पढ़ रहा है…
commands-fetch-a-remote-to-list-its = ब्रांचों की सूची देखने के लिए एक रिमोट को फ़ेच करें।
commands-stop-tracking = ट्रैकिंग रोकें
commands-remote-branch-2 = रिमोट शाखा
commands-choose-an-upstream-for = { $branch } के लिए एक अपस्ट्रीम चुनें।
commands-authors = लेखक
commands-name-or-email-one-per-line = नाम या ईमेल, प्रति पंक्ति एक
commands-committer-date-from-utc = कमिट तिथि से (यूटीसी)
commands-committer-date-through-utc = कमिट तिथि (यूटीसी)
commands-file-or-folder-path = फ़ाइल या फ़ोल्डर पथ
commands-changes-containing = परिवर्तनों में शामिल
commands-added-or-removed-lines-matching-a = जोड़ा या हटाया पंक्तियाँ मिलती हैं एक नियमित एक्सप्रेशन
commands-added-or-removed-text = जोड़ा या हटाया गया पाठ
commands-content-search = सामग्री खोज
commands-filter-commit-history = फ़िल्टर कमिट इतिहास
commands-search-the-selected-branches-across-their = चयनित शाखाओं को उनके पूरे इतिहास में ढूंढें. उनमें से किसी के साथ मेल खाने के लिए प्रति पंक्ति एक लेखक भरें.
commands-save-filter = फ़िल्टर सहेजें…
commands-enter-at-least-one-history-filter = सहेजने से पहले कम से कम एक इतिहास फ़िल्टर भरें.
commands-saved-filters = सहेजे गए फ़िल्टर…
commands-apply-filters = फ़िल्टर लागू करें
commands-filter-name = फ़िल्टर नाम
commands-save-and-apply = सहेजें और लागू करें
commands-save-history-filter = इतिहास फ़िल्टर सहेजें
commands-enter-a-filter-name-of-1 = 1 से 80 अक्षरों का फ़िल्टर नाम भरें.
commands-that-name-already-exists-choose-another = यह नाम पहले से ही मौजूद है. अन्य नाम चुनें या सहेजे गए फ़िल्टर को मिटाएं.
commands-saved-filter = सहेजा गया फ़िल्टर
commands-filters-are-saved-for-this-repository = इस भंडार के लिए फ़िल्टर सहेजे गए हैं.
commands-saved-history-filters = सहेजे गए इतिहास फ़िल्टर
commands-delete-saved-filter = सहेजा गया फ़िल्टर मिटाएँ
commands-apply-filter = फ़िल्टर लागू करें
commands-remote-details = रिमोट विवरण· { $name }
commands-reading-remote-destinations = रिमोट गंतव्य पढ़ रहा है…
commands-fetch = फ़ेच
commands-tracking-branches = शाखाओं को ट्रैक कर रहा है
commands-no-local-branches-track-this-remote = कोई स्थानीय शाखा इस रिमोट को ट्रैक नहीं कर रही है.
commands-current = वर्तमान
commands-tracks = ट्रैक्स
commands-missing-locally = स्थानीय रूप से गुम
commands-edit-remote = रिमोट संपादित करें
commands-fetch-url = फ़ेच URL
commands-name = नाम
commands-push-url = पुश URL
commands-use-gits-configured-default = Git की कॉन्फ़िगर की गई डिफ़ॉल्ट का उपयोग करें।
commands-save = सहेजें
commands-enter-a-fetch-url = एक फ़ेच URL दर्ज करें।
commands-remove = { $name } मिटाएँ?
commands-remove-2 = हटाएँ
commands-the-remote-and-its-remote-tracking = दूरस्थ और इसके दूरस्थ-ट्रैकिंग शाखाओं को इस भंडार से हटा दिया गया है. सर्वर पर कुछ भी नहीं बदलता है.
commands-create-a-new-branch-from = { $start } से एक नया शाखा बनाएँ
commands-create-this-as-a-new-branch = इसे चेकआउट कमिट से एक नए शाखा के रूप में बनाएँ
commands-folder-for-the-worktree = वर्कट्री के लिए फ़ोल्डर
commands-branch = ब्रांच
commands-existing-branch-or-a-new-branch = मौजूदा शाखा, या एक नया शाखा नाम
commands-a-worktree-is-a-second-working = एक वर्कट्री उसी रिपॉज़िटरी के लिए एक दूसरा वर्किंग फ़ोल्डर है, जिसमें उसकी अपनी ब्रांच चेक आउट है।
commands-create-worktree = वर्कट्री बनाएं
commands-checking-the-folder-and-branch = फ़ोल्डर और शाखा जाँच रहा है…
commands-worktree-already-exists = वर्कट्री पहले से मौजूद है
commands-edit-details = विवरण संपादित करें
commands-open-worktree = वर्कट्री खोलें
commands-lock = लॉक
commands-lock-worktree = वर्कट्री लॉक करें
commands-message-optional = संदेश (वैकल्पिक):
commands-checking-the-folder-and-its-git = फ़ोल्डर और इसकी Git स्थिति जाँच रहा है…
commands-review-worktree-removal = वर्कट्री हटाने की समीक्षा करें
commands-could-not-check-worktree = वर्कट्री की जाँच नहीं की जा सकी

commands-this-worktree-is-locked-unlock-it =
    यह वर्कट्री लॉक है। हटाने से पहले वर्कट्री मेनू से अनलॉक करें।

    { $path }

commands-worktree-is-locked = वर्कट्री लॉक है

commands-the-worktree-folder-is-missing-only =
    वर्कट्री फ़ोल्डर गायब है। केवल उसकी पुरानी पंजीकरण हटा दी जाएगी।

    { $path }

commands-the-git-link-is-missing-the =
    Git लिंक गुम है. फ़ोल्डर और इसकी फ़ाइलें रखा जाएगा.

    { $path }

commands-unresolved-conflicts = { " " }· अनसुलझे संघर्ष

commands-staged-unstaged-untracked-deleting-these-changes =
    स्टेज की गई { $staged } · स्टेज नहीं की गई { $unstaged } · ट्रैक नहीं की गई { $untracked }{ $conflicts }

    इन परिवर्तनों को हटाने के लिए एक अलग फ़ोर्स रिमूव पुष्टि की आवश्यकता है।

commands-no-staged-unstaged-or-untracked-changes = कोई स्टेज की गई, स्टेज नहीं की गई, या अनट्रैक्ड परिवर्तन नहीं हैं। फ़ोल्डर और उसकी फ़ाइलें, जिनमें अनदेखी की गई फ़ाइलें भी शामिल हैं, हटा दी जाएंगी।
commands-remove-registration = पंजीकरण मिटाएँ
commands-remove-worktree = वर्कट्री हटाएं
commands-remove-worktree-2 = वर्कट्री हटाएं?

commands-the-branch-will-be-kept =
    { $intro }

    ब्रांच रखी जाएगी।

commands-also-delete-the-branch = शाखा { $branch } को भी मिटाएँ
commands-also-delete-from-the-remote = दूरस्थ से { $upstream } को भी मिटाएँ
commands-save-or-discard-open-editor-changes = हटाने से पहले वर्कट्री में खुले एडिटर परिवर्तनों को सहेजें या त्याग दें।

commands-local-branch-will-also-be-deleted =
    { "" }

     { $branch } की स्थानीय शाखा भी हटा दी जाएगी।

commands-remote-branch-will-also-be-deleted = { " " } { $remote_branch } की दूरस्थ शाखा भी हटा दी जाएगी।

commands-this-worktree-has-local-changes-force =
    इस वर्कट्री में स्थानीय परिवर्तन हैं। बलपूर्वक हटाने से फ़ोल्डर और सभी फ़ाइलें स्थायी रूप से हटा दी जाएंगी:

    { $path }

    इस फ़ोल्डर में स्टेज की गई परिवर्तन, स्टेज नहीं की गई परिवर्तन, अनट्रैक्ड फ़ाइलें, और अनदेखी की गई फ़ाइलें खो जाएंगी। जारी रखने से पहले किसी भी चीज़ को कमिट करें या बैकअप लें।{ $branches }

commands-force-remove = मजबूर हटाएँ
commands-force-remove-worktree = वर्कट्री को बलपूर्वक हटाएं?
commands-path = पथ
commands-remote-url = रिमोट URL
commands-reading-revisions-and-working-tree = संशोधन और कार्यशील ट्री पढ़ रहा है…
commands-initialize-gitflow = Gitflow आरंभ करें
commands-update-gitflow-config = Gitflow कॉन्फ़िग अद्यतन करें
commands-main-master = Main/Master
commands-develop = विकसित करें
commands-feature-prefix = फ़ीचर उपसर्ग
commands-release-prefix = रिलीज़ प्रीफ़िक्स
commands-hotfix-prefix = हॉटफ़िक्स प्रीफ़िक्स
commands-version-tag-prefix = संस्करण टैग प्रीफ़िक्स
commands-changing-these-prefixes-will-cause-any =  इन उपसर्गों को बदलने से Gitflow द्वारा अनदेखा किए जाने के लिए विभिन्न उपसर्गों के साथ किसी भी मौजूदा शाखाओं का कारण बनता है।

commands-gitflow-name =
    { $kind ->
        [feature] फ़ीचर नाम
        [release] रिलीज़ संस्करण
       *[hotfix] हॉटफ़िक्स संस्करण
    }

commands-gitflow-start =
    { $kind ->
        [feature] सुविधा शुरू करें
        [release] रिलीज़ शुरू करें
       *[hotfix] हॉटफ़िक्स शुरू करें
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] फ़ीचर समाप्त करें· { $name }
        [release] रिलीज़ समाप्त करें· { $name }
       *[hotfix] हॉटफ़िक्स समाप्त करें· { $name }
    }

commands-delete-branch = शाखा मिटाएँ
commands-tag-message = टैग संदेश
commands-tag-message-2 = टैग संदेश
commands-review-finish = समीक्षा समाप्त करें
commands-gitflow-finish-unavailable = Gitflow समाप्ति अनुपलब्ध
commands-review-gitflow-finish = समीक्षा Gitflow समाप्ति · { $name }

commands-source =
    स्रोत· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    { $branch } में पहले मर्ज किया गया

commands-merge-into =
    { "" }

    { $branch } में मिलाएं
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] फ़ीचर समाप्त करें
        [release] रिलीज़ समाप्त करें
       *[hotfix] हॉटफ़िक्स समाप्त करें
    }

commands-reuse-tag-at =
    { "" }
    टैग { $tag } को { $existing } पर फिर से इस्तेमाल करें

commands-create-annotated-tag-on-the-merge =
    { "" }
    मर्ज परिणाम पर एनोटेटेड टैग { $tag } बनाएं।

commands-delete-the-source-branch-after-the =
    { "" }

    सम्मिलन सफल होने के बाद स्रोत शाखा मिटाएँ.

commands-keep-the-source-branch =
    { "" }

    स्रोत शाखा बनाए रखें.

commands-optimize-local-git-data-rebuild-the = स्थानीय Git डेटा को ऑप्टिमाइज़ करें, कमिट ग्राफ़ को पुनर्निर्मित करें, या पुराने रिमोट-ट्रैकिंग ब्रांचेस को साफ़ करें।
commands-run-garbage-collection = रद्दी संग्रह चलाएँ
commands-run-git-garbage-collection = Git कचरा डाक संग्रह चलाएँ?
commands-git-may-remove-unreachable-objects-according = Git अपनी कॉन्फ़िगर की गई समाप्ति के अनुसार पहुंच से बाहर की वस्तुओं को हटा सकता है। नाम वाली ब्रांचेस, टैग और स्टैश प्रविष्टियाँ उपलब्ध रहेंगी।
commands-run-maintenance = मेंटेनेंस चलाएँ
commands-write-commit-graph = कमिट ग्राफ लिखें
commands-fetch-and-prune-remotes = रिमोट्स को फ़ेच और प्रून करें
commands-add-a-remote-before-fetching-history = इतिहास लाने से पहले रिमोट जोड़ें.
commands-fetch-500-more-commits = 500 और कमिट्स फ़ेच करें
commands-fetch-all-history = पूरा इतिहास फ़ेच करें
commands-download-filtered-objects = फ़िल्टर किए गए वस्तुओं को डाउनलोड करें
commands-this-repository-already-has-complete-history = इस भंडार में पहले से ही पूरा इतिहास है.
commands-choose-how-much-to-download-full = चुनें कि कितना डाउनलोड करना है. पूरा इतिहास या फ़िल्टर किए गए वस्तुएँ बड़ी हो सकती हैं.
commands-no-discarded-changes-to-recover = पुनर्प्राप्त करने के लिए कोई त्याग किए गए परिवर्तन नहीं।
commands-backup = बैकअप
commands-recover-discarded-changes = छोड़े गए परिवर्तनों को पुनर्प्राप्त करें
commands-restores-the-files-and-staging-from = इस बैकअप से फ़ाइलें और स्टेजिंग बहाल करता है। यदि आपके वर्तमान परिवर्तन ओवरलैप होते हैं, तो Git पुनर्स्थापना से मना कर सकता है या संघर्ष की रिपोर्ट कर सकता है।
commands-restore = बहाल करें
commands-after = बाद में
commands-before = पहले
commands-compare = तुलना करें
commands-compare-two-versions-of-a-series = कमिट श्रृंखला के दो संस्करणों की तुलना करें, जैसे कि रीबेस से पहले और बाद में।
commands-no-commits-to-compare = तुलना के लिए कोई कमिट नहीं.
commands-compare-commit-ranges-2 = कमिट सीमाओं की तुलना करें: { $before } → { $after }
commands-search-the-last-200-entries = अंतिम 200 प्रविष्टियों में ढूंढें
commands-pattern-for-example-psd-or-assets = पैटर्न (उदाहरण के लिए *.psd या assets/**)
commands-track = ट्रैक
commands-track-with-git-lfs = Git LFS के साथ ट्रैक करें
commands-checking-the-local-cache = स्थानीय कैश जाँच रहा है…
commands-git-lfs-cache = Git LFS कैश
commands-git-lfs-found-no-cached-objects = Git LFS को सफाई के लिए कोई कैश की गई ऑब्जेक्ट नहीं मिला।

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
        [one] Git LFS ने { $size } कुल के { $count } कैश किया गया ऑब्जेक्ट पाया।
       *[other] Git LFS ने { $size } कुल के { $count } कैश किए गए ऑब्जेक्ट पाए।
    }
    पुराने रिविज़न को इन फ़ाइलों को फिर से डाउनलोड करने की आवश्यकता हो सकती है।

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } के पास इन बैकअप को सत्यापित करने के लिए कोई Git LFS बैच एंडपॉइंट नहीं है। कैश की समीक्षा यहां की जा सकती है।

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    कैश को साफ करने से पहले, Git LFS जाँचता है कि प्रत्येक उम्मीदवार { $remote } पर बैकअप किया गया है. यदि सत्यापन असफल हो जाता है, साफ करना बंद हो जाता है.

commands-review-git-lfs-cache-cleanup-2 = समीक्षा Git LFS कैश साफ करना
commands-verify-and-prune = सत्यापित करें और छंटें
commands-more-actions = अधिक क्रियाएँ
commands-reset-to-this-commit = इस कमिट में { $branch } रीसेट करें
commands-soft-keep-all-changes = सॉफ्ट - सभी परिवर्तनों को रखे रहें
commands-mixed-keep-working-copy-but-reset = मिश्रित — कार्यशील प्रति रखें लेकिन इंडेक्स रीसेट करें
commands-hard-discard-all-changes = कठिन - सभी परिवर्तनों को छोड़ें
commands-reset-to-this-commit-2 = इस कमिट में { $branch } रीसेट करें?
commands-hard-reset-throws-away-all-uncommitted = हार्ड रीसेट से कमिट नहीं किए गए सभी बदलाव मिट जाते हैं। पूर्ववत करने से ब्रांच अपनी पिछली स्थिति में लौट सकती है, लेकिन मिटाए गए बदलाव वापस नहीं मिलेंगे।
commands-reset-hard = हार्ड रीसेट
commands-fast-forward-to = { $branch } से { $to } तक तेज़ी से आगे बढ़ें
commands-merge-into-2 = { $branch } को { $into } में मिलाएँ
commands-rebase-onto = { $branch } को { $onto } पर रीबेस करें
commands-push-2 = पुश { $branch }
commands-move-to-without-a-merge-commit = मर्ज कमिट बनाए बिना { $branch } को { $to } पर ले जाएँ।
commands-merge-into-git-fast-forwards-when = { $branch } को { $into } में मर्ज करें। Git जब संभव हो तो फास्ट-फ़ॉरवर्ड करता है।
commands-replay-s-commits-on-top-of = { $branch } के कमिट्स को { $onto } पर फिर से चलाएँ।
commands-send-to-its-configured-push-destination = { $branch } अपने विन्यासित पुश गंतव्य भेजें.
commands-runs-in = { " " }{ $worktree } में चलता है।
commands-checks-out-in-this-worktree = { " " }इस वर्कट्री में { $branch } चेक आउट करें।
commands-updates-the-current-worktree = { " " }वर्तमान वर्कट्री को अपडेट करें।
commands-one-of-the-selected-refs-is = चयनित refs में से एक अब उपलब्ध नहीं है.
commands-one-of-the-selected-branches-changed = चयनित शाखाओं में से एक बदल गया है. वर्तमान शाखाओं की समीक्षा करें और फिर कोशिश करें.
commands-check-out-or-first-to-merge =  { $target } या { $source } को पहले मिलाने या रीबेस करने के लिए जाँचें.
commands-start-a-pull-request-from-into = { $source } से { $into } में एक पुल अनुरोध शुरू करें।
commands-open-the-pull-request-form-with = इन ब्रांचेस का चयन करके पुल अनुरोध फ़ॉर्म खोलें।
commands-branch-actions-2 = ब्रांच क्रियाएँ…
commands-checkout-2 = चेकआउट { $name }
commands-open-worktree-for = { $name } के लिए वर्कट्री खोलें
commands-squash-merge-into = स्क्वाश { $branch } को { $into } में मिलाएँ
commands-interactive-rebase-onto = इंटरैक्टिव रीबेस { $branch } को { $onto } पर
commands-push-3 = पुश { $name }
commands-compare-with-upstream-2 = अपस्ट्रीम · { $upstream } के साथ तुलना करें
commands-pull-fast-forward-only = { $name } खींचें (फास्ट- फॉरवर्ड ही)
commands-start-a-pull-request-from = { $name } से एक खींचें निवेदन प्रारंभ करें
commands-the-hosting-service = होस्टिंग सेवा
commands-view-pull-request-on =  pull request #{ $number } को { $host } पर देखें
commands-copy-link-for-pull-request =  pull अनुरोध #{ $number } के लिए लिंक की नक़ल करें
commands-explain-branch-changes-preview = AI से शाखा के बदलाव समझें (पूर्वावलोकन)
commands-set-upstream-now-deleted = अपस्ट्रीम सेट करें (अब { $upstream }, मिटाया गया)
commands-set-upstream-now = अपस्ट्रीम सेट करें (अब { $upstream })
commands-create-worktree-from = { $name } से वर्कट्री बनाएँ
commands-rename-commit = कमिट का नाम बदलें
commands-create-tag-here = टैग यहाँ बनाएँ
commands-remove-worktree-and-delete = वर्कट्री हटाएँ और { $name } डिलीट करें…
commands-delete = { $name } मिटाएँ
commands-delete-2 = { $n } मिटाएँ?
commands-delete-3 = मिटाएँ
commands-the-branch-label-is-removed-you = शाखा लेबल हटाया गया है. आप इसे पूर्ववत करें के साथ पूर्ववत कर सकते हैं.
commands-delete-and = { $branch } और { $upstream } मिटाएँ…
commands-delete-and-2 = { $branch } और { $upstream } मिटाएँ?
commands-the-local-branch-is-removed-undo = स्थानीय ब्रांच हटा दी जाती है (अनडू इसे पुनर्स्थापित करता है) और सभी के लिए रिमोट सर्वर पर { $upstream } हटा दिया जाता है।
commands-delete-both = दोनों मिटाएँ
commands-delete-from-the-remote = रिमोट से { $branch } मिटाएँ?
commands-this-removes-the-branch-on-the = यह सभी के लिए रिमोट सर्वर पर ब्रांच हटा देता है।
commands-hide-in-the-graph = ग्राफ में छुपाएँ
commands-show-in-the-graph = ग्राफ में दिखाएँ
commands-solo = सोलो
commands-stop-soloing-this-branch = इस शाखा को सोलो करना बंद करें
commands-pin-to-left = बाएँ पिन करें
commands-unpin-from-left = बाएँ से अनपिन करें
commands-stop-soloing-all-branches = सभी ब्रांचेस को सोलो करना रोकें
commands-copy-branch-name = शाखा नाम की नक़ल लें
commands-copy-commit-sha = कॉममिट की नक़ल करें
commands-copy-link-to-branch = शाखा में लिंक की नक़ल करें
commands-checkout-the-commit-at = { $name } पर कमिट चेकआउट करें
commands-stop-solo = सोलो रोकें
commands-show-annotation = एनोटेशन दिखाएँ
commands-this-tag-has-no-annotation = इस टैग में कोई एनोटेशन नहीं है.
commands-push-to-remote = रिमोट को { $name } पुश करें
commands-delete-from-remote = रिमोट से { $name } मिटाएँ
commands-delete-from = { $remote } से { $tag } मिटाएँ?
commands-delete-remote-tag = रिमोट टैग मिटाएँ
commands-this-deletes-the-tag-on-the = यह सभी के लिए रिमोट पर टैग को मिटा देता है. आपका स्थानीय टैग रखा जाता है.
commands-delete-locally = { $name } स्थानीय रूप से मिटाएँ
commands-copy-tag-name = टैग नाम की नक़ल लें
commands-copy-link-to-this-tag = इस टैग के लिए लिंक की नक़ल करें
commands-cherry-pick-commit = चुना हुआ कमिट लागू करें
commands-revert-commit = कमिट के बदलाव पलटें
commands-relative-to-parent = पैरेंट { $number } के सापेक्ष: { $sha }{ $summary }
commands-relative-to-parent-2 = पैरेंट { $number } के सापेक्ष { $action }?
commands-cherry-pick-merge-against-parent = मर्ज के परिवर्तनों को पैरेंट { $number } ({ $parent }) से तुलना करें।
commands-revert-merge-against-parent = मर्ज के परिवर्तनों को पैरेंट { $number } ({ $parent }) से अनडू करें।
commands-cherry-pick = चरी पिक करें
commands-revert = रीवर्ट करें
commands-bisect = बिसेक्ट
commands-mark-this-commit-good = इस कमिट को अच्छा चिह्नित करें
commands-mark-this-commit-bad = इस कमिट को खराब चिह्नित करें
commands-skip-this-commit = इस कमिट को छोड़ें
commands-start-bisect-here-bad = यहाँ द्विभाजन प्रारंभ करें (बुरा)
commands-known-good-commit-branch-or-tag = ज्ञात-अच्छा कमिट, शाखा, या टैग
commands-start-bisect = बिसेक्ट शुरू करें

commands-squash-commits =
    { $count ->
        [one] स्क्वाश { $count } कमिट
       *[other] स्क्वाश { $count } कमिट
    }

commands-cherry-pick-commits =
    { $count ->
        [one] { $count } कमिट चरी पिक करें
       *[other] { $count } कमिट्स चरी पिक करें
    }

commands-checkout-branch = शाखा चेकआउट करें
commands-checkout-this-commit-detached-head = इस कमिट को चेकआउट करें (विच्छेदित HEAD)
commands-this-commit = यह कमिट
commands-create-worktree-from-2 = से बनाएँ वर्कट्री
commands-create-annotated-tag-here = यहाँ एनोटेड टैग बनाएँ
commands-copy-commit-message = कमिट संदेश की नक़ल लें
commands-copy-link-to-this-commit = इस कमिट में लिंक की नक़ल करें
commands-create-fixup-commit-for-this-commit = इस कमिट के लिए fixup कमिट बनाएँ
commands-commit-the-currently-staged-changes-as = वर्तमान में स्टेज की गई परिवर्तनों को “{ $summary }” के लिए फिक्सअप के रूप में कमिट करें?
commands-create-fixup = फ़िक्सअप बनाएँ
commands-create-fixup-commit = तयशुदा कमिट बनाएँ
commands-rebase-onto-this-commit = इस कमिट पर रीबेस { $branch }
commands-edit-commit-history = कमिट इतिहास संपादित करें
commands-create-patch-from-commit = कमिट से पैच बनाएँ
commands-share-a-private-patch = निजी पैच साझा करें
commands-push-and-start-a-pull-request = { $branch } पुश करें और एक पुल अनुरोध शुरू करें
commands-compare-commit-against-working-directory = कमिट को कार्यशील निर्देशिका के साथ तुलना करें
commands-copy-branch-name-2 = शाखा नाम की नक़ल लें: { $name }
commands-pin-to-left-2 = बाएँ पिन करें: { $name }
commands-unpin-from-left-2 = { $name } को लेफ्ट से अनपिन करें
commands-solo-2 = सोलो: { $name }
commands-select-a-commit-on-the-checked = चेकआउट शाखा पर एक कमिट चुनें

commands-interactive-rebase-children-of =
    { $count ->
        [one] { $sha } के { $count } चाइल्ड का इंटरैक्टिव रीबेस
       *[other] इंटरैक्टिव रीबेस { $sha } के { $count } बच्चे
    }

commands-interactive-rebase-from-here = इंटरैक्टिव रीबेस { $branch } यहाँ से

commands-recompose-commits-with-ai =
    { $count ->
        [one] AI के साथ यहाँ से { $count } कमिट को फिर से बनाएँ
       *[other] एआई के साथ यहाँ से { $count } कमिट को फिर से बनाएँ
    }

commands-squash-into-the-commit-below = नीचे के कमिट में स्क्वैश करें
commands-drop-commit = कमिट ड्रॉप करें
commands-move-commit-up = कमिट ऊपर खिसकाएँ
commands-move-commit-down = कमिट नीचे खिसकाएँ
commands-apply-stash = स्टैश लागू करें
commands-create-branch-from-stash-2 = स्टैश से ब्रांच बनाएं…
commands-edit-stash-message = स्टैश संदेश संपादित करें
commands-stash-message = स्टैश संदेश
commands-delete-stash = स्टैश हटाएं
commands-delete-this-stash = इस स्टैश को हटाएँ?
commands-copy-stash-sha = स्टैश sha कॉपी करें
commands-apply-stashed-file = स्टैश की गई फ़ाइल लागू करें
commands-restore-file-from-this-commit = इस कमिट से फ़ाइल बहाल करें
commands-replace-in-the-working-folder-with = कार्यशील फ़ोल्डर में { $file } को { $sha } से उसके संस्करण से बदल दें? इसके मौजूदा परिवर्तन बैकअप के रूप में रखे जाते हैं जिसे आप क्रियाओं से बहाल कर सकते हैं.
commands-restore-this-file = इस फ़ाइल को बहाल करें?
commands-unstage = स्टेज से हटाएँ
commands-stage = स्टेज करें
commands-stash-file = फ़ाइल स्टैश करें
commands-discard-changes = बदलाव त्यागें
commands-discard-unstaged-changes-to-the-rename = { $file } के स्टेज नहीं की गई परिवर्तनों को त्यागें? नाम बदलना स्टेज किया हुआ रहेगा। आप इसे अनडू कर सकते हैं।
commands-discard-all-changes-to-you-can = { $file } में किए गए सभी परिवर्तनों को मिटाएं? आप इसे पहले जैसा कर सकते हैं.
commands-discard = बदलाव छोड़ें
commands-discard-changes-2 = परिवर्तनों को मिटाएं?
commands-ignore-this-file = इस फ़ाइल को नज़रअंदाज़ करें
commands-ignore-all-files-in = "{ $folder }" में सभी फ़ाइलों को नज़रअंदाज़ करें
commands-ignore-all-files-with-extension = एक्सटेंशन { $extension } के साथ सभी फ़ाइलों को नज़रअंदाज़ करें
commands-ignore = अनदेखा करें
commands-ignore-and-stop-tracking = अनदेखा करें तथा ट्रैकिंग रोकें
commands-track-files-with-git-lfs = Git LFS के साथ { $extension } फ़ाइलों को ट्रैक करें
commands-create-patch-from-file-changes = फ़ाइल परिवर्तनों से पैच बनाएँ
commands-delete-file = फ़ाइल मिटाएँ
commands-delete-file-2 = फ़ाइल मिटाएँ
commands-delete-this-file = इस फ़ाइल को मिटाएं?
commands-permanently-delete-from-the-working-directory = क्या आप कार्य निर्देशिका से { $file } को हमेशा के लिए मिटाना चाहते हैं? जो सामग्री स्टेज या ट्रैक नहीं की गई है वह खो जाएगी। स्टेज किए गए बदलाव सुरक्षित रहेंगे।
commands-lock-file = फ़ाइल तालाबंद करें
commands-unlock-file = फ़ाइल ताला खोलें
commands-track-this-extension-and-require-a = इस एक्सटेंशन को ट्रैक करें और एक लॉक की आवश्यकता है
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = बाहरी डिफ़ औज़ार में खोलें
commands-open-in-external-merge-tool = बाहरी मर्ज टूल में खोलें
commands-copy-file-path = फ़ाइल पथ की नक़ल बनाएँ

commands-stage-files =
    { $count ->
        [one] { $count } फ़ाइल स्टेज करें
       *[other] { $count } फ़ाइलें स्टेज करें
    }

commands-unstage-files =
    { $count ->
        [one] { $count } फ़ाइल स्टेज से हटाएँ
       *[other] { $count } फ़ाइलें स्टेज से हटाएँ
    }

commands-stash-files =
    { $count ->
        [one] { $count } फ़ाइल स्टैश करें
       *[other] { $count } फ़ाइलें स्टैश करें
    }

commands-discard-changes-to-files =
    { $count ->
        [one] { $count } फ़ाइल में किए गए परिवर्तनों को छोड़ें
       *[other] { $count } फ़ाइलों में किए गए परिवर्तनों को छोड़ें
    }

commands-discard-all-changes-to-files =
    { $count ->
        [one] { $count } फ़ाइल में किए गए सभी परिवर्तनों को मिटाएं? आप इसे पहले जैसा कर सकते हैं.
       *[other] { $count } फ़ाइलों में किए गए सभी परिवर्तनों को मिटाएं? आप इसे पहले जैसा कर सकते हैं.
    }

commands-delete-files =
    { $count ->
        [one] { $count } फ़ाइल मिटाएँ
       *[other] { $count } फ़ाइलें मिटाएँ
    }

commands-delete-these-files = इन फ़ाइलों को मिटाएं?

commands-permanently-delete-files =
    { $count ->
        [one] कार्यशील डिरेक्ट्री से स्थायी रूप से { $count } फ़ाइल मिटाएँ?
       *[other] कार्यशील निर्देशिका से स्थायी रूप से { $count } फ़ाइलों को मिटाएँ?
    }

commands-delete-files-2 = फ़ाइलें मिटाएँ
commands-copy-file-paths = फ़ाइल पथ की नक़ल बनाएँ
commands-copy-file-contents-to-clipboard = क्लिपबोर्ड में फ़ाइल की सामग्रियों की नक़ल बनाएँ
commands-open-in = { $editor } में खोलें
commands-open-file-in-default-program = डिफ़ॉल्ट प्रोग्राम में फ़ाइल खोलें
commands-file-history-2 = फ़ाइल इतिहास
commands-containing-folder-history = कंटेनिंग फ़ोल्डर इतिहास
commands-repo-actions = रिपॉज़िटरी क्रियाएँ
commands-navigation = नेविगेशन
commands-command-palette = कमांड रंगदानी
commands-ui = यूआई
commands-fetch-all = सभी फ़ेच करें
commands-pull = पुल
commands-push = पुश
commands-create-branch = ब्रांच बनाएँ
commands-checkout = चेकआउट करें
commands-switch-branch = शाखा स्विच करें
commands-branch-actions = ब्रांच क्रियाएँ
commands-merge-rebase-fast-forward-compare-branches = मर्ज रीबेस फास्ट-फॉरवर्ड तुलना करें शाखाएँ ड्रैग ड्रॉप
commands-create-tag = टैग बनाएँ
commands-stash = स्टैश
commands-stash-and-keep-staged-changes = स्टेज किए गए बदलाव बनाए रखते हुए स्टैश करें
commands-stash-untracked-files-only = केवल ट्रैक न की गई फ़ाइलें स्टैश करें
commands-pop-stash = Stash pop
commands-stage-all-changes = सभी स्टेज करें
commands-unstage-all-changes = सभी को स्टेज से हटाएँ
commands-discard-all-changes = सभी बदलाव छोड़ें
commands-reset-hard-all = सभी हार्ड रीसेट करें
commands-undo = पूर्ववत करें
commands-redo = फिर से करें
commands-focus-commit-message = कमिट संदेश पर फ़ोकस करें
commands-view-working-directory-changes-wip = कार्यशील डिरेक्ट्री परिवर्तन देखें
commands-search-commits = कमिट खोजें
commands-review-commit-ai-context = समीक्षा कमिट एआई संदर्भ
commands-file-history = फ़ाइल इतिहास
commands-history = इतिहास
commands-blame = ब्लेम
commands-open-repo-in-vs-code = रिपॉज़िटरी को VS Code में खोलें
commands-command-line-console = कमांड लाइन कंसोल
commands-open-external-terminal = बाहरी टर्मिनल खोलें
commands-folder-explorer-finder = फ़ोल्डर एक्सप्लोरर ढूंढने वाला
commands-open-in-file-manager = फ़ाइल प्रबंधक में खोलें
commands-open-in-external-diff-merge-tool = बाहरी डिफ/मिलाएं औज़ार में खोलें
commands-configure-gitflow = Gitflow कॉन्फ़िगर करें
commands-configure-lfs = LFS कॉन्फ़िगर करें
commands-initialize-lfs-on-this-repo = इस भंडार पर LFS प्रारंभ करें
commands-prune-lfs-storage = Prune LFS भंडारण
commands-review-git-lfs-cache-cleanup = समीक्षा Git LFS कैश साफ- सफाई
commands-configure-commit-signing = कॉम्मिट हस्ताक्षर कॉन्फ़िगर करें
commands-gpg-ssh-accounts-identity = जीपीजी एसएसएच खाता पहचान
commands-add-remote = रिमोट जोड़ें
commands-set-upstream = अपस्ट्रीम सेट करें
commands-add-a-new-worktree = एक नया वर्कट्री जोड़ें
commands-add-submodule = सब- मॉड्यूल जोड़ें
commands-compare-commit-ranges = कमिट सीमाओं की तुलना करें
commands-repository-maintenance = भंडार मेंटेनेंस
commands-go-to-head = HEAD पर जाएँ
commands-go-to-line = पंक्ति पर जाएँ
commands-next-change = अगला परिवर्तन
commands-previous-change = पिछला बदलाव
commands-fetch-more-repository-history = अधिक रिपॉज़िटरी इतिहास फ़ेच करें
commands-recover-commits-from-reflog = reflog से कमिट को पुनर्प्राप्त करें
commands-clean-up-local-branches = स्थानीय ब्रांच साफ़ करें
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab बिटबकेट अज़ूर जीआईआर ट्रिलो कनेक्ट
commands-integrations = एकीकरण
commands-sparse-checkout = स्पार्स चेकआउट
commands-new-tab = नया टैब
commands-close-tab = टैब बंद करें
commands-reopen-closed-tab = बन्द टैब फिर से खोलें
commands-open-tabs-list = टैब सूची खोलें
commands-jump-to-the-next-open-tab = अगले खुले टैब पर जाएँ
commands-jump-to-the-previous-open-tab = पिछले खुले टैब पर जाएँ
commands-move-tab-left = टैब बाईं ओर ले जाएँ
commands-reorder-rearrange = पुनर्व्यवस्थित करें
commands-move-tab-right = टैब दाईं ओर ले जाएँ
commands-select-tab-1 = टैब 1 चुनें
commands-select-tab-2 = टैब 2
commands-select-tab-3 = टैब 3
commands-select-tab-4 = टैब 4 को चुनें
commands-select-tab-5 = टैब 5को चुनें
commands-select-tab-6 = टैब 6 को चुनें
commands-select-tab-7 = टैब 7 को चुनें
commands-select-tab-8 = टैब 8 चुनें
commands-select-tab-9 = टैब 9 को चुनें
commands-open-repo = रिपॉज़िटरी खोलें
commands-search-for-a-repository-to-open = खोलने के लिए भंडार के लिए ढूंढें
commands-clone-repo = रिपॉज़िटरी क्लोन करें
commands-init-repo = रिपॉज़िटरी बनाएँ
commands-initialize-create = आरंभ करें बनाएँ
commands-open-workspaces = कार्यस्थान खोलें
commands-manage-workspaces = कार्यस्थान प्रबंधित करें
commands-workspace-group-repositories-create-delete-expor = वर्कस्पेस ग्रुप रिपॉज़िटरी बनाएँ हटाएँ निर्यात करें
commands-open-repo-management = ओपन रेपोसिटरी प्रबंधन
commands-repositories-favorites-recent-fetch-all-pull = रिपॉज़िटरी पसंदीदा हालिया फ़ेच सभी पुल सभी
commands-open-favorite-repo-1 = पसंदीदा रिपॉज़िटरी 1 खोलें
commands-open-favorite-repo-2 = पसंदीदा रिपॉज़िटरी 2 खोलें
commands-open-favorite-repo-3 = पसंदीदा रिपॉज़िटरी 3 खोलें
commands-open-favorite-repo-4 = पसंदीदा रिपॉज़िटरी 4 खोलें
commands-open-favorite-repo-5 = पसंदीदा रिपॉज़िटरी 5 खोलें
commands-open-favorite-repo-6 = पसंदीदा रिपॉज़िटरी 6 खोलें
commands-open-favorite-repo-7 = पसंदीदा रिपॉज़िटरी 7 खोलें
commands-open-favorite-repo-8 = पसंदीदा भंडार 8 खोलें
commands-open-favorite-repo-9 = पसंदीदा रिपॉज़िटरी 9 खोलें
commands-toggle-command-palette = कमांड रंगदानी टॉगल करें
commands-toggle-left-panel = बायाँ फलक टॉगल करें
commands-toggle-commit-details-panel = कॉम्मिट विवरण फलक टॉगल करें
commands-in-app-terminal-command-line-console = इन- ऐप टर्मिनल कमांड लाइन कंसोल
commands-toggle-terminal-panel = टर्मिनल फलक टॉगल करें
commands-new-terminal-tab = नया टर्मिनल टैब
commands-close-terminal-tab = टर्मिनल टैब बन्द करें
commands-next-terminal-tab = अगला टर्मिनल टैब
commands-previous-terminal-tab = पिछला टर्मिनल टैब
commands-select-terminal-tab-1 = टर्मिनल टैब 1 चुनें
commands-select-terminal-tab-2 = टर्मिनल टैब 2
commands-select-terminal-tab-3 = टर्मिनल टैब 3
commands-select-terminal-tab-4 = टर्मिनल टैब 4 को चुनें
commands-select-terminal-tab-5 = टर्मिनल टैब5चुनें
commands-select-terminal-tab-6 = टर्मिनल टैब 6 को चुनें
commands-select-terminal-tab-7 = टर्मिनल टैब 7 को चुनें
commands-select-terminal-tab-8 = टर्मिनल टैब 8 चुनें
commands-select-terminal-tab-9 = टर्मिनल टैब 9 को चुनें
commands-increase-zoom = ज़ूम बढ़ाएँ
commands-decrease-zoom = ज़ूम घटाएँ
commands-reset-zoom = ज़ूम रीसेट करें
commands-toggle-toolbar-labels = औज़ार पट्टी लेबल टॉगल करें
commands-toggle-menus-in-title-bar = शीर्षक पट्टी में मेन्यू टॉगल करें
commands-switch-theme = थीम बदलें
commands-switch-to-profile = प्रोफ़ाइल में स्विच करें
commands-keyboard-shortcuts = कीबोर्ड शॉर्टकट
commands-preferences-options = प्राथमिकताएँ विकल्प
commands-settings = सेटिंग
commands-activity-log = क्रिया लॉग
commands-logs = लॉग्स
commands-filter-the-left-panel = बायाँ फलक फ़िल्टर करें
commands-toggle-full-screen = फुल स्क्रीन टॉगल करें
commands-global = वैश्विक
commands-repository = रिपॉज़िटरी
commands-terminal = टर्मिनल
commands-open-a-repository-first = पहले एक भंडार खोलें
commands-open-a-files-changes-first = पहले फ़ाइल के परिवर्तन खोलें
commands-external-comparison-of-saved-commits-ranges = सहेजी गई कमिट्स, रेंज और स्टैश की बाहरी तुलना उपलब्ध नहीं है। इस चयन के लिए इन-ऐप डिफ़ (diff) का उपयोग करें।
commands-there-is-no-favorite-repository = पसंदीदा रिपॉज़िटरी { $number } नहीं है।
commands-editor-ide = { $group } आईडीई संपादक
commands-open-repo-in = { $name } में भंडार खोलें
commands-local-branch = स्थानीय शाखा
commands-remote-branch = रिमोट शाखा
commands-tag = टैग
commands-current-choice = वर्तमान
commands-workspace = कार्यस्थान

commands-workspace-repositories =
    { $count ->
        [one] { $count } रिपॉज़िटरी
       *[other] { $count } रिपॉज़िटरी
    }

commands-local = स्थानीय
commands-remote = रिमोट
commands-branches = ब्रांचें
commands-tags = टैग
commands-files = फ़ाइलें
commands-search-for-commands-and-actions-e = कमांड और कार्रवाइयाँ खोजें (जैसे रिपॉज़िटरी खोलें)
commands-search-for-a-branch-to-checkout = चेकआउट के लिए शाखा के लिए खोजें
commands-choose-the-source-branch = स्रोत शाखा चुनें
commands-choose-the-target-branch-or-tag = लक्ष्य शाखा या टैग चुनें
commands-search-for-a-file-to-view = इतिहास/ब्लेम देखने के लिए फ़ाइल खोजें
commands-search-for-a-file-to-view-2 = किसने क्या किया यह देखने के लिए फ़ाइल खोजें (यानी इसका blame)
commands-search-for-a-theme-to-switch = स्विच करने के लिए प्रसंग के लिए ढूंढें
commands-search-for-a-profile-to-switch = स्विच करने के लिए प्रोफ़ाइल के लिए ढूंढें
commands-search-for-a-workspace-to-open = खोलने के लिए कार्यस्थान के लिए खोजें
commands-loading-files = फ़ाइलें लोड कर रहा है…
commands-no-matches = कोई मिलान नहीं
commands-filter-shortcuts-f = फ़िल्टर शॉर्टकट ({ $menu } + F)
commands-preview-default-for = { $command } के लिए पूर्वावलोकन डिफ़ॉल्ट
commands-reset = रीसेट
commands-press-keys = कीज़ दबाएँ…
commands-click-then-press-the-new-keys = क्लिक करे, फिर नई कुंजियाँ दबाये (Esc रद्द करता है, Backspace हटाता है)
commands-same-scope-conflict = समान- स्कोप संघर्ष
commands-context-overlap = संदर्भ ओवरलैप
commands-available-throughout-gitcraft-including-its-text = GitCraft में उपलब्ध, जिसमें इसके टेक्स्ट फ़ील्ड शामिल हैं।
commands-available-throughout-gitcraft-when-a-text =  जब एक पाठ क्षेत्र में फोकस नहीं है तो GitCraft में उपलब्ध है.
commands-requires-an-open-repository-editor-shortcuts = एक खुले भंडार की आवश्यकता है. संपादक शॉर्टकट प्राथमिकता लेते हैं जब उनके फलक कुंजी को संभालते हैं.
commands-controls-the-built-in-terminal-for = सक्रिय भंडार के लिए अंतर्निर्मित टर्मिनल को नियंत्रित करता है.

commands-also-assigned-to =
    { $scope }
    { $hint }

    को भी आबंटित
    { $others }

commands-no-shortcut = कोई शॉर्टकट नहीं
commands-default = डिफ़ॉल्ट · { $shortcut }
commands-restore-default = डिफ़ॉल्ट बहाल करें
commands-cancel = रद्द करें
commands-default-also-assigned-to = डिफ़ॉल्ट को { $overlaps } को भी सौंपा गया
commands-built-in = अंतर्निर्मित
commands-select-a-graph-row = ग्राफ पंक्ति चुनें
commands-stage-or-unstage-the-file-in = अंतर में फ़ाइल को स्टेज करें या स्टेज से हटाएँ
commands-save-file-edits = फ़ाइल संपादन सहेजें
commands-custom-shortcuts-need-ctrl-alt-or = कस्टम शॉर्टकट के लिए Ctrl, Alt, या प्लेटफॉर्म मॉडिफ़ायर (या एक F कुंजी) की आवश्यकता होती है।
commands-arrow-keys-or-j-k = ↑ / ↓ या J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = प्रथम या अंतिम लोड ग्राफ पंक्ति चुनें
commands-clear-the-graph-selection-or-close = ग्राफ चयन साफ करें या सक्रिय दृश्य बंद करें
commands-commit-from-the-summary-or-description = सारांश या वर्णन से कमिट करें

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    परिवर्तन जो { $file } पर लागू होंगे (+ पंक्ति बहाल करता है, - पंक्ति हटाता है)

    { $changes }

commands-discard-preview-limited = पूर्वावलोकन छोटा किया गया. क्रिया में पूरा चयन शामिल है.
commands-select-the-line-in-the-file-editor = फ़ाइल संपादक में पंक्ति चुनें, फिर अगला
commands-insert-a-line-below-or-above-in-the = फ़ाइल संपादक में नीचे या ऊपर एक लाइन डालें
commands-indent-or-outdent-lines-in-the-file = फ़ाइल संपादक में पंक्तियों को हाशिया या आउटहेन्ड करें
commands-expand-or-shrink-the-selection-in-the = फ़ाइल संपादक में चयन को विस्तारित या संकुचित करें

commands-discard-inverse-with-mode =
    { $file } में इन लाइनों को हटाने से निम्नलिखित फ़ाइल मोड परिवर्तन भी उलट जाता है।
    { $mode }

    पुनर्स्थापित करने के लिए लाइनें (+) या हटाने के लिए (-)
    { $changes }
