# Traditional Chinese, as written in Taiwan. A message missing here shows in English. See docs/TRANSLATING.md.

core-system-could-not-identify-the-discarded-changes = 無法識別已放棄的更改。
core-system-choose-a-gitcraft-discard-backup = 請選擇一個 GitCraft 放棄備份。
core-system-this-discard-backup-is-no-longer = 此放棄備份已不可用。
core-system-could-not-read-the-files-in = 無法讀取此恢復備份中的檔案。
core-system-there-are-no-files-in-this = 此恢復備份中沒有檔案。
core-system-the-files-have-changed-since-the = 恢復之後檔案已發生變化。恢復此備份前請先儲存這些更改。
core-system-an-untracked-file-would-be-overwritten = 一個未追蹤的檔案將被覆蓋。恢復此備份前請先移走它。
core-system-could-not-reset-the-working-files =
    { $message }
    恢復失敗後無法重設工作檔案：{ $detail }
    備份仍然可用。
core-system-could-not-start = 無法啟動 { $program }：{ $error }
core-system-choose-an-editor-executable = 請選擇編輯器可執行檔案。
core-system-the-executable-was-not-found-browse = 找不到該可執行檔案。請瀏覽到它的完整路徑，或使用 PATH 中的命令。
core-system-this-editor-has-no-launcher-on = 此編輯器在此平臺上沒有啟動器。
core-system-via-launch-services-use-open-sample = 透過 Launch Services 使用 { $app }。請用「開啟範例」進行驗證。
core-system-the-launcher-was-not-found-on = 在 PATH 中找不到啟動器 { $cmd }。如果已安裝該編輯器，請選擇自訂可執行檔案。
core-system-could-not-create-a-temporary-folder = 無法建立臨時資料夾：{ $error }
core-system-could-not-write-the-sample-file = 無法寫入範例檔案：{ $error }
core-system-the-temporary-folder-path-is-not = 臨時資料夾路徑不是有效的 UTF-8。
core-system-choose-the-editor-executable-in-preferences = 請在「偏好設定 > 外部工具」中選擇編輯器可執行檔案。
core-system-choose-a-supported-editor-in-preferences = 請在「偏好設定 > 外部工具」中選擇受支援的編輯器。
core-system-editor-launcher-wasnt-found = 找不到編輯器啟動器 { $cmd }。
core-system-editor-launcher-wasnt-found-choose-its = 找不到編輯器啟動器 { $cmd }。請在「偏好設定 > 外部工具」中選擇其可執行檔案。
core-system-could-not-open = 無法開啟 { $app }：{ $stderr }
core-system-choose-the-terminal-executable-in-preferences = 請在「偏好設定 > 外部工具」中選擇終端機可執行檔案。
core-system-choose-a-supported-terminal-in-preferences = 請在「偏好設定 > 外部工具」中選擇受支援的終端機。
core-system-no-terminal-launcher-found-choose-one = 找不到終端機啟動器。請在「偏好設定 > 外部工具」中選擇一個。
core-system-git-bash-wasnt-found-next-to = 在設定的 Git 可執行檔案旁邊找不到 Git Bash。
core-system-custom-flags-contain-an-unclosed-quote = 自訂引數中有未閉合的引號。
core-system-this-file-has-no-changes-to = 此檔案沒有可匯出的更改。
core-system-there-are-no-uncommitted-changes-to = 沒有可放入補丁的未提交更改（新檔案需要先暫存）。
core-system-merge-commits-cannot-be-exported-as = 合併提交無法匯出為郵件補丁。請改為選擇單個提交。
core-system-the-patch-series-exceeds-the-64 = 補丁系列超出了 64 MB 的匯出上限。請少選一些提交。
core-system-the-patch-contains-a-path-that = 補丁中有一個不是有效 UTF-8 的路徑。
core-system-git-could-not-list-all-paths = Git 無法列出補丁中的所有路徑。
core-system-git-could-not-identify-both-paths = Git 無法識別重新命名檔案的兩個路徑。
core-system-no-paths-found-in-the-patch = 補丁中沒有找到路徑。
core-system-could-not-open-the-git-commit = 無法開啟 Git 提交範本：{ $error }
core-system-git-commit-templates-must-be-text = Git 提交範本必須是小於 64 KB 的文字。
core-system-the-git-commit-template-is-not = Git 提交範本不是 UTF-8。
core-system-select-a-regular-file = 請選擇一個普通檔案
core-system-could-not-read-the-patch-for = 無法讀取補丁以供審閱：{ $error }
core-system-the-temporary-patch-path-contains-unsupported = 臨時補丁路徑包含不受支援的字元。
core-system-could-not-read-the-patch-preview = 無法讀取補丁預覽：{ $error }
core-system-the-file-summary-is-unavailable-for = 此電子郵件沒有檔案摘要。匯入時 Git 會解碼這些郵件。
core-system-the-patch-file-changed-after-you = 審閱後補丁檔案發生了變化。套用前請重新開啟預覽。
core-system-could-not-read-the-patch-file = 無法讀取補丁檔案：{ $error }
core-system-the-patch-filename-contains-unsupported-characte = 補丁檔名包含不受支援的字元。
core-system-finish-or-abort-the-current-git = 匯入郵件補丁前請先完成或中止目前的 Git 操作。
core-system-the-saved-path-is-a-file = 儲存的路徑是一個檔案。請選擇儲存庫資料夾。
core-system-the-repository-folder-could-not-be = 找不到儲存庫資料夾。
core-system-could-not-open-the-repository-folder = 無法開啟儲存庫資料夾。{ $error }
core-system-enter-each-range-as-base-tip = 請將每個範圍輸入為 基礎..頂端，使用兩個提交 ID、分支或標籤。
core-system-git-could-not-resolve-to-a = Git 無法將 { $reference } 解析為提交。
core-system-conflict-prevention-is-off-while-is = 簽出 { $head } 時衝突預防處於關閉狀態。
core-system-no-branch-matches-this-repositorys-base = 沒有分支符合此儲存庫的基礎分支。
core-system-no-target-branch-to-compare-with = 沒有可比較的目標分支。
core-system-git-could-not-resolve-both-commits = Git 無法解析預覽所需的兩個提交。
core-system-git-reported-a-merge-conflict-without = Git 報告了合併衝突，但沒有指明檔案。
core-system-the-displayed-diff-has-changed-refresh = 顯示的差異已變化。請重新整理後重新選擇更改。
core-system-partial-staging-requires-utf-8-text = 部分暫存需要 UTF-8 文字。請暫存整個檔案以保留其原始編碼。
core-system-that-change-is-no-longer-there = 這處更改已不存在。檔案已變化，請重試。
core-system-invalid-hunk-header = 程式碼區塊頭無效
core-system-invalid-old-hunk-range = 舊程式碼區塊範圍無效
core-system-invalid-new-hunk-range = 新程式碼區塊範圍無效
core-system-hunk-at-line-did-not-apply = 第 { $start } 行的程式碼區塊未能套用
core-system-hunk-range-overflow = 程式碼區塊範圍溢位
core-system-the-temporary-index-path-is-not = 臨時索引路徑不是有效的 UTF-8。
core-system-the-original-path-already-exists-move = 原路徑已存在。貯藏重新命名前請先移走它。
core-system-could-not-open-a-temporary-rename = 無法開啟臨時重新命名補丁。
core-system-there-are-no-unstaged-changes-to = 沒有可放棄的未暫存更改。
core-system-the-rename-or-its-working-file = 重新命名或其工作檔案已變化。請重新整理後重試。
core-system-git-kept-the-snapshot-in-stashes = 清理失敗前，Git 已將快照保留在「貯藏」中。{ $message }
core-system-there-are-no-untracked-files-to = 沒有可貯藏的未追蹤檔案。
core-system-could-not-read-all-untracked-paths = 無法安全地讀取所有未追蹤路徑。
core-system-an-untracked-file-overlaps-a-staged = 一個未追蹤的檔案與已暫存的刪除重疊。請先提交該刪除或取消暫存。
core-system-the-displayed-diff-changed-refresh-it = 顯示的差異已變化。請重新整理後重新選擇更改。
core-system-the-selected-hunk-is-unavailable = 所選程式碼區塊不可用。
core-system-the-selected-change-overlaps-staged-changes = 所選更改與已暫存的更改重疊。請先貯藏該檔案，或取消暫存重疊的更改。
core-system-no-changed-lines-were-selected = 沒有選擇任何更改的行。
core-system-the-selection-was-saved-to-the = 所選內容已儲存到貯藏中。Git 無法將其從工作目錄中移除：{ $error }
core-system-the-file-is-too-large-for = 檔案太大，無法預覽格式。
# A text encoding. BOM is the byte order mark.
core-system-utf-8-with-bom = UTF-8（帶 BOM）
core-system-no-line-endings = 無行尾
core-system-git-could-not-verify-the-file = Git 無法驗證該檔案的 working-tree-encoding 屬性。
core-system-git-specifies-a-working-tree-encoding = Git 為此檔案指定了工作區編碼。轉換為 UTF-8 前請檢查 .gitattributes。
core-system-the-file-changed-outside-this-editor = 檔案在此編輯器之外被修改。你的草稿已保留；儲存前請重新開啟檔案並進行比較。
core-system-file-has-no-parent-directory = 檔案沒有父目錄
core-system-file-has-no-name = 檔案沒有名稱
core-system-the-file-resolves-outside-this-repository = 該檔案解析到此儲存庫之外，無法在這裡儲存。
core-system-the-file-resolves-into-the-repositorys = 該檔案解析到儲存庫的 Git 後設資料中，無法在這裡儲存。
core-system-the-resolved-path-is-not-valid = 解析後的路徑不是有效的 UTF-8，無法驗證其屬性。
core-system-could-not-verify-the-git-lfs = 無法驗證 { $file } 的 Git LFS 鎖：{ $error }
core-system-lock-with-git-lfs-before-editing = 編輯前請先用 Git LFS 鎖定 { $file }。
core-system-the-output-format-or-destination-changed = 預覽後輸出格式或目標發生了變化。儲存前請重新檢查檔案格式。
# Shown after the code ENCODING_DECODE_LOSS, which stays in English.
core-system-existing-bytes-cannot-be-decoded = 現有位元組無法用此編碼解碼。請選擇正確的儲存庫編碼，或明確將審閱後的文字轉換為 UTF-8；原檔案已保留。
core-system-reload-the-file-history-to-continue = 請重新載入檔案歷史以繼續。
core-system-this-history-position-is-invalid = 此歷史位置無效。
core-system-choose-a-commit-to-blame = 請選擇一個要追溯的提交。
core-system-could-not-read-this-file-for = 無法讀取此檔案以進行追溯
core-system-this-file-exceeds-the-2-mb = 此檔案超出了追溯的 2 MB 上限。請在外部編輯器中開啟。
core-system-this-file-exceeds-the-100-000 = 此檔案超出了追溯的 100,000 行上限。
core-system-is-not-a-file-in-this = 「{ $file }」不是此儲存庫中的檔案
core-system-could-not-read-this-file-it = 無法讀取此檔案。它可能已被移動或刪除。
core-system-this-file-is-too-large-to = 此檔案太大，無法複製。
core-system-this-is-a-binary-file-so = 這是二進位檔案，無法作為文字複製。
core-system-git-version-check-timed-out = Git 版本檢查超時。
core-system-git-could-not-start-requirement = GitCraft 需要 Git 2.38 或更高版本。Git 無法啟動。請檢查「偏好設定 > 實驗性 > Git 可執行檔案」。
core-system-git-is-too-old = GitCraft 需要 Git 2.38 或更高版本。設定的可執行檔案報告的版本為 Git { $version }。
core-system-git-reported-no-version = GitCraft 需要 Git 2.38 或更高版本。設定的可執行檔案沒有報告 Git 版本。
core-system-history-filters-must-be-at-most = 歷史篩選不能超過 4,096 位元組，且不能包含 NUL 字元。
core-system-enter-dates-in-yyyy-mm-dd = 請按 YYYY-MM-DD 格式輸入日期。
core-system-the-end-date-must-be-on = 結束日期不能早於開始日期。
core-system-choose-a-supported-content-search-mode = 請選擇受支援的內容搜尋模式。
core-system-enter-a-repository-relative-path-using = 請輸入相對於儲存庫的路徑，使用正斜槓。
core-system-a-git-read-stopped-unexpectedly = 一次 Git 讀取意外停止
core-system-git-status-read-stopped-unexpectedly = Git 狀態讀取意外停止
# Shown above a diff. $old and $new are Git file modes such as 100644 and 100755.
core-system-file-mode-changed = 檔案模式從 { $old } 更改為 { $new }
core-system-partial-changes-and-text-patch-export = 部分更改和文字補丁匯出需要 UTF-8 的補丁內容。請暫存整個檔案以保留其原始位元組，或先明確將其轉換為 UTF-8。
core-system-large-diff-use-the-virtualized-comparison = 差異較大：請使用虛擬化比較或整個檔案的操作。
core-system-binary-file = 二進位檔案
core-system-history-changed-reload-the-repository-to = 歷史已變化；請重新載入儲存庫以繼續。
core-system-could-not-create-a-cancellable-git = 無法建立可取消的 Git 任務：{ $error }
core-system-could-not-start-git = 無法啟動 git：{ $error }
core-system-could-not-read-the-selected-git = 無法讀取所選的 Git LFS 指標。請重新整理檔案後重試。
core-system-the-lfs-pointer-changed-refresh-the = LFS 指標已變化。請重新整理檔案並檢查新的物件 ID。
core-system-git-lfs-kept-the-pointer-because = 由於無法快取物件，Git LFS 保留了指標。請檢查 LFS 端點和下載設定。
core-system-the-working-copy-no-longer-has = 工作副本中已沒有此指標。現有檔案內容已保留。
core-system-this-pointer-uses-a-git-lfs = 此指標使用了 Git LFS 擴充功能。請使用儲存庫的 Git LFS 設定恢復它。
core-system-the-pointer-differs-from-the-current = 指標與目前提交或已暫存的版本不同。恢復前請檢查該檔案。
core-system-the-working-pointer-is-unavailable = 工作指標不可用。
core-system-the-working-pointer-changed-review-the = 工作指標已變化。恢復前請檢查該檔案。
core-system-git-lfs-did-not-report-a = Git LFS 沒有報告本地快取。
core-system-download-the-git-lfs-object-before = 替換工作副本指標前，請先下載 Git LFS 物件。
core-system-the-cached-lfs-object-is-larger = 快取的 LFS 物件大於審閱時的大小。
core-system-the-cached-lfs-object-failed-verification = 快取的 LFS 物件未透過驗證。工作指標已保留。
core-system-the-working-pointer-changed-while-reading = 讀取快取物件期間工作指標發生了變化。
core-system-repository-scan-canceled = 儲存庫掃描已取消。
core-system-could-not-scan-this-folder = 無法掃描此資料夾：{ $error }
core-system-branch-is-required = 需要 { $branch } 分支
# $kind is the Gitflow branch type: feature, release or hotfix.
core-system-gitflow-name-is-required =
    { $kind ->
        [feature] 需要功能名稱
        [release] 需要發布名稱
       *[hotfix] 需要熱修復名稱
    }
