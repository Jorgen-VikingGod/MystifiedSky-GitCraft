diff-unstaged = स्टेज नहीं की गई
diff-staged = स्टेज की गई
diff-working-folder = कार्यशील फ़ोल्डर
diff-copy-previous-path = पिछला पथ नक़ल करें
diff-previous-path = पिछला पथ
diff-copy-current-path = वर्तमान पथ की नक़ल बनाएँ
diff-current-path = वर्तमान पथ
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB

diff-size-bytes =
    { $count ->
        [one] { $count } बाइट
       *[other] { $count } बाइट्स
    }

diff-cached-locally = स्थानीय रूप से कैश किया गया
diff-download-required = डाउनलोड आवश्यक
diff-git-lfs-status-unavailable = Git LFS स्थिति अनुपलब्ध
diff-git-lfs-object = Git LFS वस्तु
diff-object = ऑब्जेक्ट { $oid }
diff-object-2 = ऑब्जेक्ट { $old } → { $oid }
diff-install-or-enable-git-lfs-to = संग्रहित वस्तु को पुनर्प्राप्त करने के लिए Git LFS को संस्थापित या सक्षम करें.
diff-the-working-file-contains-a-pointer = कार्यशील फ़ाइल में एक संकेतक है. इसे बहाल करने से पहले वस्तु को डाउनलोड करें.
diff-gitcraft-could-not-verify-this-pointer = GitCraft इस पॉइंटर को स्टेज की गई और कमिट की गई फ़ाइल के विरुद्ध सत्यापित नहीं कर सका। उन संस्करणों और किसी भी Git LFS एक्सटेंशन की जाँच करें।
diff-restore-the-working-file-to-replace = कैश की गई सामग्री के साथ संकेतक को बदलने के लिए कार्यशील फ़ाइल को बहाल करें.
diff-download-this-revisions-object-to-the = इस संशोधन की वस्तु को स्थानीय कैश में डाउनलोड करें.
diff-the-object-is-available-in-the = इस संशोधन के लिए वस्तु कैश में उपलब्ध है.
diff-download-object = ऑब्जेक्ट डाउनलोड करें
diff-restore-working-file = कार्यशील फ़ाइल बहाल करें
diff-reveal-working-file = कार्यशील फ़ाइल दिखाएँ
diff-file-exceeds-the-preview-limit = फ़ाइल { $limit } पूर्वावलोकन सीमा से अधिक है
diff-binary-file = द्विचर फ़ाइल
diff-after = बाद में
diff-before = पहले
diff-load-preview-up-to-20-mib = लोड पूर्वावलोकन (20 MiB तक)
diff-the-file-no-longer-matches-the = फ़ाइल अब एनकोडिंग पूर्वावलोकन से मेल नहीं खाता. सहेजना से पहले फॉर्मेट को फिर से जाँचें.
diff-encoding = एनकोडिंग
diff-keep-current-encoding = वर्तमान एनकोडिंग बनाए रखें
diff-utf-8-with-bom = BOM के साथ UTF-8
diff-line-endings = लाइन एंडिंग्स
diff-keep-normal-save-behavior = सामान्य सहेजें व्यवहार बनाए रखें
diff-convert-all-to-lf = सभी को LF में बदलें
diff-convert-all-to-crlf = सभी को CRLF में बदलें

diff-only-the-line-endings-changed =
    केवल लाइन एंडिंग बदली हैं। प्रत्येक लाइन को अपरिवर्तित के रूप में दिखाया गया है।
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] मिश्रित CRLF और LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] मिश्रित CRLF और LF
    }

diff-preview = पूर्वावलोकन
diff-review-file-format = फ़ाइल फॉर्मेट देखें
diff-file-format-preview-unavailable = फ़ाइल प्रारूप पूर्वावलोकन अनुपलब्ध है

diff-file-format-summary =
    { $file }

    भंडार डिकोडर · { $decoder }
    नई संपादक पंक्तियाँ · { $editor_endings }

    डिस्क पर
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } बाइट
       *[other] { $original_bytes } बाइट्स
    }

    सहेजने के बाद
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } बाइट
       *[other] { $output_bytes } बाइट्स
    }

