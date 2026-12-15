ai-your-draft-changed-while-this-was =
    { "" }

    जब यह बनाया जा रहा था तब आपका ड्राफ्ट बदल गया.

ai-generated-commit-message = जनरेट किया गया कमिट संदेश
ai-use-generated-message = जनरेट किया गया संदेश उपयोग करें
ai-the-ai-size-limit-was-reached = AI आकार सीमा पहुँची. GitCraft ने परिवर्तित फ़ाइलों से सारांश तैयार किया.

ai-your-stash-title-changed-while-this =
    { $text }

    यह उत्पन्न होने के दौरान आपके स्टैश शीर्षक में बदलाव हुआ है।

ai-generated-stash-title = जनरेट किया गया स्टैश शीर्षक
ai-use-generated-title = जनरेट किया गया शीर्षक उपयोग करें

ai-generated-using-your-selected-ai-connection =
    { $text }

    आपके चुने गए एआई कनेक्शन का उपयोग कर बनाया गया. इसका उपयोग करने से पहले परिणाम की समीक्षा करें.

ai-create-commits-button =
    { $count ->
        [one] { $count } कमिट बनाएँ
       *[other] { $count } कमिट बनाएँ
    }

ai-create-commits-list =
    { $list }

    आप इसे { app-undo } से अनडू कर सकते हैं।

ai-create-commits-title =
    { $count ->
        [one] { $count } कमिट बनाएँ?
       *[other] { $count } कमिट बनाएँ?
    }

ai-the-request-returned-no-error-details = निवेदन ने कोई त्रुटि विवरण लौटाया नहीं. फिर से कोशिश करें या कनेक्शन को { core-ai-settings } में जाँचें.
ai-could-not-generate-a-commit-message = कमिट संदेश उत्पन्न नहीं कर सका. { $error }
ai-checking-which-files-to-share = साझा करने के लिए फ़ाइलें जाँच रहे हैं…
ai-send-and-continue = भेजें तथा जारी रखें
ai-send-these-untracked-files-to-ai = इन अनट्रैक्ड फ़ाइलों को एआई को भेजें?
ai-writing-a-commit-message = एक कमिट संदेश लिख रहा है…
ai-naming-the-stash = स्टैश का नामकरण करें…
ai-grouping-your-changes-into-commits = अपने परिवर्तनों को कमिट में समूहीकृत करें…
ai-review-commit-ai-context = समीक्षा कमिट AI संदर्भ
ai-close = बंद करें
ai-preset-name = प्रीसेट नाम
ai-instructions = निर्देश
ai-ai-instruction-preset = एआई निर्देश प्रीसेट
ai-save-preset = प्रीसेट सहेजें
ai-an-instruction-preset-already-has-that = इस विशेषता के लिए एक निर्देश प्रीसेट पहले से ही उस नाम का है.
ai-delete-preset = प्रीसेट मिटाएँ
ai-explain-again = फिर से समझाएँ
ai-explain = समझाएँ: { $summary }
ai-explaining-the-commit = कमिट को समझा रहा है…
ai-what-changes = क्या { $branch } बदलता है
ai-explaining = { $branch } की व्याख्या करें…
ai-no-branch-to-compare-with = इससे तुलना करने के लिए कोई शाखा नहीं
ai-commit-or-stash-your-working-changes = पहले अपने वर्किंग परिवर्तनों को कमिट या स्टैश करें, ताकि केवल ये कमिट ही पुनर्गठित हों।

ai-recompose-commits-text =
    { $count ->
        [one] इस शाखा का सबसे नया कमिट पूर्ववत किया जाएगा। उसके बदलाव कार्य फ़ोल्डर में रहेंगे और AI की मदद से नए कमिट में बाँटे जाएँगे। कमिट करने से पहले आप नतीजे की समीक्षा कर सकते हैं। «{ app-undo }» से मूल कमिट वापस आ जाएगा।
       *[other] इस शाखा के सबसे नए { $count } कमिट पूर्ववत किए जाएँगे। उनके बदलाव कार्य फ़ोल्डर में रहेंगे और AI की मदद से नए कमिट में बाँटे जाएँगे। कमिट करने से पहले आप नतीजे की समीक्षा कर सकते हैं। «{ app-undo }» से मूल कमिट वापस आ जाएँगे।
    }

ai-recompose = पुनर्गठित करें

ai-recompose-commits-title =
    { $count ->
        [one] AI के साथ कमिट { $count } को फिर से बनाएँ?
       *[other] एआई के साथ { $count } कमिट को फिर से बनाएँ?
    }

ai-explain-working-changes = कार्यशील परिवर्तनों को समझाएं
ai-explaining-the-working-changes = वर्किंग बदलावों की व्याख्या करें…
ai-merging-both-sides = दोनों तरफ से मिला रहा है…
ai-writing-the-pull-request =  pull निवेदन लिख रहा है…
