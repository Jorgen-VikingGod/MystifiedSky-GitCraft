# Traditional Chinese, as written in Taiwan. A message missing here shows in English. See docs/TRANSLATING.md.

commands-select-a-commit-before-creating-a = 建立標籤前請先選擇一個提交。
commands-git-signs-all-tags = Git 為所有標籤簽名
commands-git-signs-annotated-tags = Git 為附註標籤簽名
commands-git-tag-signing-is-off = Git 標籤簽名已關閉
commands-gits-default-key = Git 的預設金鑰
commands-commit-signing-on-open =
    提交 { $sha }
    { $summary }

    開啟時的簽名 · { $signing }
commands-the-local-branch-is-no-longer = 本地分支 { $name } 已不可用。
commands-has-no-upstream-branch-configured = { $name } 沒有設定上游分支。
commands-the-upstream-is-missing-locally-fetch = 本地缺少上游 { $upstream }。請取得其遠端，或更新該分支的上游。
commands-unresolved-gitlink-conflict = 未解決的 gitlink 衝突
commands-no-checkout = 未簽出
commands-checkout-has-local-changes = 簽出中有本地更改
commands-checkout-is-clean = 簽出是乾淨的
commands-checkout-status-unavailable = 無法取得簽出狀態
commands-path-configured-url-recorded-in-parent =
    路徑  { $file }
    設定的 URL  { $url }

    父儲存庫 HEAD 中記錄的  { $recorded }
    父儲存庫索引中暫存的  { $staged }
    已簽出的  { $checked_out }
    { $status }
commands-submodule-details = 子模組詳情
commands-leave-empty-to-inspect-only = 留空則僅檢視
commands-new-remote-url = 新的遠端 URL
commands-close = 關閉
commands-review-url-change = 審閱 URL 更改
commands-git-will-also-synchronize-the-remote = Git 還會同步此已註冊子模組的遠端 URL。
commands-git-will-use-the-new-url = 下次初始化此子模組時，Git 將使用新的 URL。
commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    目前
    { $url }

    新
    { $new_url }

    { $sync }
    記錄的修訂和工作檔案保持不變。
commands-review-submodule-url-change = 審閱子模組 URL 更改
commands-update-url = 更新 URL
commands-copied-to-clipboard = 已複製到剪貼簿
# $kind is what the name is for: branch or tag.
commands-name-already-exists =
    { $kind ->
        [branch] 分支 { $name } 已存在。
       *[tag] 標籤 { $name } 已存在。
    }