diff-preview-file-format = फ़ाइल प्रारूप पूर्वावलोकन
diff-save-reviewed-format = समीक्षा फ़ॉर्मेट सहेजें
diff-the-editor-changed-review-the-file = संपादक बदल गया. फ़ाइल फॉर्मेट को फिर से जाँचें.
diff-saved = { $name } सहेजा गया
diff-save-this-file-as-utf-8 = इस फ़ाइल को UTF-8 के रूप में सहेजें?
diff-the-current-encoding-cannot-represent-every = वर्तमान एन्कोडिंग हर कैरेक्टर का प्रतिनिधित्व नहीं कर सकती। मूल फ़ाइल अपरिवर्तित है। अपने टेक्स्ट को संरक्षित करने के लिए इस फ़ाइल को बाइट-ऑर्डर मार्क के साथ UTF-8 में परिवर्तित करें?
diff-save-as-utf-8 = UTF-8 के रूप में सहेजें
diff-some-bytes-could-not-be-decoded = कुछ बाइट्स को डिकोड नहीं किया जा सका। संपादन से पहले सही रिपॉज़िटरी एन्कोडिंग चुनें।
diff-back-to-commit-details-esc = कमिट विवरणों में वापस जाएँ (Esc)
diff-back-to-comparison-esc = तुलना में वापस जाएँ (Esc)
diff-back-to-working-changes-esc = काम करने वाले परिवर्तनों पर वापस जाएं (Esc)
diff-unstage-file = फ़ाइल को स्टेज से हटाएँ
diff-stage-file = फ़ाइल स्टेज करें
diff-binary = द्विचर
diff-previous-change = पिछला बदलाव
diff-next-change = अगला परिवर्तन
diff-previous-change-shortcut = पिछला बदलाव ({ $shortcut })
diff-next-change-shortcut = अगला परिवर्तन ({ $shortcut })
diff-diff-view = डिफ़ दृश्य
diff-file-view = फ़ाइल दृश्य
diff-hunk-view = हंक दृश्य
diff-inline-view = इनलाइन दृश्य
diff-split-view = विभाजित दृश्य
diff-diff-display-settings = डिफ़ प्रदर्शन विन्यास
diff-display = प्रदर्शक
diff-word-wrap = शब्द रैप
diff-moved-to-line = पंक्ति { $line } पर खिसका
diff-moved-from-line = पंक्ति { $line } से हटाया गया
diff-collapse-unchanged-lines = अपरिवर्तित लाइनों को समतल करें

diff-show-hidden-unchanged-lines =
    { $count ->
        [one] 1 अपरिवर्तित पंक्ति दिखाएँ
       *[other] { $count } अपरिवर्तित पंक्तियाँ दिखाएँ
    }

diff-diff-options = डिफ़ विकल्प
diff-whitespace = श्वेतस्थान
diff-show-all-whitespace-changes = सभी सफेद जगह परिवर्तन दिखाएँ
diff-ignore-whitespace-at-line-ends = पंक्ति अंत में सफेद जगहों को नज़रअंदाज़ करें
diff-ignore-changes-in-indentation-and-spacing = हाशिया तथा स्पेसिंग में परिवर्तनों को नज़रअंदाज़ करें
diff-ignore-all-whitespace = सभी श्वेतस्थानों को नज़रअंदाज़ करें
diff-line-matching = लाइन मिलान
diff-algorithm-git-default = Git डिफ़ॉल्ट
diff-algorithm-myers = माइर्सusa. kgm
diff-algorithm-minimal = न्यूनतम
diff-algorithm-patience = धैर्य
diff-algorithm-histogram = हिस्टोग्राम
diff-context-lines = संदर्भ लाइनें
diff-reset-diff-options = डिफ़ विकल्प रीसेट करें
diff-preview-the-markdown = मार्कडाउन पूर्वावलोकन करें
diff-show-the-markdown-code = मार्कडाउन कोड दिखाएँ
diff-find-in-file = फ़ाइल में ढूंढें
diff-lfs-locked-by-you = LFS आप द्वारा तालाबंद
diff-another-user = दूसरा उपयोगकर्ता
diff-lfs-locked-by = LFS { $owner } द्वारा तालाबंद
diff-could-not-verify-lfs-lock = LFS ताला सत्यापित नहीं कर सका
diff-checking-lfs-lock = LFS ताला जाँच रहा है…
diff-lfs-read-only = LFS सिर्फ पढ़ने योग्य
diff-lock-file = फ़ाइल तालाबंद करें
diff-edit-in-working-directory = कार्यशील डिरेक्ट्री में संपादित करें
diff-edit-this-file = इस फ़ाइल का संपादन करें
diff-edit-the-working-folder-copy-of = इस फ़ाइल की कार्यशील फ़ोल्डर प्रतिलिपि संपादित करें
diff-save-changes = परिवर्तन सहेजें
diff-save-ctrl-s = सहेजें (Ctrl+S)
diff-cancel = रद्द करें
diff-review-format = समीक्षा फॉर्मेट…
diff-blame = ब्लेम
diff-history = इतिहास
diff-open-the-current-file-in-your = वर्तमान फ़ाइल को आपके कॉन्फ़िगर किए संपादक में खोलें
diff-open-working-copy = कार्यशील प्रतिलिपि खोलें
diff-this-file-does-not-exist-in = यह फ़ाइल कार्यशील डिरेक्ट्री में मौजूद नहीं है.
diff-loading = लोड हो रहा है…
diff-this-diff-exceeded-the-hunk-limit = यह डिफ हंक सीमा से अधिक है. फ़ाइल स्तर क्रियाओं के साथ पूरी तुलना दिखा रहा है.
diff-find-in-modified = परिवर्धित में ढूंढें
diff-find-in-original = मूल में खोजें
diff-comparing = तुलना कर रहा है…
diff-loading-diff = डिफ़ लोड कर रहा है…
diff-no-text-changes-to-show = दिखाने के लिए कोई पाठ परिवर्तन नहीं.

