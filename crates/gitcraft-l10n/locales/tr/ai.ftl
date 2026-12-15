ai-your-draft-changed-while-this-was =
    { "" }

    Bu oluşturulurken taslağınız değişti.

ai-generated-commit-message = Oluşturulan commit mesajı
ai-use-generated-message = Yeniden oluşturulmuş mesajı kullan
ai-the-ai-size-limit-was-reached = AI büyüklük sınırına ulaşıldı. GitCraft değiştirilen dosyalardan bir özet hazırladı.

ai-your-stash-title-changed-while-this =
    { $text }

    Bu oluşturulurken stash başlığınız değişti.

ai-generated-stash-title = Oluşturulan stash başlığı
ai-use-generated-title = Üretilmiş başlığı kullan

ai-generated-using-your-selected-ai-connection =
    { $text }

    Seçtiğiniz AI bağlantısı ile üretildi. Kullanmadan önce sonucu gözden geçirin.

ai-create-commits-button =
    { $count ->
        [one] { $count } Commit Oluştur
       *[other] { $count } Commit Oluştur
    }

ai-create-commits-list =
    { $list }

    Bunu Geri Al ile geri alabilirsiniz.

ai-create-commits-title =
    { $count ->
        [one] { $count } commit oluşturmak istiyor musun?
       *[other] { $count } commit oluşturmak istiyor musun?
    }

ai-the-request-returned-no-error-details = İstek hata detayları döndürmedi. Tekrar deneyin veya { core-ai-settings } içinde bağlantıyı test edin.
ai-could-not-generate-a-commit-message = Bir commit mesajı oluşturulamadı. { $error }
ai-checking-which-files-to-share = Hangi dosyaların paylaşılacağı kontrol ediliyor…
ai-send-and-continue = Gönder ve devam et
ai-send-these-untracked-files-to-ai = Bu izlenmemiş dosyaları yapay zekaya gönderin mi?
ai-writing-a-commit-message = Commit mesajı yazılıyor…
ai-naming-the-stash = Stash'i adlandır…
ai-grouping-your-changes-into-commits = Değişikliklerinizi gönderimlere gruplamak…
ai-review-commit-ai-context = Commit yapay zekası bağlamını gözden geçir
ai-close = Kapat
ai-preset-name = Önden belirlenmiş isim
ai-instructions = Talimatlar
ai-ai-instruction-preset = AI talimat önayarlaması
ai-save-preset = Önayarları Kaydet
ai-an-instruction-preset-already-has-that = Bir öneriye bu özellik için zaten bu isim verilmiştir.
ai-delete-preset = Önayarları Sil
ai-explain-again = Tekrar açıkla.
ai-explain = Açıkla: { $summary }
ai-explaining-the-commit = Commit'i açıklama…
ai-what-changes = { $branch } değişiklikleri nelerdir
ai-explaining = { $branch }'i açıklama…
ai-no-branch-to-compare-with = Karşılaştıracak dal yok
ai-commit-or-stash-your-working-changes = Çalışma değişikliklerinizi önce commit edin veya saklayın, böylece yalnızca bu commit'ler yeniden oluşturulur.

ai-recompose-commits-text =
    { $count ->
        [one] Bu dalın en yeni gönderimi geri alınır (değişiklikleri çalışma dizininde kalır) ve AI ile yeni gönderimlere yeniden düzenlenir. Gönderilmeden önce sonucu gözden geçirebilirsiniz ve Geri Al orijinal gönderimi geri getirir.
       *[other] Bu dalın en yeni { $count } gönderimi geri alınır (onların değişiklikleri çalışma dizininde kalır) ve AI ile yeni gönderimlere yeniden düzenlenir. Gönderilmeden önce sonucu gözden geçirebilirsiniz ve Geri Al orijinal gönderimleri geri getirir.
    }

ai-recompose = Yeniden oluştur

ai-recompose-commits-title =
    { $count ->
        [one] { $count } commit'i AI ile yeniden düzenle?
       *[other] { $count } commit'i yapay zeka ile yeniden düzenle mi?
    }

ai-explain-working-changes = Çalışan değişiklikleri açıkla
ai-explaining-the-working-changes = Çalışan değişiklikleri açıklama…
ai-merging-both-sides = Her iki tarafı birleştirme…
ai-writing-the-pull-request = Çekme isteği yazılıyor…