commands-create-branch-2 = 建立分支
commands-create-branch-here = 在此處建立分支
commands-branch-name = 分支名稱
commands-create-annotated-tag = 建立附註標籤
commands-create-tag-2 = 建立標籤
commands-reading-the-target-commit-and-tag = 正在讀取目標提交和標籤簽名設定…
commands-annotation-message = 附註說明
commands-annotation-message-optional = 附註說明（可選）
commands-tag-name = 標籤名稱
commands-enter-an-annotation-message = 請輸入附註說明。
commands-new-branch-name = 新分支名稱
commands-rename = 重新命名 { $name }
commands-rename-2 = 重新命名
commands-create-branch-from-stash = 從貯藏建立分支
commands-stash-changes-and-keep-staged = 貯藏更改並保留已暫存的內容
commands-stash-untracked-files-only-2 = 僅貯藏未追蹤的檔案
commands-stash-changes = 貯藏更改
commands-stash-title-optional = 貯藏標題（可選）
commands-set-an-upstream-branch-before-pulling = 拉取前請先設定上游分支。
commands-choose-the-remote-branch-this-local = 選擇此本地分支要從哪個遠端分支拉取。
commands-choose-upstream = 選擇上游
commands-set-an-upstream-branch = 設定上游分支？
commands-compare-with-upstream = 與上游比較
commands-reading-the-local-and-upstream-branch = 正在讀取本地分支和上游分支的頂端…
commands-fetch-a-remote-to-list-its = 取得一個遠端以列出其分支。
commands-stop-tracking = 停止追蹤
commands-remote-branch-2 = 遠端分支
commands-choose-an-upstream-for = 為 { $branch } 選擇上游。
commands-authors = 作者
commands-name-or-email-one-per-line = 姓名或電子郵件，每行一個
commands-committer-date-from-utc = 提交者日期起（UTC）
commands-committer-date-through-utc = 提交者日期止（UTC）
commands-file-or-folder-path = 檔案或資料夾路徑
commands-changes-containing = 包含以下內容的更改
commands-added-or-removed-lines-matching-a = 新增或刪除的行符合正規表示式
commands-added-or-removed-text = 新增或刪除的文字
commands-content-search = 內容搜尋
commands-filter-commit-history = 篩選提交歷史
commands-search-the-selected-branches-across-their = 在所選分支的完整歷史中搜尋。每行輸入一位作者，符合其中任意一位即可。
commands-save-filter = 儲存篩選…
commands-enter-at-least-one-history-filter = 儲存前請至少輸入一個歷史篩選條件。
commands-saved-filters = 已儲存的篩選…
commands-apply-filters = 套用篩選
commands-filter-name = 篩選名稱
commands-save-and-apply = 儲存並套用
commands-save-history-filter = 儲存歷史篩選
commands-enter-a-filter-name-of-1 = 請輸入 1 到 80 個字元的篩選名稱。
commands-that-name-already-exists-choose-another = 該名稱已存在。請換一個名稱，或刪除已儲存的篩選。
commands-saved-filter = 已儲存的篩選
commands-filters-are-saved-for-this-repository = 篩選會為此儲存庫儲存。
commands-saved-history-filters = 已儲存的歷史篩選
commands-delete-saved-filter = 刪除已儲存的篩選
commands-apply-filter = 套用篩選
commands-remote-details = 遠端詳情 · { $name }
commands-reading-remote-destinations = 正在讀取遠端目標…
commands-fetch = 取得
commands-tracking-branches = 追蹤分支
commands-no-local-branches-track-this-remote = 沒有本地分支追蹤此遠端。
commands-current = 目前
commands-tracks = 追蹤
commands-missing-locally = 本地缺失
commands-edit-remote = 編輯遠端
commands-fetch-url = 取得 URL
commands-name = 名稱
commands-push-url = 推送 URL
commands-use-gits-configured-default = 使用 Git 設定的預設值
commands-save = 儲存
commands-enter-a-fetch-url = 請輸入取得 URL。
commands-remove = 移除 { $name }？
commands-remove-2 = 移除
commands-the-remote-and-its-remote-tracking = 將從此儲存庫中移除該遠端及其遠端追蹤分支。伺服器上的內容不會改變。
commands-create-a-new-branch-from = 從 { $start } 建立新分支
commands-create-this-as-a-new-branch = 從目前簽出的提交建立為新分支
commands-folder-for-the-worktree = 工作樹的資料夾
commands-branch = 分支
commands-existing-branch-or-a-new-branch = 現有分支或新分支名稱
commands-a-worktree-is-a-second-working = 工作樹是同一儲存庫的第二個工作目錄，簽出它自己的分支。
commands-create-worktree = 建立工作樹
commands-checking-the-folder-and-branch = 正在檢查資料夾和分支…
commands-worktree-already-exists = 工作樹已存在
commands-edit-details = 編輯詳情
commands-open-worktree = 開啟工作樹
commands-lock = 鎖定
commands-lock-worktree = 鎖定工作樹
commands-message-optional = 說明（可選）：
commands-checking-the-folder-and-its-git = 正在檢查資料夾及其 Git 狀態…
commands-review-worktree-removal = 審閱工作樹移除
commands-could-not-check-worktree = 無法檢查工作樹
commands-this-worktree-is-locked-unlock-it =
    此工作樹已鎖定。移除前請先從「工作樹」選單中解鎖。

    { $path }
commands-worktree-is-locked = 工作樹已鎖定
commands-the-worktree-folder-is-missing-only =
    工作樹資料夾不存在。只會移除它過時的註冊資訊。

    { $path }
commands-the-git-link-is-missing-the =
    缺少 Git 連結。資料夾及其檔案將被保留。

    { $path }
commands-unresolved-conflicts = { " " }· 未解決的衝突
commands-staged-unstaged-untracked-deleting-these-changes =
    已暫存 { $staged } · 未暫存 { $unstaged } · 未追蹤 { $untracked }{ $conflicts }

    刪除這些更改需要另外確認「強制移除」。
commands-no-staged-unstaged-or-untracked-changes = 沒有已暫存、未暫存或未追蹤的更改。資料夾及其檔案（包括被忽略的檔案）將被刪除。
commands-remove-registration = 移除註冊
commands-remove-worktree = 移除工作樹
commands-remove-worktree-2 = 移除工作樹？
commands-the-branch-will-be-kept =
    { $intro }

    分支將被保留。
commands-also-delete-the-branch = 同時刪除分支 { $branch }
commands-also-delete-from-the-remote = 同時從遠端刪除 { $upstream }
commands-save-or-discard-open-editor-changes = 移除前請儲存或放棄工作樹中編輯器裡未儲存的更改。
commands-local-branch-will-also-be-deleted =
    { "" }

    本地分支 { $branch } 也將被刪除。
commands-remote-branch-will-also-be-deleted = { " " }遠端分支 { $remote_branch } 也將被刪除。
commands-this-worktree-has-local-changes-force =
    此工作樹有本地更改。強制移除會永久刪除以下位置的資料夾及所有檔案：

    { $path }

    此資料夾中已暫存的更改、未暫存的更改、未追蹤的檔案和被忽略的檔案都將丟失。繼續前請提交或備份你想保留的內容。{ $branches }