core-system-unknown-gitflow-branch-type = 未知的 Gitflow 分支型別
# $kind is the Gitflow branch type: feature, release or hotfix.
core-system-gitflow-branch-required-to-start =
    { $kind ->
        [feature] 開始功能需要 { $branch } 分支
        [release] 開始發布需要 { $branch } 分支
       *[hotfix] 開始熱修復需要 { $branch } 分支
    }
core-system-unknown-gitflow-branch-type-2 = 未知的 Gitflow 分支型別。
core-system-the-tag-is-invalid = 標籤 { $tag } 無效。
core-system-tag-exists-and-does-not-point = 標籤 { $tag } 已存在，但沒有指向提交。
# $kind is the Gitflow branch type: feature, release or hotfix.
core-system-gitflow-branch-required-to-finish-this =
    { $kind ->
        [feature] 完成此功能需要分支 { $branch }。
        [release] 完成此發布需要分支 { $branch }。
       *[hotfix] 完成此熱修復需要分支 { $branch }。
    }
core-system-the-target-branch-is-checked-out = 目標分支 { $branch } 已在 { $path } 中簽出。
core-system-tag-already-exists-and-does-not = 標籤 { $tag } 已存在，且與這個未完成的操作不一致。
# $kind is the Gitflow branch type: feature, release or hotfix.
core-system-gitflow-nothing-to-finish =
    { $kind ->
        [feature] 沒有要完成的功能
        [release] 沒有要完成的發布
       *[hotfix] 沒有要完成的熱修復
    }
