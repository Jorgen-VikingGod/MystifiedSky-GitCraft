# Traditional Chinese, as written in Taiwan. A message missing here shows in English. See docs/TRANSLATING.md.

hosting-check-permissions-or-reconnect = 請檢查權限或重新連線
hosting-connection-check-failed = 連線檢查失敗
hosting-some-results-are-unavailable = 部分結果不可用
hosting-results-unavailable = 結果不可用
hosting-changes-requested = 已請求更改
hosting-review-needed = 需要審查
hosting-checks-blocked = 檢查受阻
hosting-merge-blocked = 合併受阻
hosting-ready = 就緒
hosting-drafts = 草稿
hosting-status-unavailable = 狀態不可用
hosting-unknown-repository = 未知儲存庫
hosting-reviewer-unavailable = 審查者不可用
hosting-no-reviewers-requested = 未請求審查者
hosting-pull-request-stack = 拉取請求堆疊 · #{ $number }
hosting-dependents = 依賴項
hosting-parent = 父級
hosting-review-base-change = 審閱基礎分支更改…
hosting-close = 關閉
hosting-the-pull-request-changed-refresh-launchpad = 拉取請求已更改。請重新整理 Launchpad 並重新檢視其堆疊。
hosting-change-the-base-of-pull-request = 更改拉取請求 #{ $number } 的基礎分支？
hosting-source-current-base-new-base =
    { $title }

    來源 · { $source }
    { $source_sha }

    目前基礎分支 · { $current_base }
    { $current_base_sha }

    新基礎分支 · { $requested_base }
    { $requested_base_sha }
hosting-change-base = 更改基礎分支
hosting-pull-request-base-updated = 拉取請求的基礎分支已更新。
hosting-github-accepted-the-base-update-launchpad = GitHub 已接受基礎分支更新。Launchpad 正在重新整理目前分支的末端。
hosting-saved-views = 已儲存的檢視
hosting-save-current-view = 儲存目前檢視…
hosting-rename = 重新命名 { $name }
hosting-delete = 刪除 { $name }
hosting-delete-the-saved-launchpad-view = 刪除已儲存的 Launchpad 檢視「{ $name }」？
hosting-delete-saved-view = 刪除已儲存的檢視
hosting-delete-view = 刪除檢視
hosting-rename-view = 重新命名檢視
hosting-save-view = 儲存檢視
hosting-view-name = 檢視名稱
hosting-a-saved-view-already-uses-this = 已有儲存的檢視使用此名稱。
hosting-this-saved-view-is-no-longer = 此儲存的檢視已不可用。
hosting-use-up-to-48-characters-on = 請使用不超過 48 個字元的單行文字。
hosting-merged = 已合併 #{ $number }
hosting-its-pull-request-was-merged-click = 其拉取請求已合併。點選開啟。
hosting-this-repositorys-remote-is-outside-the = 此儲存庫的遠端不屬於已設定的託管服務。
hosting-loading = 正在載入…
# A section heading in the left panel for GitLab, in capitals where the language has them.
hosting-merge-requests-heading = 合併請求
# A section heading in the left panel.
hosting-pull-requests-heading = 拉取請求
hosting-start-a-pull-request = 發起拉取請求
hosting-closed = 已關閉
hosting-created-by-me = 我建立的
hosting-merged-2 = 已合併
hosting-open = 開啟
hosting-review-requested = 已請求審查
# Tooltip on a pull request in the left panel: its source and target branches, then who opened it.
hosting-pull-request-tip =
    { $source } → { $target }
    建立者：{ $author }
