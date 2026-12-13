# Traditional Chinese, as written in Taiwan. A message missing here shows in English. See docs/TRANSLATING.md.

diff-unstaged = 未暫存
diff-staged = 已暫存
diff-working-folder = 工作目錄
diff-copy-previous-path = 複製原路徑
diff-previous-path = 原路徑
diff-copy-current-path = 複製目前路徑
diff-current-path = 目前路徑
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB
diff-size-bytes = { $count } 位元組
diff-cached-locally = 已在本地快取
diff-download-required = 需要下載
diff-git-lfs-status-unavailable = Git LFS 狀態不可用
diff-git-lfs-object = Git LFS 物件
diff-object = 物件 { $oid }
diff-object-2 = 物件 { $old } → { $oid }
diff-install-or-enable-git-lfs-to = 請安裝或啟用 Git LFS 以恢復儲存的物件。
diff-the-working-file-contains-a-pointer = 工作檔案中是一個指標。請先下載物件再恢復檔案。
diff-gitcraft-could-not-verify-this-pointer = GitCraft 無法將此指標與已暫存和已提交的檔案進行核對。請檢查這些版本以及 Git LFS 擴充功能。
diff-restore-the-working-file-to-replace = 恢復工作檔案，用快取的內容替換其中的指標。
diff-download-this-revisions-object-to-the = 將此版本的物件下載到本地快取。
diff-the-object-is-available-in-the = 此版本的物件已在快取中。
diff-download-object = 下載物件
diff-restore-working-file = 恢復工作檔案
diff-reveal-working-file = 顯示工作檔案位置
diff-file-exceeds-the-preview-limit = 檔案超出了 { $limit } 的預覽上限
diff-binary-file = 二進位檔案
diff-after = 之後
diff-before = 之前
diff-load-preview-up-to-20-mib = 載入預覽（最多 20 MiB）
diff-the-file-no-longer-matches-the = 檔案已與編碼預覽不一致。儲存前請重新審閱格式。
diff-encoding = 編碼
diff-keep-current-encoding = 保持目前編碼
diff-utf-8-with-bom = UTF-8（帶 BOM）
diff-line-endings = 換行字元
diff-keep-normal-save-behavior = 保持一般儲存方式
diff-convert-all-to-lf = 全部轉換為 LF
diff-convert-all-to-crlf = 全部轉換為 CRLF
# $old and $new are crlf, lf or mixed: the line breaks before and after.
diff-only-the-line-endings-changed =
    僅換行字元有所變更，從 { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF 與 LF 混合
    } 變為 { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF 與 LF 混合
    }。所有行皆顯示為未變更。
diff-preview = 預覽
diff-review-file-format = 審閱檔案格式
diff-file-format-preview-unavailable = 檔案格式預覽不可用
# $editor_endings is LF or CRLF; the lines values describe line endings.
diff-file-format-summary =
    { $file }

    儲存庫解碼器 · { $decoder }
    編輯器新行 · { $editor_endings }

    磁碟上
    { $original_encoding } · { $original_lines } · { $original_bytes } 位元組

    儲存後
    { $output_encoding } · { $output_lines } · { $output_bytes } 位元組