core-system-branch-is-required-to-finish-feature = 完成功能需要 { $branch } 分支
# $kind is the Gitflow branch type: feature, release or hotfix.
core-system-gitflow-branch-required-to-finish =
    { $kind ->
        [feature] 完成該功能需要 { $branch } 分支
        [release] 完成該發布需要 { $branch } 分支
       *[hotfix] 完成該熱修復需要 { $branch } 分支
    }
core-system-a-default-branch-could-not-be = 無法確定預設分支。清理分支需要一個預設分支作為比較物件。
core-system-git-returned-an-incomplete-branch-record = Git 傳回了不完整的分支記錄。
core-system-could-not-inspect-gitmodules = 無法檢查 .gitmodules：{ $error }
core-system-gitmodules-must-be-a-regular-file = .gitmodules 必須是普通檔案。
core-system-could-not-read-gitmodules = 無法讀取 .gitmodules：{ $error }
core-system-gitmodules-exceeds-the-1-mib-review = .gitmodules 超出了 1 MiB 的審閱上限。
core-system-the-path-is-no-longer-listed = 該路徑已不在 .gitmodules 中。
core-system-more-than-one-submodule-uses-this = .gitmodules 中有多個子模組使用此路徑。
core-system-enter-a-remote-url-or-path = 請輸入不含控制字元的遠端 URL 或路徑。
core-system-could-not-resolve-repository-folder = 無法解析儲存庫資料夾：{ $error }
core-system-resolve-the-linked-submodule-folder-before = 更新 URL 前請先解析連結的子模組資料夾。
core-system-gitmodules-changed-since-this-review-open = 此次審閱後 .gitmodules 已變化。請重新開啟子模組詳情。
# "git lfs install" is a command; keep it as is.
core-system-this-revision-uses-git-lfs = 此修訂使用了 Git LFS。請安裝 Git LFS 並執行 git lfs install，然後重試簽出。
core-system-git-lfs-version-check-timed-out = Git LFS 版本檢查超時。
core-system-could-not-check-the-target-tree = 無法檢查目標檔案樹的 Git LFS 屬性。
core-system-could-not-read-the-target-trees = 無法讀取目標檔案樹的 Git LFS 屬性。
core-system-git-lfs-configuration-check-timed-out = Git LFS 設定檢查超時。
core-system-git-lfs-did-not-report-its = Git LFS 沒有報告其快取位置。
core-system-cache-cleanup-is-unavailable-for-a = 自訂或共享的 Git LFS 儲存目錄無法進行快取清理。
core-system-git-lfs-returned-an-unrecognized-cache = Git LFS 傳回了無法識別的快取候選項。請更新 Git LFS 後重試。
core-system-a-git-lfs-cache-object-points = 一個 Git LFS 快取物件指向了預期位置之外。
core-system-git-lfs-returned-incomplete-cache-details = Git LFS 傳回的快取詳情不完整。請更新 Git LFS 後重試。
core-system-git-returned-incomplete-lockable-attributes = Git 傳回的可鎖定屬性不完整。
core-system-the-git-lfs-lock-server-did = Git LFS 鎖伺服器沒有響應。
core-system-the-git-lfs-server-did-not = Git LFS 伺服器沒有傳回經過驗證的鎖所有權。
core-system-missing-git-lfs-lock-id = 缺少 Git LFS 鎖 ID。
core-system-missing-git-lfs-lock-path = 缺少 Git LFS 鎖路徑。
core-system-an-ignore-rule-must-be-a = 忽略規則必須是單行文字。
core-system-could-not-read-gitignore-its-contents = 無法讀取 .gitignore，其內容已保留：{ $error }
core-system-this-gitignore-contains-binary-or-unsupported = 此 .gitignore 包含二進位或不受支援的編碼資料。其內容已保留。
core-system-choose-an-empty-folder-for-a = 請為新儲存庫選擇一個空資料夾。現有檔案沒有被更改。
core-system-repository-created-but-git-lfs-setup = 儲存庫已建立，但 Git LFS 設定沒有完成：{ $message }。請檢查 Git LFS 安裝和現有的 pre-push 掛鉤，然後在儲存庫偏好設定中重試「初始化 LFS」。
# Shown after the code ENCODING_UNREPRESENTABLE, which stays in English.
core-system-text-cannot-be-saved-as = 此文字無法儲存為 { $encoding }。請儲存為 UTF-8 以保留所有字元。
core-system-set-your-name-and-email-profiles = 請先設定你的姓名和電子郵件（在「個人資料」或「帳戶」中）。
core-system-a-gpg-passphrase-cannot-contain-line = GPG 密碼短語不能包含換行字元。
core-system-the-key-was-created-but-could = 金鑰已建立，但之後找不到它。
core-system-no-public-key-found-for = 找不到 { $key } 的公鑰
core-system-the-backup-files-or-git-operation = 備份檔案或 Git 操作已變化。刪除前請重新審閱候選項。
core-system-gitcraft-is-closing = GitCraft 正在關閉。
core-system-request-cancelled = 請求已取消
core-system-the-request-timed-out = 請求超時。
core-system-read-cancelled-or-timed-out = 讀取已取消或超時
core-system-git-command-timed-out-review-the = Git 命令超時。重試前請檢查儲存庫狀態。
core-system-git-read-cancelled-or-timed-out = Git 讀取已取消或超時
core-system-git-output-exceeded-the-read-budget = Git 輸出超出了讀取上限
core-system-these-commits-include-a-merge-interactive = 這些提交中包含合併提交。不支援對合併提交進行互動式重定基底。
core-system-could-not-locate-the-repositorys-git = 找不到儲存庫的 Git 目錄。
core-system-finish-or-abort-the-current-replay = 開始另一個計畫前，請先完成或中止目前的重放。
core-system-each-replay-step-must-identify-a = 每個重放步驟都必須用完整雜湊指明一個提交。
core-system-a-replay-command-must-be-one = 重放命令必須是一行非空內容，且不超過 8192 位元組。
core-system-the-replay-plan-contains-a-merge = 重放計畫中包含合併提交。請單獨揀選它以選擇父提交。
core-system-could-not-prepare-a-merge-conflict = 無法準備合併衝突。{ $error }
core-system-the-folder-doesnt-exist = 資料夾 { $path } 不存在
core-system-is-not-a-git-repository = { $path } 不是 Git 儲存庫
core-system-the-selected-commit-is-no-longer = 所選提交已不可用。
core-system-the-selected-commit-is-invalid = 所選提交無效。
core-system-this-repositorys-remote-isnt-on-a = 此儲存庫的遠端不在已連線的服務上（{ core-hosting-settings }）。
core-system-enter-a-folder-name-without-parent = 請輸入資料夾名稱，不要包含上級目錄。
core-system-no-available-clone-folder-name-was = 找不到可用的複製資料夾名稱。請換一個名稱或上級資料夾。
core-system-enter-a-repository-url-or-path = 請輸入儲存庫 URL 或路徑，不要包含命令選項。
core-system-use-a-single-valid-folder-name = 請在所選上級資料夾中使用一個有效的資料夾名稱。
core-system-folder-already-exists-try = 資料夾 { $name } 已存在。請試試 { $available }。
core-system-lfs-required-history-downloaded = { core-system-this-revision-uses-git-lfs } Git 歷史已下載到 { $folder }。
core-system-the-repository-was-cloned-but-its = 儲存庫已複製，但無法初始化其子模組：{ $message }
core-system-the-repository-was-cloned-but-the = 儲存庫已複製，但無法設定稀疏簽出：{ $message }
core-system-settings-path-has-no-parent = 設定路徑沒有父目錄
core-system-invalid-preferences-were-preserved-in = 無效的偏好設定已儲存在 { $saved } 中。
core-system-could-not-read-the-existing-preferences = 無法讀取 { $path }：{ $error }。現有的偏好設定已保留。
core-system-restored-preferences-from-the-last-readable = 已從最近一個可讀取的備份恢復偏好設定。
core-system-no-readable-backup-was-available = { $warning } 沒有可讀取的備份。
core-system-preferences-must-be-a-json-object = 偏好設定必須是 JSON 物件。
core-system-preferences-on-disk-are-invalid-restart = 磁碟上的偏好設定無效。儲存前請重新啟動以恢復它們。
core-system-could-not-lock-the-preferences = 無法鎖定偏好設定：{ $error }
core-system-failed-to-open-path = 無法開啟路徑
core-system-failed-to-open = 無法開啟：{ $error }
core-system-the-stash-message-contains-an-invalid = 貯藏說明包含無效字元。
core-system-git-could-not-resolve-the-stash = Git 無法解析貯藏路徑。
core-system-this-repository-does-not-have-a = 此儲存庫沒有 GitCraft 可以安全編輯的基於檔案的貯藏記錄。
core-system-could-not-lock-the-stash-list = 無法鎖定貯藏列表：{ $error }
core-system-that-stash-no-longer-exists = 該貯藏已不存在。
core-system-the-selected-stash-moved-refresh-and = 所選貯藏的位置已變化。請重新整理後重試。
core-system-the-stash-log-is-incomplete = 貯藏記錄不完整。
core-system-the-stash-log-entry-has-no = 貯藏記錄項目沒有說明欄位。
core-system-the-stash-order-changed-refresh-and = 貯藏順序已變化。請重新整理後重試。
core-system-the-repository-window-has-closed = 儲存庫視窗已關閉。
core-system-paste-at-most-256-kb-at = 每次向終端機貼上的內容不能超過 256 KB。
core-system-that-terminal-has-closed = 該終端機已關閉
core-system-terminal-input-is-busy-or-closed = 終端機輸入正忙或已關閉。請稍候再傳送更多輸入。
core-system-the-update-feed-names-an-invalid = 更新來源中的版本號無效。
core-system-the-newest-release-has-no-update = 最新版本沒有適用於此平臺的更新。
core-system-the-update-feed-has-an-invalid = 更新來源中的下載位址無效。
core-system-the-update-feed-has-an-insecure = 更新來源中的下載位址不安全。
core-system-the-update-signature-is-malformed = 更新簽名格式錯誤。
core-system-the-update-public-key-is-invalid = 更新公鑰無效。
core-system-the-updates-signature-doesnt-match-it = 更新的簽名不符合，沒有安裝。
core-system-the-update-is-signed-for-version = 該更新的簽名對應版本 { $signed }，而不是 { $version }。
core-system-this-copy-was-installed-from-a = 此副本是透過軟體包安裝的。請從 GitHub Releases 安裝較新的 DEB 或 RPM 軟體包。
core-system-updates-arent-available-on-this-platform = 此平臺不提供更新。
core-system-the-update-feed-answered = 更新來源傳回了 { $status }。
core-system-the-update-feed-is-too-large = 更新來源太大。
core-system-the-update-feed-is-not-valid = 更新來源無效。
core-system-could-not-save-the-update = 無法儲存更新：{ $error }
core-system-the-download-answered = 下載傳回了 { $status }。
core-system-the-update-is-too-large = 更新太大。
core-system-could-not-find-gitcraft = 找不到 GitCraft：{ $error }
core-system-could-not-identify-this-gitcraft-process = 無法識別此 GitCraft 程序：{ $error }
core-system-could-not-schedule-the-installer = 無法安排安裝程式：{ $error }
core-system-this-copy-is-not-an-appimage = 此副本不是 AppImage。
core-system-could-not-find-gitcrafts-application-bundle = 找不到 GitCraft 的應用程式包。
core-system-could-not-locate-windows-powershell = 找不到 Windows PowerShell。
core-system-could-not-find-the-installed-gitcraft = 找不到已安裝的 GitCraft。
core-system-could-not-start-gitcraft-again = 無法重新啟動 GitCraft：{ $error }
core-system-the-update-is-not-an-appimage = 該更新不是 AppImage。
core-system-the-appimage-has-no-folder = 該 AppImage 沒有所在資料夾。
core-system-could-not-write-the-update-next = 無法在 AppImage 旁邊寫入更新：{ $error }
core-system-could-not-replace-the-appimage = 無法替換 AppImage：{ $error }
core-system-could-not-find-a-package-manager = 找不到用於安裝更新的軟體包管理器。
core-system-could-not-find-pkexec = 找不到用於要求管理員權限的 pkexec。請使用軟體包管理器安裝更新。
core-system-could-not-ask-for-administrator-permission = 無法要求管理員權限：{ $error }
core-system-the-package-installer-failed = 軟體包安裝程式失敗：{ $error }
core-system-the-package-installer-exited-with = 軟體包安裝程式結束，代碼為 { $code }。
core-system-the-application-has-no-folder = 該應用程式沒有所在資料夾。
core-system-could-not-unpack-the-update-next = 無法在 GitCraft 旁邊解包更新：{ $error }
core-system-could-not-unpack-the-update = 無法解包更新：{ $error }
core-system-the-update-holds-no-application = 該更新中沒有應用程式。
core-system-could-not-move-the-current-gitcraft = 無法移走目前的 GitCraft：{ $error }
core-system-could-not-install-the-update = 無法安裝更新：{ $error }
core-system-cannot-watch = 無法監視 { $directory }：{ $error }
core-system-workspace = 工作區
core-system-could-not-write-the-workspace = 無法寫入工作區：{ $error }
core-system-the-workspace-file-is-larger-than = 工作區檔案大於 1 MiB。
core-system-could-not-read-the-workspace = 無法讀取工作區：{ $error }
core-system-this-is-not-a-gitcraft-workspace = 這不是 GitCraft 工作區檔案。
core-system-imported-workspace = 匯入的工作區
core-system-the-workspace-file-is-larger-than-2 = 工作區檔案大於 8 MiB。
core-system-could-not-read-the-workspace-folders = 無法讀取工作區資料夾：{ $error }
core-system-folder-path-is-missing = 缺少資料夾路徑
core-system-a-block-comment-in-the-workspace = 工作區中的一個塊註釋不完整。
core-system-this-linked-worktree-is-no-longer = 此連結的工作樹已不再註冊。
core-system-choose-a-worktree-folder-and-enter = 請選擇工作樹資料夾並輸入有效的分支名稱。
core-system-the-folder-already-has-a-worktree = 資料夾 { $path } 中已有工作樹。
core-system-is-already-checked-out-at = { $branch } 已在 { $path } 簽出。
core-system-the-folder-already-contains-files-choose = 資料夾 { $path } 中已有檔案。請選擇一個空資料夾或新資料夾。
core-system-could-not-use = 無法使用 { $path }。{ $error }
core-system-enter-a-valid-name-for-the = 請為新分支輸入有效的名稱。
core-system-the-branch-already-exists-choose-the = 分支 { $branch } 已存在。請選擇現有分支或輸入新名稱。
core-system-the-worktree-is-locked-disconnected-or = 工作樹已鎖定、斷開連線或已移動。請重新整理並重新檢查。
core-system-could-not-remove-the-stale-worktree = 無法移除過時的工作樹註冊資訊。{ $error }
core-system-the-worktree-registry-is-outside-the = 工作樹登錄檔位於儲存庫之外。
core-system-the-worktree-is-locked-or-its = 工作樹已鎖定，或其 Git 連結已變化。
core-system-the-worktree-registration-is-ambiguous-or = 工作樹註冊資訊不明確或已被重新導向。
core-system-gits-registration-for-this-folder-could = 找不到 Git 對此資料夾的註冊資訊。
core-system-the-worktree-was-reconnected-or-locked = 工作樹已重新連線或已鎖定。請重新整理後重試。
core-system-runtime-directory-not-private = 執行階段目錄 { $path } 必須由目前的使用者擁有，且權限必須為 0700。
core-system-storage-directory-changed = 儲存目錄 { $path } 已變更。請先重新啟動 GitCraft，再將資料儲存至該目錄。
core-system-storage-entry-not-file = 儲存項目 { $path } 不是一般檔案。
core-system-storage-entry-not-owned = 儲存項目 { $path } 必須由目前的使用者擁有，且其他使用者不得有寫入權限。
core-system-storage-record-invalid = { $path } 中的儲存中繼資料無效或不相容。請先還原中繼資料再繼續。
core-system-storage-lock-not-owned = 儲存鎖 { $path } 必須由目前的使用者擁有。
core-system-storage-directory-not-owned = 儲存目錄 { $path } 必須由目前的使用者擁有。

core-system-migration-conflict = 記錄於 { $path } 的移轉作業與此個人資料衝突。請還原原始位置，或手動復原不完整的個人資料。
core-system-migration-no-readable-preferences = 所選的舊版個人資料沒有可讀取的偏好設定或備份。請先還原其設定，再啟動 GitCraft。
core-system-sample-path-not-utf8 = 資料夾路徑 { $path } 包含 GitCraft 無法傳遞給 Git 的字元，因此無法在此建立範例專案。

core-system-formatter-executable = 請使用絕對路徑選擇格式化工具的執行檔。
core-system-formatter-input-limit = 外部格式化工具接受的檔案大小上限為 1 MiB。
core-system-formatter-failed = 外部格式化工具執行失敗。{ $error }
core-system-formatter-invalid = 格式化工具傳回的文字為空白或不是有效的 UTF-8 文字。
core-system-formatter-output-limit = 格式化工具的輸出超過限制。
core-system-duplicate-job = 此 Git 操作已在執行中。