commands-force-remove = 強制移除
commands-force-remove-worktree = 強制移除工作樹？
commands-path = 路徑
commands-remote-url = 遠端 URL
commands-reading-revisions-and-working-tree = 正在讀取修訂和工作樹…
commands-initialize-gitflow = 初始化 Gitflow
commands-update-gitflow-config = 更新 Gitflow 設定
commands-main-master = 主分支（main/master）
commands-develop = 開發分支（develop）
commands-feature-prefix = 功能分支字首
commands-release-prefix = 發布分支字首
commands-hotfix-prefix = 熱修復分支字首
commands-version-tag-prefix = 版本標籤字首
commands-changing-these-prefixes-will-cause-any = 更改這些字首後，Gitflow 會忽略字首不同的現有分支。
# $kind is the Gitflow branch type: feature, release or hotfix.
commands-gitflow-name =
    { $kind ->
        [feature] 功能名稱
        [release] 發布版本
       *[hotfix] 熱修復版本
    }
# $kind is the Gitflow branch type: feature, release or hotfix.
commands-gitflow-start =
    { $kind ->
        [feature] 開始功能
        [release] 開始發布
       *[hotfix] 開始熱修復
    }
# $kind is the Gitflow branch type: feature, release or hotfix.
commands-gitflow-finish-named =
    { $kind ->
        [feature] 完成功能 · { $name }
        [release] 完成發布 · { $name }
       *[hotfix] 完成熱修復 · { $name }
    }
commands-delete-branch = 刪除分支
commands-tag-message = 標籤說明
commands-tag-message-2 = 標籤說明
commands-review-finish = 審閱完成操作
commands-gitflow-finish-unavailable = 無法完成 Gitflow
commands-review-gitflow-finish = 審閱 Gitflow 完成操作 · { $name }
commands-source =
    來源 · { $branch }
    { $sha }
commands-previously-merged-into =
    { "" }

    之前已合併到 { $branch }
commands-merge-into =
    { "" }

    合併到 { $branch }
    { $sha }
# $kind is the Gitflow branch type: feature, release or hotfix.
commands-gitflow-finish =
    { $kind ->
        [feature] 完成功能
        [release] 完成發布
       *[hotfix] 完成熱修復
    }
commands-reuse-tag-at =
    { "" }
    複用位於 { $existing } 的標籤 { $tag }
commands-create-annotated-tag-on-the-merge =
    { "" }
    在合併結果上建立附註標籤 { $tag }。
commands-delete-the-source-branch-after-the =
    { "" }

    合併成功後刪除來源分支。
commands-keep-the-source-branch =
    { "" }

    保留來源分支。