hosting-view-on = 在 { $service } 上檢視
hosting-view-pull-request = 檢視拉取請求
hosting-load-more-pull-requests = 載入更多拉取請求
hosting-loading-more = 正在載入更多…
# A section heading in the left panel.
hosting-issues-heading = 議題
hosting-no-matching-pull-requests = 沒有符合的拉取請求。
hosting-no-matching-pull-requests-on-the = 已載入的頁面中沒有符合的拉取請求。
hosting-view-issue = 檢視議題
hosting-start-an-agent-session = 啟動代理工作階段
hosting-create-branch-for-this-issue = 為此議題建立分支
hosting-view-issue-in = 在 { $service } 中檢視議題
hosting-load-more-issues = 載入更多議題
hosting-no-open-issues = 沒有未關閉的議題。
hosting-branch-name = 分支名稱
hosting-create-a-branch-for = 為 { $issue } 建立分支
hosting-create-and-checkout = 建立並簽出
# A section heading; the number of checks may follow in brackets.
hosting-checks = 檢查
hosting-loading-checks = 正在載入檢查…
hosting-no-checks-were-reported = 沒有報告任何檢查。
hosting-refresh-checks = 重新整理檢查
hosting-this-branchs-remote-is-outside-the = 此分支的遠端不屬於已設定的託管服務。
hosting-close-esc = 關閉（Esc）
hosting-open-in-browser = 在瀏覽器中開啟
hosting-server-default = 伺服器預設
hosting-merge-without-squashing = 合併但不壓縮
hosting-merge-commit = 合併提交
hosting-squash-and-merge = 壓縮併合併
hosting-rebase-and-merge = 重定基底併合併
hosting-fast-forward = 快轉
hosting-rebase-with-merge-commit = 重定基底並建立合併提交
hosting-merge = 合併
hosting-draft-pull-requests-cannot-be-merged = 草稿拉取請求無法合併。
# Followed by the source branch, the word "into" and the target branch.
hosting-wants-to-merge = 請求合併
# Between two branch names drawn as pills: <source branch> into <target branch>.
hosting-into-target-branch = 到
# Before how long ago the pull request was updated, which is drawn after it in another color.
hosting-updated = · 更新於
hosting-draft = 草稿
hosting-check-out-this-pull-request-s = 以分離頭指標模式簽出此拉取請求的來源提交
hosting-checkout = 簽出 { $source }
hosting-merge-pull-request = 合併拉取請求
hosting-server-default-strategy = 伺服器預設策略
hosting-merge-2 = 合併 #{ $number }？
hosting-this-merges-into-on-the-server = 這會在伺服器上將 { $source } 合併到 { $target }（{ $method }）。
hosting-refresh-merge-status = 重新整理合併狀態
hosting-delete-remote-source-branch = 刪除遠端來源分支
hosting-delete-local-source-branch = 刪除本地來源分支
hosting-squash-commit-message = 壓縮提交說明
hosting-leave-blank-to-use-the-server = 留空則使用伺服器預設值
hosting-the-hosting-service-did-not-provide = 託管服務沒有提供可用的合併方式。請在瀏覽器中檢視。
hosting-no-description = 無描述。
# The heading above the comments of a pull request or issue.
hosting-comments-heading = 評論
hosting-leave-a-comment = 發表評論
hosting-comment = 評論
hosting-loading-comments = 正在載入評論…
hosting-no-comments-yet = 還沒有評論。
hosting-load-more-comments = 載入更多評論
hosting-retry = 重試
hosting-review = 審查
hosting-loading-review = 正在載入審查…
hosting-no-reviewers-requested-2 = 未請求審查者。
hosting-requested-reviewers = 已請求的審查者 · { $reviewers }
hosting-comma-separated-usernames = 用逗號分隔的使用者名稱
hosting-request-review = 請求審查
hosting-review-message = 審查意見
hosting-approve = 批准
hosting-request-changes = 請求更改
hosting-choose-a-file = 選擇檔案
hosting-changed-file = 已更改的檔案
hosting-select-this-line-for-an-inline = 選擇此行新增行內評論
hosting-showing-the-first-1-500-diff = 僅顯示前 1,500 行差異。請在瀏覽器中開啟拉取請求以審查後面的行。
# $side is RIGHT for the new version of the file, LEFT for the old one.
hosting-comment-on-line =
    { $side ->
        [RIGHT] 評論第 { $number } 行（新）
       *[other] 評論第 { $number } 行（舊）
    }
hosting-inline-comment = 行內評論
hosting-post-inline-comment = 發布行內評論
# After the author of a review comment on a line of code.
hosting-comment-line-number = · 第 { $line } 行
hosting-review-updated = 審查已更新。
hosting-the-repository-s-destination-remote-changed = 儲存庫的目標遠端已更改。請重新開啟拉取請求。
hosting-delete-merged-source-local = 如果 { $branch } 仍與已合併的提交一致，要從此複製中刪除它嗎？
hosting-delete-merged-source-remote = 如果 { $branch } 仍與已合併的提交一致，要從來源儲存庫中刪除它嗎？
hosting-delete-branch = 刪除分支
hosting-delete-merged-branch = 刪除已合併的分支？
hosting-the-hosting-service-did-not-return = 託管服務沒有傳回經過驗證的 HTTPS 來源儲存庫。
hosting-the-source-branch-name-is-invalid = 來源分支名稱無效。
hosting-could-not-confirm-that-is-safe = 無法確認可以安全地從 { $repository } 刪除 { $source }。
hosting-deleted-from-the-source-repository = 已從來源儲存庫刪除 { $name }
hosting-issue = 議題
hosting-this-issue-is-no-longer-open = 此議題已不再開啟。
# Followed by the author's name.
hosting-opened-by = 建立者
hosting-this-pull-request-stacks-on-so = 此拉取請求堆疊在 #{ $number }（{ $title }）之上，因此其目標是 { $source }。
hosting-no-template = 無範本
hosting-choose-a-pull-request-template = 選擇拉取請求範本
hosting-continue = 繼續
hosting-template = 範本
hosting-into-branch = 目標分支
hosting-title = 標題
hosting-description = 描述
hosting-create-as-a-draft = 建立為草稿
hosting-the-branch-is-pushed-first-if = 如果遠端還沒有此分支，會先推送它。
hosting-start-a-pull-request-from = 從 { $branch } 發起拉取請求
hosting-write-with-ai = 用 AI 撰寫
hosting-create-pull-request = 建立拉取請求
hosting-creating-pull-request = 正在建立拉取請求…
hosting-created = 已建立 #{ $number }：{ $title }
hosting-check-out-pull-request = 簽出拉取請求 #{ $number }？
hosting-gitcraft-will-check-out-the-pull =
    GitCraft 將以分離頭指標模式在以下位置簽出此拉取請求的來源提交：
    { $path }
