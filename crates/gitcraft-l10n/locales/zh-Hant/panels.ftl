# Traditional Chinese, as written in Taiwan. A message missing here shows in English. See docs/TRANSLATING.md.

# A heading over the AI's notes on a merge conflict, with how many there are.
panels-ai-notes = AI 備註（{ $count }）

panels-local-branches = 本地分支
panels-remotes = 遠端
panels-worktrees = 工作樹
panels-stashes = 貯藏
panels-patches = 補丁
panels-pull-requests = 拉取請求
panels-issues = 議題
panels-teams-and-conflict-prevention = 團隊與衝突預防
panels-tags = 標籤
panels-submodules = 子模組
panels-sidebar-sections = 側邊欄區段
panels-choose-which-sections-appear-and-set = 選擇要顯示的區段並設定其順序。有活動警告時，隱藏的區段可能會重新顯示。
panels-move-section =
    { $direction ->
        [up] 上移 { $section }
       *[down] 下移 { $section }
    }
panels-reset-to-default = 恢復預設
panels-done = 完成
panels-collapse-panel-ctrl-j = 摺疊面板（Ctrl+J）
panels-agents = 代理
panels-list = 列表
panels-loading = 正在載入…
panels-viewing = 正在檢視
panels-customize-sidebar-sections = 自訂側邊欄區段
panels-filter-ctrl-alt-f = 篩選（Ctrl + Alt + f）
panels-clean-up-local-branches = 清理本地分支
# A section heading in the left panel.
panels-local-heading = 本地
panels-add-a-remote = 新增遠端
# A section heading in the left panel.
panels-remote-heading = 遠端
panels-fetch = 取得 { $remote }
panels-remote-details-for = { $remote } 的遠端詳情
panels-open-remote = 開啟遠端：{ $remote }
panels-hide-all-remote-branches = 隱藏 { $remote } 的所有分支
panels-show-all-remote-branches = 顯示 { $remote } 的所有分支
panels-remove = 移除 { $remote }
panels-add-a-new-worktree = 新增新工作樹
# A section heading in the left panel.
panels-worktrees-heading = 工作樹
panels-main-worktree = 主工作樹
panels-open-worktree = 開啟工作樹
panels-lock-worktree = 鎖定工作樹
panels-unlock-worktree = 解鎖工作樹
panels-remove-worktree = 移除工作樹
panels-remove-worktree-and-delete-branch = 移除工作樹並刪除分支…
panels-gitflow-settings = Gitflow 設定
panels-start-feature = 開始功能
panels-start-hotfix = 開始熱修復
panels-start-release = 開始發布
panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] 右鍵點選以完成此功能
        [release] 右鍵點選以完成此發布
       *[hotfix] 右鍵點選以完成此熱修復
    }
