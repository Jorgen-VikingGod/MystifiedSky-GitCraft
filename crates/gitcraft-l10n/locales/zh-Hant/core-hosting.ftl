# Traditional Chinese, as written in Taiwan. A message missing here shows in English. See docs/TRANSLATING.md.

core-hosting-use-letters-numbers-hyphens-or-underscores = SSH 金鑰名稱只能使用字母、數字、連字元或底線。
core-hosting-an-ssh-passphrase-cannot-contain-line = SSH 密碼短語不能包含換行字元或 NUL 字元。
core-hosting-already-exists = { $file } 已存在
core-hosting-could-not-generate-the-ssh-key = 無法產生 SSH 金鑰。{ $message }
core-hosting-the-ssh-key-was-created-start = SSH 金鑰已建立。請啟動 SSH 代理以新增它。{ $error }
core-hosting-choose-an-ssh-public-key-file = 請選擇 SSH 公鑰檔案（.pub）。
core-hosting-avatar-response = 頭像服務傳回了 { $status }。
core-hosting-the-picture-is-too-large = 圖片太大。
# Where hosting accounts are connected. Use the translated Preferences window title and Integrations section name.
core-hosting-settings = 偏好設定 > 整合
core-hosting-unlock-your-login-keychain-and-allow = 請解鎖登入鑰匙串，並允許 GitCraft 存取它。
core-hosting-check-access-to-windows-credential-manager = 請檢查對 Windows 憑證管理器的存取權限，並登入你的 Windows 工作階段。
core-hosting-start-and-unlock-a-secret-service = 請在桌面工作階段中啟動並解鎖 Secret Service 金鑰環。
core-hosting-gitcraft-could-not-access-the-system = GitCraft 無法存取系統憑證儲存。{ $advice }（{ $error }）
core-hosting-unknown-integration = 未知的整合
core-hosting-this-service = 此服務
core-hosting-enter-the-public-https-url-of = 請輸入你的 Forgejo 執行個體的公共 HTTPS URL。
core-hosting-forgejo-did-not-accept-the-token = Forgejo 不接受該權杖。請在該執行個體的「設定 > 應用程式」中產生個人存取權杖。
core-hosting-the-address-did-not-return-a = 該位址沒有傳回 Forgejo 帳戶。請檢查執行個體 URL，包括其代理路徑。
core-hosting-connect-first-preferences-integrations = 請先連線 { $service }（{ core-hosting-settings }）。
core-hosting-the-integration-sign-in-was-refreshed = 整合登入已重新整理。請重試該操作。
core-hosting-invalid-service-url = 服務 URL 無效
core-hosting-invalid-http-method = HTTP 方法無效
core-hosting-http-scheduler-closed = HTTP 排程器已關閉
core-hosting-the-hosting-service-redirected-this-authenticate = 託管服務重新導向了此已認證的請求。請更新其設定的位址；憑證沒有被轉發。
core-hosting-the-service-did-not-accept-the = 服務不接受這些憑證。請在「{ core-hosting-settings }」中重新連線。
core-hosting-could-not-read-the-hosting-response = 無法讀取託管服務的響應。
core-hosting-the-hosting-response-exceeded-its-10 = 託管服務的響應超出了 10 MB 的上限，請縮小查詢範圍。
# Added after an HTTP 403 error from a hosting service: "403: Forbidden - the token may be missing a permission".
core-hosting-the-token-may-be-missing-a = 權杖可能缺少某項權限
core-hosting-the-request-timed-out = 請求超時。
core-hosting-the-request-contains-an-invalid-address = 請求包含無效的位址或標頭。
core-hosting-tls-verification-failed-check-the-server = TLS 驗證失敗。請檢查伺服器證書和系統信任儲存。
core-hosting-dns-lookup-failed-check-the-server = DNS 查詢失敗。請檢查伺服器主機名。
core-hosting-the-proxy-connection-failed-check-the = 代理連線失敗。請檢查系統代理設定。
core-hosting-the-server-connection-failed-check-the = 伺服器連線失敗。請檢查位址和網路連線。
core-hosting-the-server-response-could-not-be = 無法讀取伺服器響應。
core-hosting-the-service-is-rate-limited-until = 服務受到速率限制，直到 { $time }。請到時再試。
core-hosting-token-accepted = 權杖已接受
core-hosting-git-credential-manager-timed-out = Git Credential Manager 超時。
core-hosting-does-not-support-browser-sign-in = { $service } 不支援瀏覽器登入。請使用個人存取權杖。
core-hosting-git-credential-manager-is-unavailable-install = Git Credential Manager 不可用。請為你的平臺安裝它，或貼上存取權杖。
core-hosting-the-sign-in-was-cancelled = 登入已取消。
core-hosting-the-github-cli-gh-isnt-installed = 沒有安裝 GitHub CLI（gh）。
core-hosting-the-github-cli-isnt-signed-in = GitHub CLI 沒有登入（請執行 `gh auth login`）。
core-hosting-specify-a-connected-gitea-forgejo-or = 請指定一個已連線的 Gitea、Forgejo 或 Codeberg 服務。
core-hosting-choose-a-server-remote-for-this = 發起拉取請求前，請為此分支選擇一個伺服器上的遠端。
core-hosting-the-upstream-must-point-to-a = 上游必須指向一個分支。
core-hosting-the-push-remote-is-not-a = 推送遠端不是受支援的託管服務。
core-hosting-the-repository-service-returned-a-url = 儲存庫服務傳回的 URL 不在設定的 Forgejo API 路徑中。
core-hosting-enter-a-github-repository-as-owner = 請以「所有者/儲存庫」的形式輸入 GitHub 儲存庫。
core-hosting-enter-the-name-of-an-existing = 請輸入一個現有目標分支的名稱。
core-hosting-enter-a-patch-filename-ending-in = 請輸入以 .patch 結尾的補丁檔名，只能使用字母、數字、點、連字元或底線。
core-hosting-choose-an-active-github-repository-with = 請選擇一個可見性為私有的活躍 GitHub 儲存庫。
core-hosting-github-did-not-confirm-the-signed = GitHub 沒有確認已登入的帳戶。
core-hosting-github-did-not-confirm-the-signed-2 = GitHub 沒有確認已登入的帳戶名稱。
core-hosting-github-did-not-confirm-the-repository = GitHub 沒有確認儲存庫身份。
core-hosting-choose-a-private-repository-that-you = 請選擇一個你擁有或管理、並且可以寫入的私有儲存庫。
core-hosting-github-did-not-confirm-the-destination = GitHub 沒有確認目標分支。
core-hosting-a-file-with-that-name-already = 目標分支上已存在同名檔案。
core-hosting-the-signed-in-account-repository-or = 已登入的帳戶、儲存庫或分支頂端發生了變化。上傳前請重新審閱補丁。
core-hosting-github-accepted-the-request-but-did = GitHub 接受了請求，但沒有傳回提交連結。重試前請檢查目標分支。
core-hosting-connect-a-named-account-to-filter = 連線一個具名帳戶，才能按作者或審閱者篩選。
core-hosting-choose-a-commit-with-a-full = 請選擇一個具有完整 Git 雜湊的提交。
core-hosting-pipeline = 流水線 #{ $id }
core-hosting-this-hosting-service-does-not-publish = 此託管服務不透過 GitCraft 發布提交檢查。
core-hosting-this-hosting-service-does-not-support = 此託管服務不支援簽出拉取請求。
core-hosting-resolve-merge-conflicts-on-the-hosting = 請在託管服務上解決合併衝突。
core-hosting-the-hosting-service-is-checking-mergeability = 託管服務正在檢查能否合併。請重新整理以再次檢查。
core-hosting-the-hosting-service-is-waiting-for = 託管服務正在等待必需的審閱或檢查。
core-hosting-the-hosting-service-reports-that-this = 託管服務報告此拉取請求暫時無法合併。
core-hosting-the-merge-request-needs-approval = 此合併請求需要批准。
core-hosting-rebase-the-source-branch-before-merging = 合併前請先重定基底來源分支。
core-hosting-the-hosting-service-reports-an-unmet = 託管服務報告有未滿足的合併要求。請在瀏覽器中檢視。
core-hosting-the-hosting-service-reports-a-blocking = 託管服務報告有阻止合併的檢查。請在瀏覽器中檢視。
core-hosting-this-hosting-service-does-not-support-2 = 此託管服務不支援拉取請求。
core-hosting-draft-pull-requests-cannot-be-merged = 草稿拉取請求無法合併。
core-hosting-this-pull-request-is-closed = 此拉取請求已關閉。
core-hosting-the-pull-request-has-no-available = 此拉取請求沒有可用的來源儲存庫或提交。請重新整理它，或在瀏覽器中開啟。
core-hosting-the-azure-repository-has-no-project = 此 Azure 儲存庫沒有專案。
core-hosting-invalid-work-item-continuation = 工作項續傳標記無效
core-hosting-the-service-returned-a-repeated-work = 服務傳回了重複的工作項頁面。
core-hosting-set-your-azure-devops-organization-or = 請在「{ core-hosting-settings }」中設定你的 Azure DevOps 組織或集合。
core-hosting-choose-an-issue-tracker = 選擇議題追蹤器
core-hosting-this-repositorys-remote-isnt-on-a = 此儲存庫的遠端不在已連線的服務上。
core-hosting-creating-issues-isnt-available-for-this = 此服務不支援建立議題。
core-hosting-not-supported-for-this-service = 此服務不支援
core-hosting-this-pull-request-already-has-a = 此拉取請求已有一個正在執行的合併請求。
core-hosting-stopped-waiting-for-the-rebase-the = 已停止等待重定基底。伺服器可能仍會完成排隊的重定基底；此操作沒有傳送合併。
core-hosting-the-server-rebase-is-still-running = 伺服器上的重定基底仍在執行。合併前請重新整理拉取請求。
core-hosting-the-merge-request-source-or-target = 重定基底期間合併請求的來源或目標發生了變化。合併前請重新整理。
core-hosting-the-server-could-not-rebase-this = 伺服器無法重定基底此合併請求：{ $error }
core-hosting-the-server-did-not-report-a = 伺服器沒有報告重定基底完成和來源提交。合併前請重新整理。
core-hosting-a-custom-squash-message-requires-the = 自訂壓縮說明需要使用「壓縮」策略，且不能超過 64 KiB。
core-hosting-the-pull-request-source-is-invalid = 拉取請求的來源無效。合併前請重新整理。
core-hosting-this-service-uses-its-configured-server = 此服務使用伺服器上設定的預設合併策略。請重新整理拉取請求並選擇「伺服器預設」。
core-hosting-the-server-did-not-confirm-the = 伺服器沒有確認合併。
core-hosting-choose-a-supported-merge-method = 請選擇受支援的合併方式。
core-hosting-merge-cancelled-before-it-was-sent = 合併在傳送前已取消。
core-hosting-the-server-has-not-confirmed-the = 伺服器尚未確認合併。請重新整理拉取請求檢視其狀態。
core-hosting-this-hosting-service-does-not-support-3 = 此託管服務不支援透過 GitCraft 審閱拉取請求。
# A team asked to review a pull request.
core-hosting-team-reviewer = 團隊 { $team }
core-hosting-the-pull-request-must-be-open = 拉取請求必須處於開啟狀態才能提交審閱。
core-hosting-review-the-selected-line-message-or = 請檢查所選的行、說明或審閱者名稱，然後重試。
core-hosting-invalid-gitlab-endpoint = GitLab 端點無效。
core-hosting-gitlab-did-not-confirm-the-review = GitLab 沒有確認審閱更新。
core-hosting-the-merge-request-must-be-open = 合併請求必須處於開啟狀態才能提交審閱。
core-hosting-the-review-decision-was-saved-the = 審閱結論已儲存，但無法發布摘要評論：{ $error }
core-hosting-gitlab-did-not-return-an-available = GitLab 沒有傳回可用的差異版本。
core-hosting-the-file-is-no-longer-in = 該檔案已不在差異中。
core-hosting-review-comparison-changed = 儲存庫或拉取請求的比較內容已變更。請在送出審查前先重新整理審查內容。
core-hosting-the-pull-request-source-changed-after = 審閱後拉取請求的來源發生了變化。合併前請重新整理。
core-hosting-the-hosting-service-has-not-confirmed = 託管服務尚未確認此拉取請求已合併。
core-hosting-the-merged-source-is-different-from = 合併的來源與審閱過的提交不同。刪除前請檢查該分支。
core-hosting-the-source-branch-cannot-be-safely = 無法安全地識別來源分支。
core-hosting-the-pull-request-is-no-longer = 此拉取請求在審閱過的儲存庫中已不再處於開啟狀態。
core-hosting-choose-a-different-existing-target-branch = 請在此儲存庫中選擇另一個現有的目標分支。
core-hosting-the-source-commit-is-unavailable = 來源提交不可用。
core-hosting-the-current-base-commit-is-unavailable = 目前的基礎提交不可用。
core-hosting-the-requested-base-commit-is-unavailable = 請求的基礎提交不可用。
core-hosting-this-pull-request-cannot-be-retargeted = 無法在這裡更改此拉取請求的目標。
core-hosting-the-source-or-a-base-branch = 審閱後來源分支或基礎分支發生了變化。請重新審閱拉取請求。
core-hosting-a-connected-service-stopped-unexpectedly-other = 一個已連線的服務意外停止；其他結果仍可使用。
core-hosting-could-not-load-pipeline-details-for = { $service } 無法載入部分合併請求的流水線詳情。
core-hosting-doesnt-host-repositories = { $service } 不託管儲存庫。
core-hosting-doesnt-accept-ssh-keys-from-other = { $service } 不接受來自其他應用程式的 SSH 金鑰；請複製金鑰並貼上到它的頁面上。
core-hosting-this-result-cursor-expired-refresh-the = 此結果遊標已過期，請重新整理集合。
core-hosting-the-collection-exceeded-its-two-minute = 集合超出了兩分鐘的時限，請重新整理集合。
core-hosting-too-many-active-result-cursors-refresh = 活動的結果遊標太多，請重新整理或縮小集合範圍。
core-hosting-this-provider-needs-a-composite-result = 此提供商需要複合結果遊標。
core-hosting-the-collection-exceeded-its-two-minute-2 = 集合超出了兩分鐘的時限，請縮小查詢範圍。
core-hosting-the-service-exceeded-1000-result-pages = 服務的結果超過 1000 頁，請縮小查詢範圍。
core-hosting-the-service-repeated-a-pagination-url = 服務重複傳回了分頁 URL，結果可能不完整。
core-hosting-the-collection-exceeded-its-64-mb = 集合超出了 64 MB 的上限，請縮小查詢範圍。
core-hosting-the-service-changed-its-pagination-format = 服務更改了分頁格式。
core-hosting-the-service-returned-a-pagination-url = 服務傳回的分頁 URL 位於其他主機上；憑證沒有被轉發。
core-hosting-the-service-repeated-or-exceeded-its = 服務重複傳回或超出了結果頁數。
core-hosting-the-collection-exceeded-its-two-minute-3 = 集合超出了兩分鐘的時限，請重新整理或縮小查詢範圍。
core-hosting-the-service-repeated-a-pagination-url-2 = 服務重複傳回了分頁 URL。
core-hosting-result-cursors-exceeded-their-memory-budget = 結果遊標超出了記憶體上限，請重新整理或縮小查詢範圍。
core-hosting-too-many-active-result-cursors-refresh-2 = 活動的結果遊標太多，請在較早的遊標過期後重新整理集合。
core-hosting-configure-the-server-or-organization-in = 請在「{ core-hosting-settings }」中設定伺服器或組織。
core-hosting-missing-hosting-account = 缺少託管帳戶
# Where to publish a repository: the personal account, listed with organizations.
core-hosting-personal-account = { $name }（個人）
core-hosting-missing-github-account = 缺少 GitHub 帳戶
core-hosting-missing-gitlab-account = 缺少 GitLab 帳戶
core-hosting-choose-a-supported-hosting-service = 請選擇受支援的託管服務。
# A repository visibility choice.
core-hosting-inherited-from-the-project = 繼承自專案
# A repository visibility choice.
core-hosting-private = 私有
# A repository visibility choice.
core-hosting-internal = 內部
# A repository visibility choice.
core-hosting-public = 公開
core-hosting-repository-names-may-contain-letters-numbers = 儲存庫名稱可以包含字母、數字、連字元、底線和點。
core-hosting-this-destination-does-not-support-the = 此目標不支援所選的儲存庫可見性。
core-hosting-this-destination-does-not-support-repository = 此目標不支援儲存庫描述。
core-hosting-choose-a-valid-organization = 請選擇有效的組織。
core-hosting-choose-a-valid-gitlab-group = 請選擇有效的 GitLab 群組。
core-hosting-the-service-created-the-repository-but = 服務已建立儲存庫，但沒有傳回複製 URL。重試前請檢查你的帳戶。
core-hosting-the-created-repository-returned-an-invalid = 建立的儲存庫傳回了無效的 URL。重試前請檢查你的帳戶。
core-hosting-the-created-repository-returned-an-unexpected = 建立的儲存庫傳回了意外的 URL。重試前請檢查你的帳戶。
core-hosting-the-created-repository-belongs-to-a = 建立的儲存庫屬於另一個 Azure 集合。
core-hosting-the-created-repository-url-is-outside = 建立的儲存庫 URL 不在設定的 Forgejo 執行個體中。請檢查 Forgejo 的公共 URL 設定。
core-hosting-enter-a-valid-remote-name = 請輸入有效的遠端名稱。
core-hosting-the-checked-out-branch-or-commit = 目前簽出的分支或提交發生了變化。發布前請關閉此面板並檢查分支。
core-hosting-the-selected-account-workspace-or-project = 所選的帳戶、工作區或專案已不可用。
core-hosting-check-your-account-for-the-repository =
    { $error }
    重試前請在你的帳戶中檢查該儲存庫；建立後可能會丟失響應。
# $visibility is public, internal or private.
core-hosting-the-service-created-but-did-not =
    { $visibility ->
        [public] 服務已建立 { $url }，但沒有確認所請求的公開可見性。連線或推送前請檢查該儲存庫的存取權限。
        [internal] 服務已建立 { $url }，但沒有確認所請求的內部可見性。連線或推送前請檢查該儲存庫的存取權限。
       *[private] 服務已建立 { $url }，但沒有確認所請求的私有可見性。連線或推送前請檢查該儲存庫的存取權限。
    }
core-hosting-that-remote-already-exists-choose-another = 該遠端已存在。請換一個名稱，或使用 URL 選項卡。
core-hosting-the-remote-url-changed-review-it = 遠端 URL 已更改。推送前請檢查。
core-hosting-the-branch-was-pushed-but-its = 分支已推送，但無法儲存其上游：{ $message }
core-hosting-the-hosted-repository-was-created-at = 託管儲存庫已在 { $url } 建立，但設定沒有完成。{ $error }
core-hosting-the-local-repository-was-created-publishing = 本地儲存庫已建立，但發布沒有完成。{ $error }