diff-show-unchanged-lines-above =
    { $count ->
        [one] ऊपर 1 और अपरिवर्तित पंक्ति दिखाएँ
       *[other] ऊपर { $count } अधिक अपरिवर्तित पंक्तियों को दिखाएँ
    }

diff-show-unchanged-lines-below =
    { $count ->
        [one] 1 और अपरिवर्तित लाइन दिखाएँ
       *[other] { $count } और अपरिवर्तित लाइनें दिखाएं
    }

diff-stage-hunk = हंक स्टेज करें

diff-stage-lines =
    { $count ->
        [one] { $count } लाइन स्टेज करें
       *[other] { $count } लाइन्स स्टेज करें
    }

diff-discard-hunk = हंक हटाएँ

diff-discard-lines =
    { $count ->
        [one] { $count } लाइन हटाएँ
       *[other] { $count } लाइनें हटाएँ
    }

diff-stash-hunk = हंक स्टैश करें
diff-stash-selected-lines = चयनित लाइन्स स्टैश करें
diff-unstage-hunk = हंक अनस्टेज करें

diff-unstage-lines =
    { $count ->
        [one] { $count } लाइन अनस्टेज करें
       *[other] { $count } लाइन्स अनस्टेज करें
    }

diff-stash-lines =
    { $count ->
        [one] { $count } लाइन स्टैश करें
       *[other] { $count } लाइन्स स्टैश करें
    }

diff-select-all-changes-in-hunk = सभी परिवर्तनों को चुनें
diff-clear-line-selection = पंक्ति चयन साफ करें

diff-copy-lines =
    { $count ->
        [one] { $count } पंक्ति नक़ल करें
       *[other] { $count } पंक्तियों की नक़ल लें
    }

diff-copy-hunk = हंक कॉपी करें
diff-revert-hunk-in-working-tree = वर्किंग ट्री में हंक रीवर्ट करें

diff-revert-lines-in-working-tree =
    { $count ->
        [one] वर्किंग ट्री में { $count } लाइन रीवर्ट करें
       *[other] वर्किंग ट्री में { $count } लाइन्स रीवर्ट करें
    }

diff-apply-the-inverse-of-this-hunk = इस हंक के विपरीत को अपने कार्यशील निर्देशिका में लागू करें

diff-discard-lines-confirm =
    { $count ->
        [one] { $count } लाइन हटाएँ?
       *[other] { $count } लाइनें हटाएँ?
    }

diff-discard-this-hunk = इस हंक को हटाएँ?
diff-discard = बदलाव छोड़ें
diff-these-changes-are-removed-from-the = ये परिवर्तन कार्यशील फ़ोल्डर से हटा दिए गए हैं. आप उन्हें पहले जैसा करने के साथ वापस ला सकते हैं.

diff-fold-line =
    { $action ->
        [unfold] लाइन { $line } को खोलें
       *[fold] लाइन { $line } को मोड़ें
    }