panels-finish = 完成 { $branch }
panels-stop-tracking = 停止追蹤 { $pattern }
panels-another-user = 其他使用者
panels-you = 你
panels-locked-by = 已由 { $owner } 鎖定
panels-unlock = 解鎖 { $file }
panels-force-unlock = 強制解鎖
panels-force-unlock-2 = 強制解鎖
panels-force-unlock-this-file = 強制解鎖此檔案？
panels-remove-the-git-lfs-lock-on = 移除 { $file } 上的 Git LFS 鎖？
panels-could-not-verify-git-lfs-locks = 無法驗證 Git LFS 鎖。
panels-no-patterns-tracked-yet-right-click = 還沒有追蹤任何模式。右鍵點選檔案即可用 LFS 追蹤其型別。
# A section heading in the left panel.
panels-stashes-heading = 貯藏
# A section heading in the left panel.
panels-patches-heading = 補丁
panels-save-uncommitted-changes-as-a-patch = 將未提交的更改儲存為補丁…
panels-apply-a-patch-file = 套用補丁檔案…
panels-share-a-private-patch = 分享私有補丁…
# A section heading in the left panel.
panels-teams-heading = 團隊
panels-checking-for-conflicts = 正在檢查衝突…
panels-conflict-prevention-is-off-for-this = 此儲存庫已關閉衝突預防。
panels-merge-target = 合併目標  { $target }
panels-last-checked = 上次檢查  { $time }
panels-no-conflicts-in-the-committed-changes = 已提交的更改中沒有衝突。
panels-potential-conflicts-in-committed-changes-pick = 已提交的更改中可能存在衝突。選擇一個檔案來比較兩端的版本。
panels-compare = 比較
panels-compare-with = 將 { $file } 與 { $target } 比較
panels-compare-2 = 比較 { $file }
# A section heading in the left panel.
panels-tags-heading = 標籤
panels-add-submodule = 新增子模組
# A section heading in the left panel.
panels-submodules-heading = 子模組
panels-this-submodule-is-in-sync-with = 此子模組與你的儲存庫同步。
panels-this-submodule-is-out-of-sync = 此子模組與你的儲存庫不同步。
panels-your-submodule-directory-has-not-been = 你的子模組目錄尚未初始化。
panels-this-submodule-has-a-conflict = 此子模組有衝突。
panels-inspect-submodule = 檢視子模組
panels-open-submodule = 開啟子模組：{ $path }
panels-initialize = 初始化 { $path }
panels-update = 更新 { $path }
panels-delete-this-submodule = 刪除此子模組
panels-remove-2 = 移除
panels-remove-local-changes-must-be-committed = 移除 { $path }？本地更改必須先提交、貯藏或備份。
panels-remove-this-submodule = 移除此子模組？
panels-upstream-gone = 上游已不存在
panels-hide-in-the-graph = 在圖表中隱藏
panels-show-in-the-graph = 在圖表中顯示
panels-the-upstream-branch-no-longer-exists = 上游分支 { $upstream } 在本地已不存在。請使用修剪選項取得，或設定新的上游。
panels-checked-out = 已簽出
panels-double-click-to-open-its-worktree = 雙擊開啟其工作樹
panels-double-click-to-check-out-and = 雙擊簽出；如果本地分支落後，會快轉到最新
panels-double-click-to-checkout = 雙擊簽出
panels-hide-all =
    { $what ->
        [local] 隱藏所有本地分支
        [remote] 隱藏所有遠端
       *[tag] 隱藏所有標籤
    }
panels-show-all =
    { $what ->
        [local] 顯示所有本地分支
        [remote] 顯示所有遠端
       *[tag] 顯示所有標籤
    }
panels-local = 本地
panels-remote = 遠端
panels-pull-requests-2 = 拉取請求
panels-teams = 團隊
panels-expand-panel-ctrl-j = 展開面板（Ctrl+J）
panels-focus-section = 聚焦「{ $section }」區段
panels-restore-sidebar-sections = 恢復側邊欄區段

panels-no-matching-files = 沒有符合的檔案。
panels-this-folder-is-empty = 此資料夾為空。
panels-loading-files = 正在載入檔案…
panels-all-changes = 所有更改
panels-tracked-changes-only = 僅已追蹤的更改
panels-keep-staged-changes = 保留已暫存的更改
panels-untracked-files-only = 僅未追蹤的檔案
panels-include-staged-unstaged-and-untracked-files = 包括已暫存、未暫存和未追蹤的檔案。
panels-new-untracked-files-stay-in-the = 新的未追蹤檔案保留在工作目錄中。
panels-stash-changes-and-new-files-while = 貯藏更改和新檔案，同時保留已暫存的更改。
panels-leave-tracked-edits-and-the-index = 保留已追蹤的修改和索引不變。
panels-a-file-with-staged-and-unstaged =
    { "" }
    同時有已暫存和未暫存更改的檔案會在兩處都計數。
# $overlap is empty or the note about files counted twice, on a line of its own.
panels-discard-summary =
    影響 { $count } 個檔案

    已暫存  { $staged }
    未暫存  { $unstaged }
    未追蹤  { $untracked }{ $overlap }

    使用「復原」或「操作」中的丟棄備份即可恢復檔案。