commands-optimize-local-git-data-rebuild-the = 最佳化本地 Git 資料、重建提交圖，或清理過時的遠端追蹤分支。
commands-run-garbage-collection = 執行垃圾回收
commands-run-git-garbage-collection = 執行 Git 垃圾回收？
commands-git-may-remove-unreachable-objects-according = Git 可能會按設定的過期時間刪除不可達的物件。命名分支、標籤和貯藏項目仍然可用。
commands-run-maintenance = 執行維護
commands-write-commit-graph = 寫入提交圖
commands-fetch-and-prune-remotes = 取得並修剪遠端
commands-add-a-remote-before-fetching-history = 取得歷史前請先新增遠端。
commands-fetch-500-more-commits = 再取得 500 個提交
commands-fetch-all-history = 取得全部歷史
commands-download-filtered-objects = 下載被過濾的物件
commands-this-repository-already-has-complete-history = 此儲存庫已有完整歷史。
commands-choose-how-much-to-download-full = 選擇要下載多少。完整歷史或被過濾的物件可能很大。
commands-no-discarded-changes-to-recover = 沒有可恢復的已放棄更改。
commands-backup = 備份
commands-recover-discarded-changes = 恢復已放棄的更改
commands-restores-the-files-and-staging-from = 從此備份恢復檔案和暫存狀態。如果與目前更改重疊，Git 可能會拒絕恢復或報告衝突。
commands-restore = 恢復
commands-after = 之後
commands-before = 之前
commands-compare = 比較
commands-compare-two-versions-of-a-series = 比較一系列提交的兩個版本，例如重定基底前後。
commands-no-commits-to-compare = 沒有可比較的提交。
commands-compare-commit-ranges-2 = 比較提交範圍：{ $before } → { $after }
commands-search-the-last-200-entries = 搜尋最近 200 條記錄
commands-pattern-for-example-psd-or-assets = 模式（例如 *.psd 或 assets/**）
commands-track = 追蹤
commands-track-with-git-lfs = 用 Git LFS 追蹤
commands-checking-the-local-cache = 正在檢查本地快取...
commands-git-lfs-cache = Git LFS 快取
commands-git-lfs-found-no-cached-objects = Git LFS 沒有找到可清理的快取物件。
commands-git-lfs-found-cached-totaling-older =
    { $path }

    Git LFS 找到 { $count } 個快取物件，共 { $size }。較早的修訂可能需要重新下載這些檔案。
commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } 沒有可用於驗證這些備份的 Git LFS 批次端點。你可以在這裡檢視快取。
commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    清理快取前，Git LFS 會檢查每個候選物件是否都已備份到 { $remote }。如果驗證失敗，清理會停止。
commands-review-git-lfs-cache-cleanup-2 = 審閱 Git LFS 快取清理
commands-verify-and-prune = 驗證並清理
commands-more-actions = 更多操作
commands-reset-to-this-commit = 將 { $branch } 重設到此提交
commands-soft-keep-all-changes = Soft - 保留所有更改
commands-mixed-keep-working-copy-but-reset = Mixed - 保留工作副本，但重設索引
commands-hard-discard-all-changes = Hard - 放棄所有更改
commands-reset-to-this-commit-2 = 將 { $branch } 重設到此提交？
commands-hard-reset-throws-away-all-uncommitted = 硬重設會丟棄所有未提交的更改。「復原」可以把分支移回原處，但無法恢復已丟棄的工作。
commands-reset-hard = 硬重設
commands-fast-forward-to = 將 { $branch } 快轉到 { $to }
commands-merge-into-2 = 將 { $branch } 合併到 { $into }
commands-rebase-onto = 將 { $branch } 重定基底到 { $onto }
commands-push-2 = 推送 { $branch }
commands-move-to-without-a-merge-commit = 將 { $branch } 移到 { $to }，不建立合併提交。
commands-merge-into-git-fast-forwards-when = 將 { $branch } 合併到 { $into }。可以快轉時 Git 會快轉。
commands-replay-s-commits-on-top-of = 在 { $onto } 之上重放 { $branch } 的提交。
commands-send-to-its-configured-push-destination = 將 { $branch } 傳送到其設定的推送目標。
commands-runs-in = { " " }在 { $worktree } 中執行。
commands-checks-out-in-this-worktree = { " " }在此工作樹中簽出 { $branch }。
commands-updates-the-current-worktree = { " " }更新目前工作樹。
commands-one-of-the-selected-refs-is = 所選引用中有一個已不可用。
commands-one-of-the-selected-branches-changed = 所選分支中有一個已更改。請檢視目前分支後重試。
commands-check-out-or-first-to-merge = 請先簽出 { $target } 或 { $source }，再合併或重定基底它們。
commands-start-a-pull-request-from-into = 發起從 { $source } 到 { $into } 的拉取請求
commands-open-the-pull-request-form-with = 開啟拉取請求表單，並選中這些分支。
commands-branch-actions-2 = 分支操作…
commands-checkout-2 = 簽出 { $name }
commands-open-worktree-for = 開啟 { $name } 的工作樹
commands-squash-merge-into = 將 { $branch } 壓縮合併到 { $into }
commands-interactive-rebase-onto = 將 { $branch } 互動式重定基底到 { $onto }
commands-push-3 = 推送 { $name }
commands-compare-with-upstream-2 = 與上游比較 · { $upstream }
commands-pull-fast-forward-only = 拉取 { $name }（僅快轉）
commands-start-a-pull-request-from = 從 { $name } 發起拉取請求
commands-the-hosting-service = 託管服務
commands-view-pull-request-on = 在 { $host } 上檢視拉取請求 #{ $number }
commands-copy-link-for-pull-request = 複製拉取請求 #{ $number } 的連結
commands-explain-branch-changes-preview = 解釋分支更改（預覽）
commands-set-upstream-now-deleted = 設定上游（目前為 { $upstream }，已刪除）
commands-set-upstream-now = 設定上游（目前為 { $upstream }）
commands-create-worktree-from = 從 { $name } 建立工作樹
commands-rename-commit = 重新命名提交
commands-create-tag-here = 在此處建立標籤
commands-remove-worktree-and-delete = 移除工作樹並刪除 { $name }…
commands-delete = 刪除 { $name }
commands-delete-2 = 刪除 { $n }？
commands-delete-3 = 刪除
commands-the-branch-label-is-removed-you = 分支標籤將被移除。你可以用「復原」撤回此操作。
commands-delete-and = 刪除 { $branch } 和 { $upstream }…
commands-delete-and-2 = 刪除 { $branch } 和 { $upstream }？
commands-the-local-branch-is-removed-undo = 本地分支將被移除（「復原」可以恢復），{ $upstream } 將從遠端伺服器上刪除，對所有人生效。
commands-delete-both = 全部刪除
commands-delete-from-the-remote = 從遠端刪除 { $branch }？
commands-this-removes-the-branch-on-the = 這會從遠端伺服器上刪除該分支，對所有人生效。
commands-hide-in-the-graph = 在圖中隱藏
commands-show-in-the-graph = 在圖中顯示
commands-solo = 單獨顯示
commands-stop-soloing-this-branch = 停止單獨顯示此分支
commands-pin-to-left = 固定到左側
commands-unpin-from-left = 從左側取消固定
commands-stop-soloing-all-branches = 停止單獨顯示所有分支
commands-copy-branch-name = 複製分支名稱
commands-copy-commit-sha = 複製提交 SHA
commands-copy-link-to-branch = 複製分支連結
commands-checkout-the-commit-at = 簽出 { $name } 所在的提交
commands-stop-solo = 停止單獨顯示
commands-show-annotation = 顯示附註
commands-this-tag-has-no-annotation = 此標籤沒有附註。
commands-push-to-remote = 將 { $name } 推送到遠端
commands-delete-from-remote = 從遠端刪除 { $name }
commands-delete-from = 從 { $remote } 刪除 { $tag }？
commands-delete-remote-tag = 刪除遠端標籤
commands-this-deletes-the-tag-on-the = 這會從遠端刪除該標籤，對所有人生效。你的本地標籤會保留。
commands-delete-locally = 在本地刪除 { $name }
commands-copy-tag-name = 複製標籤名稱
commands-copy-link-to-this-tag = 複製此標籤的連結
commands-cherry-pick-commit = 揀選提交
commands-revert-commit = 還原提交
commands-relative-to-parent = 相對於父提交 { $number }：{ $sha }{ $summary }
commands-relative-to-parent-2 = { $action }（相對於父提交 { $number }）？
commands-cherry-pick-merge-against-parent = 套用該合併相對於父提交 { $number }（{ $parent }）的更改。
commands-revert-merge-against-parent = 復原該合併相對於父提交 { $number }（{ $parent }）的更改。
commands-cherry-pick = 揀選
commands-revert = 還原
commands-bisect = 二分搜尋
commands-mark-this-commit-good = 將此提交標記為好
commands-mark-this-commit-bad = 將此提交標記為壞
commands-skip-this-commit = 跳過此提交
commands-start-bisect-here-bad = 從此處開始二分搜尋（壞）
commands-known-good-commit-branch-or-tag = 已知良好的提交、分支或標籤
commands-start-bisect = 開始二分搜尋
commands-squash-commits = 壓縮 { $count } 個提交
commands-cherry-pick-commits = 揀選 { $count } 個提交
commands-checkout-branch = 簽出分支
commands-checkout-this-commit-detached-head = 簽出此提交（分離頭指標）
commands-this-commit = 此提交
commands-create-worktree-from-2 = 從以下位置建立工作樹
commands-create-annotated-tag-here = 在此處建立附註標籤
commands-copy-commit-message = 複製提交說明
commands-copy-link-to-this-commit = 複製此提交的連結
commands-create-fixup-commit-for-this-commit = 為此提交建立修正提交
commands-commit-the-currently-staged-changes-as = 將目前已暫存的更改提交為「{ $summary }」的修正提交？
commands-create-fixup = 建立修正
commands-create-fixup-commit = 建立修正提交
commands-rebase-onto-this-commit = 將 { $branch } 重定基底到此提交
commands-edit-commit-history = 編輯提交歷史
commands-create-patch-from-commit = 從提交建立補丁
commands-share-a-private-patch = 分享私有補丁
commands-push-and-start-a-pull-request = 推送 { $branch } 併發起拉取請求
commands-compare-commit-against-working-directory = 將提交與工作目錄比較
commands-copy-branch-name-2 = 複製分支名稱：{ $name }
commands-pin-to-left-2 = 固定到左側：{ $name }
commands-unpin-from-left-2 = 從左側取消固定 { $name }
commands-solo-2 = 單獨顯示：{ $name }
commands-select-a-commit-on-the-checked = 選擇目前簽出分支上的提交
commands-interactive-rebase-children-of = 互動式重定基底 { $sha } 的 { $count } 個子提交
commands-interactive-rebase-from-here = 從此處互動式重定基底 { $branch }
commands-recompose-commits-with-ai = 用 AI 從此處重新組合 { $count } 個提交
commands-squash-into-the-commit-below = 壓縮到下方的提交
commands-drop-commit = 丟棄提交
commands-move-commit-up = 上移提交
commands-move-commit-down = 下移提交
commands-apply-stash = 套用貯藏
commands-create-branch-from-stash-2 = 從貯藏建立分支…
commands-edit-stash-message = 編輯貯藏說明
commands-stash-message = 貯藏說明
commands-delete-stash = 刪除貯藏
commands-delete-this-stash = 刪除此貯藏？
commands-copy-stash-sha = 複製貯藏 SHA
commands-apply-stashed-file = 套用貯藏的檔案
commands-restore-file-from-this-commit = 從此提交恢復檔案
commands-replace-in-the-working-folder-with = 用 { $sha } 中的版本替換工作目錄中的 { $file }？它目前的更改會儲存為備份，你可以從「操作」中恢復。
commands-restore-this-file = 恢復此檔案？
commands-unstage = 取消暫存
commands-stage = 暫存
commands-stash-file = 貯藏檔案
commands-discard-changes = 放棄更改
commands-discard-unstaged-changes-to-the-rename = 放棄對 { $file } 的未暫存更改？重新命名仍保持暫存。你可以復原此操作。
commands-discard-all-changes-to-you-can = 放棄對 { $file } 的所有更改？你可以復原此操作。
commands-discard = 放棄
commands-discard-changes-2 = 放棄更改？
commands-ignore-this-file = 忽略此檔案
commands-ignore-all-files-in = 忽略「{ $folder }」中的所有檔案
commands-ignore-all-files-with-extension = 忽略所有副檔名為 { $extension } 的檔案
commands-ignore = 忽略
commands-ignore-and-stop-tracking = 忽略並停止追蹤
commands-track-files-with-git-lfs = 用 Git LFS 追蹤 { $extension } 檔案
commands-create-patch-from-file-changes = 從檔案更改建立補丁
commands-delete-file = 刪除檔案
commands-delete-file-2 = 刪除檔案
commands-delete-this-file = 刪除此檔案？
commands-permanently-delete-from-the-working-directory = 從工作目錄中永久刪除 { $file }？未暫存或未追蹤的內容將丟失。已暫存的更改會保留。
commands-lock-file = 鎖定檔案
commands-unlock-file = 解鎖檔案
commands-track-this-extension-and-require-a = 追蹤此副檔名並要求鎖定
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = 在外部差異工具中開啟
commands-open-in-external-merge-tool = 在外部合併工具中開啟
commands-copy-file-path = 複製檔案路徑
commands-stage-files =
    { $count ->
       *[other] 暫存 { $count } 個檔案
    }
commands-unstage-files =
    { $count ->
       *[other] 取消暫存 { $count } 個檔案
    }
commands-stash-files =
    { $count ->
       *[other] 貯藏 { $count } 個檔案
    }
commands-discard-changes-to-files =
    { $count ->
       *[other] 放棄 { $count } 個檔案的變更
    }
commands-discard-all-changes-to-files =
    { $count ->
       *[other] 要放棄 { $count } 個檔案的所有變更嗎？此操作可以復原。
    }
commands-delete-files =
    { $count ->
       *[other] 刪除 { $count } 個檔案
    }
commands-delete-these-files = 要刪除這些檔案嗎？
commands-permanently-delete-files =
    { $count ->
       *[other] 要從工作目錄中永久刪除 { $count } 個檔案嗎？
    }
commands-delete-files-2 = 刪除檔案
commands-copy-file-paths = 複製檔案路徑
commands-copy-file-contents-to-clipboard = 將檔案內容複製到剪貼簿
commands-open-in = 在 { $editor } 中開啟
commands-open-file-in-default-program = 用預設程式開啟檔案
commands-file-history-2 = 檔案歷史
commands-containing-folder-history = 所在資料夾的歷史
commands-repo-actions = 儲存庫操作
commands-navigation = 瀏覽
commands-command-palette = 命令面板
commands-ui = 介面
commands-fetch-all = 全部取得
commands-pull = 拉取
commands-push = 推送
commands-create-branch = 建立分支
commands-checkout = 簽出
commands-switch-branch = 切換分支
commands-branch-actions = 分支操作
commands-merge-rebase-fast-forward-compare-branches = 合併 重定基底 快轉 比較 分支 拖放
commands-create-tag = 建立標籤
commands-stash = 貯藏
commands-stash-and-keep-staged-changes = 貯藏並保留已暫存的更改
commands-stash-untracked-files-only = 僅貯藏未追蹤的檔案
commands-pop-stash = 彈出貯藏
commands-stage-all-changes = 暫存所有更改
commands-unstage-all-changes = 取消暫存所有更改
commands-discard-all-changes = 放棄所有更改
commands-reset-hard-all = 硬重設 全部
commands-undo = 復原
commands-redo = 重做
commands-focus-commit-message = 聚焦提交說明
commands-view-working-directory-changes-wip = 檢視 工作目錄 更改 WIP
commands-search-commits = 搜尋提交
commands-review-commit-ai-context = 審閱提交的 AI 上下文
commands-file-history = 檔案歷史
commands-history = 歷史
commands-blame = 追溯
commands-open-repo-in-vs-code = 在 VS Code 中開啟儲存庫
commands-command-line-console = 命令列 主控台
commands-open-external-terminal = 開啟外部終端機
commands-folder-explorer-finder = 資料夾 檔案總管 Finder
commands-open-in-file-manager = 在檔案管理器中開啟
commands-open-in-external-diff-merge-tool = 在外部差異/合併工具中開啟
commands-configure-gitflow = 設定 Gitflow
commands-configure-lfs = 設定 LFS
commands-initialize-lfs-on-this-repo = 在此儲存庫中初始化 LFS
commands-prune-lfs-storage = 清理 LFS 儲存
commands-review-git-lfs-cache-cleanup = 審閱 Git LFS 快取清理
commands-configure-commit-signing = 設定提交簽名
commands-gpg-ssh-accounts-identity = GPG SSH 帳戶 身份
commands-add-remote = 新增遠端
commands-set-upstream = 設定上游
commands-add-a-new-worktree = 新增新工作樹
commands-add-submodule = 新增子模組
commands-compare-commit-ranges = 比較提交範圍
commands-repository-maintenance = 儲存庫維護
commands-go-to-head = 轉到 HEAD
commands-go-to-line = 轉到行
commands-next-change = 下一處更改
commands-previous-change = 上一處更改
commands-fetch-more-repository-history = 取得更多儲存庫歷史
commands-recover-commits-from-reflog = 從引用記錄恢復提交
commands-clean-up-local-branches = 清理本地分支
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello 連線
commands-integrations = 整合
commands-sparse-checkout = 稀疏簽出
commands-new-tab = 新建分頁
commands-close-tab = 關閉分頁
commands-reopen-closed-tab = 重新開啟關閉的分頁
commands-open-tabs-list = 開啟分頁列表
commands-jump-to-the-next-open-tab = 跳到下一個開啟的分頁
commands-jump-to-the-previous-open-tab = 跳到上一個開啟的分頁
commands-move-tab-left = 分頁左移
commands-reorder-rearrange = 重新排序 排列
commands-move-tab-right = 分頁右移
commands-select-tab-1 = 選擇分頁 1
commands-select-tab-2 = 選擇分頁 2
commands-select-tab-3 = 選擇分頁 3
commands-select-tab-4 = 選擇分頁 4
commands-select-tab-5 = 選擇分頁 5
commands-select-tab-6 = 選擇分頁 6
commands-select-tab-7 = 選擇分頁 7
commands-select-tab-8 = 選擇分頁 8
commands-select-tab-9 = 選擇分頁 9
commands-open-repo = 開啟儲存庫
commands-search-for-a-repository-to-open = 搜尋要開啟的儲存庫
commands-clone-repo = 複製儲存庫
commands-init-repo = 初始化儲存庫
commands-initialize-create = 初始化 建立
commands-open-workspaces = 開啟工作區
commands-manage-workspaces = 管理工作區
commands-workspace-group-repositories-create-delete-expor = 工作區 分組 儲存庫 建立 刪除 匯出
commands-open-repo-management = 開啟儲存庫管理
commands-repositories-favorites-recent-fetch-all-pull = 儲存庫 收藏 最近 全部取得 全部拉取
commands-open-favorite-repo-1 = 開啟收藏的儲存庫 1
commands-open-favorite-repo-2 = 開啟收藏的儲存庫 2
commands-open-favorite-repo-3 = 開啟收藏的儲存庫 3
commands-open-favorite-repo-4 = 開啟收藏的儲存庫 4
commands-open-favorite-repo-5 = 開啟收藏的儲存庫 5
commands-open-favorite-repo-6 = 開啟收藏的儲存庫 6
commands-open-favorite-repo-7 = 開啟收藏的儲存庫 7
commands-open-favorite-repo-8 = 開啟收藏的儲存庫 8
commands-open-favorite-repo-9 = 開啟收藏的儲存庫 9
commands-toggle-command-palette = 切換命令面板
commands-toggle-left-panel = 切換左側面板
commands-toggle-commit-details-panel = 切換提交詳情面板
commands-in-app-terminal-command-line-console = 內建終端機 命令列 主控台
commands-toggle-terminal-panel = 切換終端機面板
commands-new-terminal-tab = 新建終端機分頁
commands-close-terminal-tab = 關閉終端機分頁
commands-next-terminal-tab = 下一個終端機分頁
commands-previous-terminal-tab = 上一個終端機分頁
commands-select-terminal-tab-1 = 選擇終端機分頁 1
commands-select-terminal-tab-2 = 選擇終端機分頁 2
commands-select-terminal-tab-3 = 選擇終端機分頁 3
commands-select-terminal-tab-4 = 選擇終端機分頁 4
commands-select-terminal-tab-5 = 選擇終端機分頁 5
commands-select-terminal-tab-6 = 選擇終端機分頁 6
commands-select-terminal-tab-7 = 選擇終端機分頁 7
commands-select-terminal-tab-8 = 選擇終端機分頁 8
commands-select-terminal-tab-9 = 選擇終端機分頁 9
commands-increase-zoom = 放大
commands-decrease-zoom = 縮小
commands-reset-zoom = 重設縮放
commands-toggle-toolbar-labels = 切換工具列標籤
commands-toggle-menus-in-title-bar = 切換標題列中的選單
commands-switch-theme = 切換主題
commands-switch-to-profile = 切換到個人資料
commands-keyboard-shortcuts = 鍵盤快速鍵
commands-preferences-options = 偏好設定 選項
commands-settings = 設定
commands-activity-log = 活動記錄
commands-logs = 記錄
commands-filter-the-left-panel = 篩選左側面板
commands-toggle-full-screen = 切換全屏
commands-global = 全域
commands-repository = 儲存庫
commands-terminal = 終端機
commands-open-a-repository-first = 請先開啟一個儲存庫
commands-open-a-files-changes-first = 請先開啟一個檔案的更改
commands-external-comparison-of-saved-commits-ranges = 無法對已儲存的提交、範圍和貯藏進行外部比較。請對此選擇使用應用程式內的差異檢視。
commands-there-is-no-favorite-repository = 沒有第 { $number } 個收藏的儲存庫。
commands-editor-ide = { $group } 編輯器 IDE
commands-open-repo-in = 在 { $name } 中開啟儲存庫
commands-local-branch = 本地分支
commands-remote-branch = 遠端分支
commands-tag = 標籤
commands-current-choice = 目前
commands-workspace = 工作區
commands-workspace-repositories = { $count } 個儲存庫
commands-local = 本地
commands-remote = 遠端
commands-branches = 分支
commands-tags = 標籤
commands-files = 檔案
commands-search-for-commands-and-actions-e = 搜尋命令和操作（例如：開啟儲存庫）
commands-search-for-a-branch-to-checkout = 搜尋要簽出的分支
commands-choose-the-source-branch = 選擇來源分支
commands-choose-the-target-branch-or-tag = 選擇目標分支或標籤
commands-search-for-a-file-to-view = 搜尋檔案以檢視其歷史 / 追溯
commands-search-for-a-file-to-view-2 = 搜尋檔案以檢視誰改了什麼（即追溯）
commands-search-for-a-theme-to-switch = 搜尋要切換的主題
commands-search-for-a-profile-to-switch = 搜尋要切換的個人資料
commands-search-for-a-workspace-to-open = 搜尋要開啟的工作區
commands-loading-files = 正在載入檔案…
commands-no-matches = 沒有符合項
commands-filter-shortcuts-f = 篩選快速鍵（{ $menu } + F）
commands-preview-default-for = 預覽 { $command } 的預設值
commands-reset = 重設
commands-press-keys = 請按鍵…
commands-click-then-press-the-new-keys = 點選後按下新的按鍵（Esc 取消，Backspace 刪除）
commands-same-scope-conflict = 同一範圍內衝突
commands-context-overlap = 上下文重疊
commands-available-throughout-gitcraft-including-its-text = 在 GitCraft 的任何位置可用，包括其文字框。
commands-available-throughout-gitcraft-when-a-text = 在 GitCraft 的任何位置可用，文字框有焦點時除外。
commands-requires-an-open-repository-editor-shortcuts = 需要開啟一個儲存庫。當編輯器所在面板處理該按鍵時，編輯器快速鍵優先。
commands-controls-the-built-in-terminal-for = 控制目前儲存庫的內建終端機。
commands-also-assigned-to =
    { $scope }
    { $hint }

    同時分配給
    { $others }
commands-no-shortcut = 無快速鍵
commands-default = 預設 · { $shortcut }
commands-restore-default = 恢復預設
commands-cancel = 取消
commands-default-also-assigned-to = 預設值也分配給了 { $overlaps }
commands-built-in = 內建
commands-select-a-graph-row = 選擇圖中的一行
commands-stage-or-unstage-the-file-in = 在差異中暫存或取消暫存檔案
commands-save-file-edits = 儲存檔案編輯
commands-custom-shortcuts-need-ctrl-alt-or = 自訂快速鍵需要包含 Ctrl、Alt 或平臺修飾鍵（或 F 鍵）。
# Keys in the keyboard shortcuts list; translate only "or".
commands-arrow-keys-or-j-k = ↑ / ↓ 或 J / K
# The Home and End keys, named as the keyboard labels them.
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = 選擇圖中已載入的第一行或最後一行
commands-clear-the-graph-selection-or-close = 清除圖中的選擇或關閉目前檢視
commands-commit-from-the-summary-or-description = 從摘要或描述中提交
commands-discard-review-details =
    { $prompt }

    { $items }
commands-discard-inverse-preview =
    將套用至 { $file } 的變更（+ 表示還原一行，- 表示刪除一行）

    { $changes }
commands-discard-preview-limited = 預覽已截短。操作會套用至整個選取範圍。
commands-select-the-line-in-the-file-editor = 在檔案編輯器中選取目前行，再按一次選取下一行
commands-insert-a-line-below-or-above-in-the = 在檔案編輯器中於下方或上方插入一行
commands-indent-or-outdent-lines-in-the-file = 在檔案編輯器中增加或減少行縮排
commands-expand-or-shrink-the-selection-in-the = 在檔案編輯器中擴大或縮小選取範圍
commands-discard-inverse-with-mode =
    捨棄 { $file } 中的這些行也會復原以下檔案模式變更。
    { $mode }

    要還原 (+) 或刪除 (-) 的行
    { $changes }