diff-go-to-sticky-line = पंक्ति { $line } पर जाएँ
diff-fold-all = सभी को मोड़ें
diff-unfold-all = सभी को खोलें
diff-side-by-side = अगल-बगल
diff-swipe = स्वाइप
diff-onion-skin = ऑनियन स्किन
diff-difference = अंतर
diff-image-view = छवि
diff-swipe-position = स्वाइप की स्थिति
diff-swipe-how-to = विभाजक को खिसकाने के लिए खींचें, पैन करने के लिए Shift दबाए रखें और खींचें, या इस पर फ़ोकस करें और तीर कुंजियों का उपयोग करें।
diff-needs-both-versions = दोनों संस्करणों की आवश्यकता है
diff-fit = फिट
diff-actual-size = वास्तविक आकार
diff-show-one-image-pixel-per-screen = प्रति स्क्रीन पिक्सेल एक छवि पिक्सेल दिखाएँ
diff-linked-zoom = लिंक्ड ज़ूम
diff-after-opacity = अपारदर्शिता के बाद
diff-drag-to-pan-both-images = दोनों छवियों को पैन करने के लिए खींचें
diff-drag-to-pan = पैन करने के लिए खींचें
diff-image-sensitivity = संवेदनशीलता
diff-image-sensitivity-tip = एक पिक्सेल को कितना अलग होना चाहिए ताकि वह बदला हुआ गिना जाए। कम मान अधिक सख़्त है।
diff-comparing-images = छवियों की तुलना हो रही है…

diff-image-pixels-changed =
    { $count ->
        [one] { $count } पिक्सेल बदला ({ $percent } %)
       *[other] { $count } पिक्सेल बदले ({ $percent } %)
    }