hosting-check-out = 簽出
hosting-the-selected-repository-is-no-longer = 所選儲存庫已不再開啟。
hosting-open-the-pull-request-s-destination = 簽出前，請先在 GitCraft 中開啟此拉取請求的目標儲存庫。
hosting-launchpad = Launchpad
hosting-refresh = 重新整理
hosting-refreshing = 正在重新整理…
hosting-local-work = 本地工作
hosting-all = 全部
hosting-issues = 議題
hosting-pull-requests = 拉取請求
hosting-search-title-repository-person-label-or = 搜尋標題、儲存庫、人員、標籤或編號
hosting-clear = 清除
hosting-all-providers = 所有提供商
hosting-authored-by-me = 我建立的
hosting-review-requested-from-me = 請求我審查的
hosting-assigned-to-me = 分配給我的
hosting-any-role = 任意角色
hosting-all-workspaces = 所有工作區
hosting-by-attention = 按關注程度
hosting-by-repository = 按儲存庫
hosting-by-reviewer = 按審查者
hosting-flat-list = 平面清單
hosting-comfortable = 寬鬆
hosting-compact = 精簡
hosting-back-to-active = 返回活躍項
hosting-snoozed = 已暫緩（{ $count }）
hosting-some-workspace-repositories-could-not-be = 無法讀取工作區中的部分儲存庫。請重新整理重試。
hosting-could-not-read-this-workspace-refresh = 無法讀取此工作區。請重新整理重試。
hosting-matching-workspace-repositories = 正在符合工作區儲存庫...
hosting-loaded-results-shown = 已載入 { $total } 個結果，顯示 { $shown } 個
hosting-connect-a-hosting-or-issue-tracking = 連線託管或議題追蹤帳戶，即可在此檢視你的拉取請求和議題。
hosting-open-accounts = 開啟帳戶
hosting-retrying = 正在重試…
hosting-retry-2 = 重試 { $service }
hosting-account-settings = 帳戶設定
hosting-no-snoozed-items-match-this-view = 沒有與此檢視符合的暫緩項。
hosting-loading-results = 正在載入結果…
hosting-no-loaded-results-match-these-filters = 沒有已載入的結果與這些篩選條件符合。
hosting-some-connected-services-could-not-return = 部分已連線的服務無法傳回結果。
hosting-no-open-issues-assigned-to-you = 沒有分配給你的未關閉議題。
hosting-nothing-needs-you-right-now = 目前沒有需要你處理的事項。
hosting-view-pull-request-stack = 檢視拉取請求堆疊
hosting-checks-passed = 檢查已透過
hosting-checks-pending = 檢查等待中
hosting-checks-failed = 檢查失敗
hosting-checks-unavailable = 檢查不可用
hosting-open-check-details = { $checks } · 開啟檢查詳情
hosting-issue-actions = 議題操作
hosting-pull-request-actions = 拉取請求操作
hosting-copy-link = 複製連結
hosting-open-in-browser-2 = 在瀏覽器中開啟
hosting-open-pull-request = 開啟拉取請求
hosting-check-out-2 = 簽出…
hosting-view-stack = 檢視堆疊
hosting-move-to-active = 移到活躍項
hosting-unpin = 取消固定
hosting-pin = 固定
hosting-snooze-for-24-hours = 暫緩 24 小時
hosting-snooze-for-7-days = 暫緩 7 天
hosting-snooze-until-updated = 暫緩到有更新為止
hosting-pinned-pull-requests = 已固定的拉取請求
hosting-pinned-issues = 已固定的議題
hosting-pull-requests-2 = 拉取請求
hosting-pull-requests-3 = { $repository } 的拉取請求
# A heading in the Launchpad above the issues of one repository.
hosting-repository-issues = { $repository } 的議題
hosting-issues-assigned-to-you = 分配給你的議題
hosting-checking-account-connections = 正在檢查帳戶連線…
hosting-loading-results-from-connected-services = 正在從已連線的服務載入結果…
hosting-looking-for-a-matching-repository = 正在查詢符合的儲存庫…
hosting-load-more-results = 載入更多結果
hosting-could-not-load-all-launchpad-results = { $service } 無法載入全部 Launchpad 結果。
hosting-connect-an-integration = 連線整合
hosting-select-an-integration = 選擇整合
hosting-is-in-draft = { $repository }#{ $number } 是草稿
hosting-no-pull-requests = 沒有拉取請求
hosting-reviewed-file = 標記為已審查
hosting-saved-review-count = 此個人資料中已審查 { $reviewed } 個檔案，共載入 { $total } 個檔案