panels-resolve-the-files-to-keep-the = 解決這些檔案即可保留重新套用的更改。
panels-stash-pop-stopped-on-conflicts = 彈出貯藏因衝突而停止
panels-stash-apply-stopped-on-conflicts = 套用貯藏因衝突而停止
panels-resolve-the-files-on-the-new = 請在新分支上解決這些檔案。
panels-stash-branch-stopped-on-conflicts = 從貯藏建立分支因衝突而停止
panels-pull-completed-with-autostash-conflicts = 拉取已完成，但自動貯藏有衝突
panels-the-upstream-changes-are-on-the = 上游更改已在分支上。請解決 Git 重新套用的本地更改。
panels-other-conflicts-remain = 仍有其他衝突
panels-stash-conflicts-resolved = 貯藏衝突已解決
# While recovering from a conflict, how many of the paths are in each state. $scope is stash or conflict.
panels-recovery-summary =
    { $scope ->
        [stash] 貯藏路徑 · { $unresolved } 個未解決 · { $staged } 個已暫存 · { $unstaged } 個未暫存
       *[conflict] 衝突路徑 · { $unresolved } 個未解決 · { $staged } 個已暫存 · { $unstaged } 個未暫存
    }
panels-retained-stash = 保留的貯藏 · { $sha } · { $message }
panels-check-stashes-for-the-copy-git = 請在「貯藏」中檢視 Git 在衝突後儲存的副本。
panels-the-original-stash-is-absent-from = 目前貯藏列表中沒有原來的貯藏。
panels-review-resolved-stash-paths = 提交或刪除貯藏前，請先審閱 { $count } 個已解決的路徑以及其他重新套用的更改。
panels-review-stash = 審閱貯藏
panels-dismiss = 忽略
panels-partially-staged = 部分暫存
panels-partially-staged-2 = { $path }（部分暫存）
panels-partially-staged-this-file-has-staged =
    { "" }
    部分暫存 · 此檔案同時有已暫存和未暫存的更改。
panels-collapse-all = 全部摺疊
panels-expand-all = 全部展開
panels-file-changes-in-working-directory = 工作目錄中有 { $count } 處檔案更改
panels-view-changes = 檢視更改
panels-back-to-history = 返回歷史
panels-move-to-bottom = 移到底部
panels-move-to-right = 移到右側
panels-recompose-with-ai = 用 AI 重新組合
panels-sorted-by-path-click-to-sort = 按路徑排序（點選改為按狀態排序）
panels-sorted-by-status-click-to-sort = 按狀態排序（點選改為按路徑排序）
panels-path = 路徑
panels-tree = 樹
panels-resolve-the-conflicts-or-abort-the = 丟棄更改前，請先解決衝突或中止操作。
panels-checking-discard = 正在檢查要捨棄的變更…
panels-review-discard = 審閱丟棄
panels-discard-all = 全部丟棄
panels-discard-all-changes = 丟棄所有更改？
panels-cannot-preview-discard = 無法預覽丟棄
panels-check-again = 再次檢查
panels-close = 關閉
panels-pulled-branch = 拉取的分支
panels-stashed-local-changes = 已貯藏的本地更改
panels-current-changes = 目前更改
panels-stashed-changes = 已貯藏的更改
panels-discard-all-changes-2 = 丟棄所有更改
# The branch name is drawn right after this text.
panels-file-changes-on-branch = { $count } 處檔案更改，位於
panels-compose-commits-with-ai = 用 AI 組合提交
panels-conflicts-in-progress = 衝突處理中
panels-file-conflicts-were-found = 發現 { $count } 個檔案衝突
panels-conflicted-files = 衝突檔案（{ $count }）
panels-mark-all-resolved = 全部標記為已解決
panels-current = 目前
panels-incoming = 傳入
panels-take-current = 採用目前（{ $branch }）
panels-take-incoming = 採用傳入（{ $branch }）
panels-open-in-the-merge-tool = 在合併工具中開啟
panels-mark-resolved = 標記為已解決
panels-filter-changed-files = 篩選已更改的檔案
panels-clear = 清除
# A file list heading while a filter hides some files.
panels-files-shown-of-total = { $label }（{ $shown }/{ $total }）
panels-unstaged-files = 未暫存的檔案
panels-stage-all-including-hidden = 暫存所有更改，包括被篩選隱藏的檔案
panels-stage-all = 全部暫存
panels-stage-all-changes = 暫存所有更改
panels-no-unstaged-changes = 沒有未暫存的更改
panels-no-unstaged-files-match-the-filter = 沒有與篩選條件符合的未暫存檔案
panels-working-directory-clean = 工作目錄是乾淨的
panels-stage-file = 暫存檔案
panels-staged-files = 已暫存的檔案
panels-unstage-all-including-hidden = 取消暫存所有更改，包括被篩選隱藏的檔案
panels-unstage-all = 全部取消暫存
panels-unstage-all-changes = 取消暫存所有更改
panels-unstage-file = 取消暫存檔案
panels-no-staged-files-match-the-filter = 沒有與篩選條件符合的已暫存檔案
panels-commit = 提交
panels-patch = 補丁
panels-stash = 貯藏
# A check box above the commit message box. The commit button then reads Amend Previous Commit.
panels-amend-previous-commit-option = 修補上一個提交
panels-generate-a-commit-message-with-ai = 用 AI 產生提交說明
panels-review-ai-context = 審閱 AI 上下文…
panels-could-not-generate-a-commit-message = 無法產生提交說明。{ $error }
panels-copy-error = 複製錯誤
panels-ai-settings = AI 設定
panels-share-your-uncommitted-changes-as-a = 將未提交的更改分享為 .patch 檔案，無需推送分支。未追蹤的檔案必須先暫存。任何人都可以用 GitCraft 或 git apply 套用它。
panels-stash-title = 貯藏標題
panels-name-the-stash-with-ai = 用 AI 為貯藏命名
panels-commit-options = 提交選項
panels-compose-with-ai = 用 AI 組合
panels-split-your-changes-into-focused-commits = 用 AI 將你的更改拆分為目的明確的提交
panels-explain-the-working-changes-with-ai = 用 AI 解釋工作區更改
panels-unavailable = 不可用
panels-git-default-key = Git 預設金鑰
panels-off = 關閉
panels-author = 作者 · { $author }
panels-this-amend-keeps-as-the-author = 此次修補保留 { $author } 為作者。
panels-signing = 簽名 · { $signing }
panels-effective-git-signing-configuration-for-this =
    此工作樹目前生效的 Git 簽名設定
    { $signing }