diff-images-identical = छवियाँ एक जैसी हैं।
diff-image-different-sizes = छवियों के आकार अलग-अलग हैं; ओवरलैप से बाहर के क्षेत्र बदले हुए गिने जाते हैं।
diff-image-compared-reduced = आकार घटाकर तुलना की गई।
diff-could-not-compare-images = इन छवियों की तुलना नहीं हो सकी: { $error }
diff-image-too-large = { $width } × { $height } पिक्सेल रेंडर करने के लिए बहुत बड़े हैं
diff-no-image = कोई छवि नहीं
diff-loading-image = छवि लोड कर रहा है…
diff-could-not-preview-this-image = इस छवि का पूर्वावलोकन नहीं कर सका
diff-json-syntax-error = JSON सिंटैक्स त्रुटि। { $error }
diff-synchronize-scrolling = स्क्रॉल सिंक्रनाइज़ करें
diff-resize-comparison-panes = तुलना फलक का आकार बदलें
diff-original = मूल
diff-modified = परिवर्धित
diff-cursor-undo = कर्सर अनडू
diff-cursor-redo = कर्सर रीडू
diff-copy-with-syntax-highlighting = सिंटेक्स उभारें के साथ नक़ल करें
diff-previous = पिछला
diff-previous-match-shift-enter = पिछला मिलान (Shift+Enter)
diff-next = अगला
diff-next-match-enter = अगला मैच (एंटर)
diff-match-case = केस मिलाएँ
diff-word = शब्द
diff-match-whole-word = पूरा शब्द मिलाएँ
diff-use-regular-expression = नियमित (रेगुलर) एक्सप्रेशन इस्तेमाल करें
diff-invalid-regular-expression = अवैध रेगुलर एक्सप्रेशन
diff-no-matches = कोई मिलान नहीं
diff-close-find = ढूंढें बन्द करें
diff-go-to-line-hint = पंक्ति (1-{ $lines }) या पंक्ति: स्तम्भ
diff-enter-a-line-from-1-to = 1 से { $lines } तक की पंक्ति भरें
diff-close-go-to-line = लाइन पर जाएँ
diff-open-a-text-file-to-go-to = एक पंक्ति पर जाने के लिए पाठ फ़ाइल खोलें
diff-replace = बदलें
diff-show-replacement-controls = प्रतिस्थापन नियंत्रण दिखाएँ
diff-replace-with = इसके साथ बदलें
diff-replace-match = मिलान बदलें
diff-replace-all = सभी बदलें
diff-the-result-would-be-larger-than =  परिणाम 8 MiB से बड़ा होगा, इसलिए कुछ भी प्रतिस्थापित नहीं किया गया था।
diff-copy = कॉपी करें
diff-select-all = सभी चुनें
diff-diff-overview = अंतर अवलोकन
diff-minimap = मिनिमैप
diff-minimap-status = बाईं ओर, हरे निशान जोड़ (additions), नीले निशान संपादन (edits) और लाल निशान हटाए गए (deletions) दर्शाते हैं। दाईं ओर की दो लेन पहले स्टेज किए गए परिवर्तनों और फिर स्टेज नहीं किए गए परिवर्तनों को दर्शाती हैं।
diff-gutter-staged = स्टेज किया गया परिवर्तन। इसे अनस्टेज करने के लिए राइट-क्लिक करें।
diff-gutter-unstaged = स्टेज नहीं किया गया परिवर्तन। हंक क्रियाओं के लिए राइट-क्लिक करें।
diff-gutter-hunk = खंड { $number }
diff-more-unicode-characters-in-this-file = इस फ़ाइल में अधिक यूनिक्स अक्षर. पहले 1, 000 जोड़े दिखा रहे हैं.
diff-invisible-unicode-character-u = अदृश्य यूनिकोड अक्षर U+{ $code }
diff-unicode-character-u-resembles = यूनिकोड अक्षर U+{ $code } { $other } जैसा दिखता है
diff-unicode-character-u-resembles-u = यूनिकोड वर्ण U+{ $code } U+{ $other } जैसा दिखता है।
diff-outline = आउटलाइन
diff-filter-symbols = फ़िल्टर डिक्लेरेशन तथा शीर्षक
diff-outline-empty = कोई मेल खाता डिक्लेरेशन या शीर्षक नहीं.
diff-outline-limit = पहले { $count } प्रविष्टियों से परिणाम दिखा रहा है।
diff-outline-entry = { $line }  { $label }
diff-search-every-line = सभी लाइनें
diff-search-deletions = हटाई गई लाइनें
diff-search-additions = जोड़ी गई लाइनें
diff-search-context = अपरिवर्तित लाइनें
diff-inline-blame = इनलाइन ब्लेम
diff-inline-blame-paused = इस फ़ाइल में अनसेव किए गए संपादन होने पर इनलाइन ब्लेम रोका गया है।
diff-inline-blame-stale = ब्लेम अब इस फ़ाइल से मेल नहीं खाता। पुनः प्रयास करने के लिए अंतर (diff) को रीफ़्रेश करें।
diff-json-compare = JSON मानों की तुलना करें
diff-json-invalid = दोनों संस्करणों में वैध JSON होना चाहिए. इन परिवर्तनों को देखने के लिए पाठ diff का उपयोग करें.
diff-json-same = पारसेड JSON मान मेल खाते हैं. दोहरे कुंजियों के लिए पाठ diff और संख्या सटीकता में अंतर के लिए जाँचें.
diff-json-shortened = ... शेष परिवर्तनों की समीक्षा के लिए टेक्स्ट डिफ़ (diff) खोलें।

diff-json-result =
    प्रत्येक पथ पिछले मूल्य (-) और नया मूल्य (+) दिखाता है. एरे स्थिति का उपयोग करते हैं. नक़ल कुंजियाँ अंतिम मूल्य का उपयोग करते है.

    { $changes }