diff-preview-file-format = 預覽檔案格式
diff-save-reviewed-format = 按審閱的格式儲存
diff-the-editor-changed-review-the-file = 編輯器內容已更改。請重新審閱檔案格式。
diff-saved = 已儲存 { $name }
diff-save-this-file-as-utf-8 = 將此檔案儲存為 UTF-8？
diff-the-current-encoding-cannot-represent-every = 目前編碼無法表示所有字元。原檔案沒有改動。要將此檔案轉換為帶位元組順序標記的 UTF-8 以保留你的文字嗎？
diff-save-as-utf-8 = 儲存為 UTF-8
diff-some-bytes-could-not-be-decoded = 有些位元組無法解碼。編輯前請選擇正確的儲存庫編碼。
diff-back-to-commit-details-esc = 返回提交詳情（Esc）
diff-back-to-comparison-esc = 返回比較（Esc）
diff-back-to-working-changes-esc = 返回工作區更改（Esc）
diff-unstage-file = 取消暫存檔案
diff-stage-file = 暫存檔案
diff-binary = 二進位
diff-previous-change = 上一處更改
diff-next-change = 下一處更改
diff-previous-change-shortcut = 上一處更改（{ $shortcut }）
diff-next-change-shortcut = 下一處更改（{ $shortcut }）
diff-diff-view = 差異檢視
diff-file-view = 檔案檢視
diff-hunk-view = 程式碼區塊檢視
diff-inline-view = 內嵌檢視
diff-split-view = 分欄檢視
diff-diff-display-settings = 差異顯示設定
diff-display = 顯示
diff-word-wrap = 自動換行
diff-moved-to-line = 已移至第 { $line } 行
diff-moved-from-line = 從第 { $line } 行移來
diff-collapse-unchanged-lines = 摺疊未變更的行
diff-show-hidden-unchanged-lines = 顯示 { $count } 行未變更的內容
diff-diff-options = 差異選項
diff-whitespace = 空白
diff-show-all-whitespace-changes = 顯示所有空白變更
diff-ignore-whitespace-at-line-ends = 忽略行尾空白
diff-ignore-changes-in-indentation-and-spacing = 忽略縮排和間距變更
diff-ignore-all-whitespace = 忽略所有空白
diff-line-matching = 行比對
diff-algorithm-git-default = Git 預設
diff-algorithm-myers = Myers
diff-algorithm-minimal = 最小
diff-algorithm-patience = Patience
diff-algorithm-histogram = Histogram
diff-context-lines = 上下文行數
diff-reset-diff-options = 重設差異選項
diff-preview-the-markdown = 預覽 Markdown
diff-show-the-markdown-code = 顯示 Markdown 原始碼
diff-find-in-file = 在檔案中查詢
diff-lfs-locked-by-you = 已由你鎖定（LFS）
diff-another-user = 其他使用者
diff-lfs-locked-by = 已由 { $owner } 鎖定（LFS）
diff-could-not-verify-lfs-lock = 無法驗證 LFS 鎖
diff-checking-lfs-lock = 正在檢查 LFS 鎖…
diff-lfs-read-only = LFS 唯讀
diff-lock-file = 鎖定檔案
diff-edit-in-working-directory = 在工作目錄中編輯
diff-edit-this-file = 編輯此檔案
diff-edit-the-working-folder-copy-of = 編輯此檔案在工作目錄中的副本
diff-save-changes = 儲存更改
diff-save-ctrl-s = 儲存（Ctrl+S）
diff-cancel = 取消
diff-review-format = 審閱格式…
diff-blame = 追溯
diff-history = 歷史
diff-open-the-current-file-in-your = 在你設定的編輯器中開啟目前檔案
diff-open-working-copy = 開啟工作副本
diff-this-file-does-not-exist-in = 工作目錄中不存在此檔案。
diff-loading = 正在載入…
diff-this-diff-exceeded-the-hunk-limit = 此差異超出了程式碼區塊數量上限。現顯示完整比較，僅提供檔案級操作。
diff-find-in-modified = 在修改後版本中查詢
diff-find-in-original = 在原始版本中查詢
diff-comparing = 正在比較…
diff-loading-diff = 正在載入差異…
diff-no-text-changes-to-show = 沒有可顯示的文字更改。
diff-show-unchanged-lines-above = 在上方多顯示 { $count } 行未變更的內容
diff-show-unchanged-lines-below = 多顯示 { $count } 行未變更的內容
diff-stage-hunk = 暫存程式碼區塊
diff-stage-lines = 暫存 { $count } 行
diff-discard-hunk = 丟棄程式碼區塊
diff-discard-lines = 丟棄 { $count } 行
diff-stash-hunk = 貯藏程式碼區塊
diff-stash-selected-lines = 貯藏所選行
diff-unstage-hunk = 取消暫存程式碼區塊
diff-unstage-lines = 取消暫存 { $count } 行
diff-stash-lines = 貯藏 { $count } 行
diff-select-all-changes-in-hunk = 選取此程式碼區塊中的所有變更
diff-clear-line-selection = 清除行選取
diff-copy-lines = 複製 { $count } 行
diff-copy-hunk = 複製程式碼區塊
diff-revert-hunk-in-working-tree = 在工作樹中還原始碼塊
diff-revert-lines-in-working-tree = 在工作樹中還原 { $count } 行
diff-apply-the-inverse-of-this-hunk = 將此程式碼區塊的反向更改套用到工作目錄
diff-discard-lines-confirm = 丟棄 { $count } 行？
diff-discard-this-hunk = 丟棄此程式碼區塊？
diff-discard = 丟棄
diff-these-changes-are-removed-from-the = 這些更改將從工作目錄中移除。你可以用「復原」找回它們。
# What a screen reader says for the fold button in the margin. $action is fold or unfold; $line is the line number.
diff-fold-line =
    { $action ->
        [unfold] 展開第 { $line } 行
       *[fold] 摺疊第 { $line } 行
    }