panels-reading-git-identity = 正在讀取 Git 身份…
panels-push-after-committing = 提交後推送
panels-co-authors = 共同作者：
panels-adds-a-co-authored-by-line = 為每個人新增一行 Co-authored-by（多人之間用逗號分隔）
panels-name-email = 姓名 <電子郵件>, …
panels-skip-git-hooks = 跳過 Git 掛鉤
panels-add-a-signed-off-by-trailer = 使用你的 Git 身份新增 Signed-off-by 尾註
panels-sign-off-dco = 簽署（DCO）
panels-amend-message-only = 僅修補說明
panels-staged-unstaged-stay = 提交 { $staged } 個已暫存 · 保留 { $unstaged } 個未暫存
panels-commit-includes-the-staged-changes-unstaged = 提交包含已暫存的更改。未暫存的修改和未追蹤的檔案保留在工作目錄中。
panels-scope = 範圍
panels-waiting-for-git = 正在等待 Git
panels-no-tracked-changes-for-a-patch = 沒有可產生補丁的已追蹤更改
panels-save-patch = 儲存補丁
panels-no-changes-in-this-scope = 此範圍內沒有更改
panels-stash-changes-to-files = 貯藏 { $count } 個檔案的更改
panels-resolve-conflicts-to-commit = 解決 { $count } 個衝突後才能提交
panels-commit-and-merge = 提交併合併
panels-no-changes-to-commit = 沒有要提交的更改
panels-stage-files-to-commit = 請暫存要提交的檔案
panels-type-a-message-to-commit = 請輸入提交說明
panels-amend-previous-commit = 修補上一個提交
panels-amend-previous-commit-and-push = 修補上一個提交併推送
panels-commit-changes-to-files = 提交 { $count } 個檔案的更改
panels-commit-changes-to-files-and-push = 提交 { $count } 個檔案的更改並推送
panels-wait-for-the-running-commit-to = 請等待正在進行的提交完成後再提交。
panels-resolve-and-stage-every-conflicted-file = 提交前請解決並暫存每個衝突檔案。
panels-amend-a-published-commit = 修補已發布的提交？
panels-this-commit-is-already-on-its = 此提交已在其上游分支上。修補會更改它的 ID，可能需要強制推送。
panels-amend-commit = 修補提交
panels-filter-visible-files = 篩選可見檔案
panels-retry-folder-load = 重新載入資料夾
panels-submodule-at = 子模組位於 { $commit }
panels-this-path-contains-bytes-outside-utf = 此路徑包含 UTF-8 以外的位元組，無法開啟。
panels-loading-commit = 正在載入提交…
# At the top of the commit details, before the short commit SHA.
panels-commit-label = 提交：
panels-copy-commit-sha = 複製提交 SHA
panels-close-esc = 關閉（Esc）
panels-explain-this-commit-with-ai = 用 AI 解釋此提交
panels-verified-signature = 已驗證的簽名
panels-bad-signature = 簽名無效
panels-valid-signature-unknown-trust = 簽名有效，信任未知
panels-expired-signature = 簽名已過期
panels-signature-key-expired = 簽名金鑰已過期
panels-signature-key-revoked = 簽名金鑰已吊銷
panels-signature-could-not-be-checked = 無法檢查簽名
# In the commit details, when the commit was written. $date is a formatted date and time.
panels-authored-date = 編寫於 { $date }
panels-based-on = 基於
panels-parent = 父提交
# A menu with the other parents of a merge commit.
panels-more-parents = 還有 { $count } 個
panels-compare-with-2 = 比較物件
panels-parent-2 = 父提交 { $number } · { $sha }
panels-delete-reviewed-stash = 刪除已審閱的貯藏
panels-delete-the-saved-copy-after-reviewing = 審閱檔案後刪除儲存的副本
panels-resolve-the-conflicts-first = 請先解決衝突
# How many files a commit modified.
panels-modified-count = { $count } 個已修改
# How many files a commit added.
panels-added-count = + { $count } 個已新增
# How many files a commit deleted.
panels-deleted-count = − { $count } 個已刪除
panels-files = 檔案
panels-include-unchanged-files = 包括未更改的檔案
panels-browse-every-file-in-this-commit = 瀏覽此提交中的所有檔案，包括它沒有更改的檔案
panels-loading-files-2 = 正在載入檔案...
panels-no-file-changes-to-show = 沒有可顯示的檔案更改。
panels-the-stash-or-conflict-state-changed = 貯藏或衝突狀態已變化。刪除前請重新審閱。
panels-delete-the-saved-stash-after-reviewing = 審閱重新套用的檔案後，刪除儲存的貯藏 { $sha }（{ $message }）？
panels-delete-reviewed-stash-2 = 刪除已審閱的貯藏？
panels-delete-stash = 刪除貯藏
panels-resolve-the-current-conflicts-before-deleting = 刪除儲存的貯藏前，請先解決目前衝突。
panels-compare-with-upstream = 與上游比較
panels-viewing-diff-between-a-commit-and = 正在檢視提交與進行中工作之間的差異
panels-combined-changes = 合併後的更改
panels-viewing-diff-between-2-commits = 正在檢視 2 個提交之間的差異
panels-close-comparison-esc = 關閉比較（Esc）
panels-from = 從
panels-to = 到
panels-working-directory = 工作目錄
panels-copy = 複製 { $sha }
panels-the-upstream-is-a-local-branch = 上游是一個本地分支。
panels-comparison-uses-a-snapshot-of-fetch = 比較使用的是 { $remote } 的快照。請求時的取得狀態：{ $status }
panels-swap-endpoints = 交換兩端
# How many files differ between two compared commits.
panels-files-changed = { $count } 個檔案已更改
panels-clear-selection-esc = 清除選擇（Esc）
panels-selected-commit-actions = 所選提交的操作
panels-interactive-rebase = 互動式重定基底
panels-drop-commits = 丟棄 { $count } 個提交
panels-commits-selected = 已選擇 { $count } 個提交
panels-select-consecutive-commits-to-see-their = 選擇連續的提交以檢視它們合併後的更改。

panels-commit-summary = 提交摘要
panels-description = 描述
panels-no-spelling-suggestions = 沒有拼字建議