diff-external-update = फ़ाइल GitCraft के बाहर बदल गया या सत्यापित नहीं किया जा सका. सहेजना से पहले डिस्क संस्करण जाँचें.
diff-copy-unsaved = असहेजे गए पाठ की नक़ल लें
diff-reload-working = डिस्क से फिर लोड करें
diff-format-buffer = बाहरी औज़ार के साथ फ़ॉर्मेट करें
diff-formatter-error = फॉर्मेटिंग विफल
diff-formatter-unchanged =  फ़ॉर्मेटर ने वही पाठ लौटाया.
diff-formatter-title = फ़ॉर्मेट किए गए पाठ का पूर्वावलोकन करें
diff-formatter-review = फ़ॉर्मेट किए गए पाठ की समीक्षा करें. इसे लागू करने से ड्राफ्ट बदल जाता है. फ़ाइल लिखने के लिए अलग से सहेजें.
diff-formatter-apply = ड्राफ्ट में लागू करें
diff-formatter-final-newline = अंतिम नई लाइन मौजूद
diff-formatter-no-final-newline = अंतिम नई लाइन नहीं
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = वर्तमान पंक्ति अंत: { $details }
diff-formatter-endings-after = फ़ॉर्मेटेड लाइन अंत: { $details }
diff-ignore-blank-lines = खाली लाइनों में परिवर्तनों को अनदेखा करें
diff-character-marks = शब्दों के भीतर बदले गए अक्षरों को उभारें
diff-recovery-found = GitCraft ने इस फ़ाइल के लिए एक असहेज ड्राफ्ट पाया. इसे बहाल करना डिस्क पर फ़ाइल को अपरिवर्तित छोड़ देता है.
diff-recovery-restore = ड्राफ्ट बहाल करें
diff-recovery-remove = सहेजा गया ड्राफ्ट मिटाएँ
diff-recovery-unavailable = ड्राफ्ट बैकअप उपलब्ध नहीं है। कोई और विंडो इस फ़ाइल को संपादित कर रही हो सकती है, या बैकअप नहीं लिखा जा सका।
diff-recovery-conflict = डिस्क पर फ़ाइल बदल गया है. इस ड्राफ्ट को बंद करने से पहले नीचे पाठ की नक़ल लें. GitCraft डिस्क संस्करण को बनाए रखेगा.
diff-recovery-loading = एक असहेजे ड्राफ्ट के लिए जाँच…
diff-recovery-cleanup = GitCraft बैकअप हटा नहीं सका। सहेजी गई ड्राफ्ट की समीक्षा करने के लिए फ़ाइल को फिर से खोलें या इसे फिर से हटाने का प्रयास करें।
diff-recovery-retry = ड्राफ्ट बैकअप फिर से कोशिश करें
diff-structure-title = { $file } में संरचना परिवर्तन
diff-structure-limit =  प्रत्येक संस्करण में 1 MiB तक फ़ाइलों की तुलना करें।
diff-compare-toml = टीओएमएल मानों की तुलना करें
diff-compare-json-lines = JSON लाइन्स की तुलना
diff-compare-blocks = डिक्लेरेशन तुलना करें
diff-json-lines-invalid =  दोनों फ़ाइलों में प्रत्येक पंक्ति में एक JSON मान होना चाहिए।

diff-json-lines-result =
    प्रथम पथ संख्या रिकॉर्ड निर्देशिका है, शून्य से प्रारंभ होता है. पिछला मान - का प्रयोग करें तथा नया मान + का उपयोग करें. नक़ल कुंजी अंतिम मूल्य का उपयोग करें

    { $changes }

diff-toml-limit = बहुत से टीओएमएल प्रविष्टि हैं या उनके पथ बहुत लंबे हैं. इसके बजाए पाठ डिफ का उपयोग करें.
diff-toml-invalid = दोनों संस्करणों में मान्य TOML होना चाहिए।
diff-toml-same = पार्सेड टीओएमएल मान मेल खाते हैं. टिप्पणियाँ तथा कुंजी क्रम को अनदेखा किया जाता है.

diff-toml-result =
    प्रत्येक पथ पिछले मूल्य (-) और नए मूल्य (+) को दिखाता है. एरे सूचकांक शून्य से शुरू होते हैं.

    { $changes }

diff-structure-source-limit = प्रति संस्करण 20000 लाइनों तक और प्रति लाइन अधिकतम 2000 बाइट्स तक की तुलना करें।
diff-structure-no-blocks = कोई नामित ब्लॉक पहचाना नहीं गया. पाठ डिफ़ जाँचें.
diff-structure-order =  इस प्रकार संकल्पों का क्रम बदल गया।
diff-structure-other = पहचाने गए ब्लॉक के बाहर पाठ या खाका बदला गया.
diff-structure-same-blocks = पहचाने गए डिक्लेरेशन मेल खाते हैं. विवरण के लिए पाठ डिफ़ देखें.

diff-structure-blocks =
    पिछला (-) तथा नया (+) पंक्ति परिवर्तित डिक्लेरेशन के लिए सीमाएँ. यह सारांश डिक्लेशन पंक्ति पर एक खोले कोष्ठक के साथ नामित ब्लॉक को पहचानता है. यह उनके पाठ की तुलना करता है, फ़ॉर्मेटिंग सहित.

    { $changes }

diff-hunk-only-line-endings =
    केवल पंक्तियों के अंत बदले हैं।
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] मिश्रित CRLF और LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] मिश्रित CRLF और LF
    }