# What a screen reader says for a sticky line at the top of the file editor. $line is its line number.
diff-go-to-sticky-line = 移至第 { $line } 行
diff-fold-all = 全部摺疊
diff-unfold-all = 全部展開
diff-overlay = 疊加
diff-side-by-side = 並排
diff-fit = 適應視窗
diff-actual-size = 實際大小
diff-show-one-image-pixel-per-screen = 每個影像像素對應一個螢幕像素
diff-linked-zoom = 聯動縮放
diff-after-opacity = 「之後」不透明度
diff-drag-to-pan-both-images = 拖曳可同時平移兩張影像
diff-no-image = 無影像
diff-loading-image = 正在載入影像…
diff-could-not-preview-this-image = 無法預覽此影像

diff-json-syntax-error = JSON 語法錯誤。{ $error }
diff-synchronize-scrolling = 同步捲動
diff-resize-comparison-panes = 調整比較窗格大小
diff-original = 原始
diff-modified = 修改後
diff-cursor-undo = 游標復原
diff-cursor-redo = 游標重做
diff-copy-with-syntax-highlighting = 帶語法高亮複製

diff-previous = 上一個
diff-previous-match-shift-enter = 上一個符合項（Shift+Enter）
diff-next = 下一個
diff-next-match-enter = 下一個符合項（Enter）
diff-match-case = 區分大小寫
diff-word = 全字
diff-match-whole-word = 全字符合
diff-use-regular-expression = 使用正規表示式
diff-invalid-regular-expression = 正規表示式無效
diff-no-matches = 無符合項
diff-close-find = 關閉查詢
diff-go-to-line-hint = 行（1–{ $lines }）或 行:欄
diff-enter-a-line-from-1-to = 請輸入 1 到 { $lines } 之間的行號
diff-close-go-to-line = 關閉轉到行
diff-open-a-text-file-to-go-to = 開啟文字檔後才能轉到行
diff-replace = 替換
diff-show-replacement-controls = 顯示替換選項
diff-replace-with = 替換為
diff-replace-match = 替換符合項
diff-replace-all = 全部替換
diff-the-result-would-be-larger-than = 結果將超過 8 MiB，因此沒有進行任何替換。

diff-copy = 複製
diff-select-all = 全選

diff-diff-overview = 差異概覽
diff-minimap = 縮圖

diff-more-unicode-characters-in-this-file = 此檔案中還有更多 Unicode 字元。僅顯示前 1,000 個符合項。
diff-invisible-unicode-character-u = 不可見的 Unicode 字元 U+{ $code }
diff-unicode-character-u-resembles = Unicode 字元 U+{ $code } 與 { $other } 相似
diff-unicode-character-u-resembles-u = Unicode 字元 U+{ $code } 與 U+{ $other } 相似
