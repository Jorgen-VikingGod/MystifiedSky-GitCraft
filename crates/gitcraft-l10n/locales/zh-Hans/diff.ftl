# Simplified Chinese. A message missing here shows in English. See docs/TRANSLATING.md.

diff-unstaged = 未暂存
diff-staged = 已暂存
diff-working-folder = 工作目录
diff-copy-previous-path = 复制原路径
diff-previous-path = 原路径
diff-copy-current-path = 复制当前路径
diff-current-path = 当前路径
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB
diff-size-bytes = { $count } 字节
diff-cached-locally = 已在本地缓存
diff-download-required = 需要下载
diff-git-lfs-status-unavailable = Git LFS 状态不可用
diff-git-lfs-object = Git LFS 对象
diff-object = 对象 { $oid }
diff-object-2 = 对象 { $old } → { $oid }
diff-install-or-enable-git-lfs-to = 请安装或启用 Git LFS 以恢复存储的对象。
diff-the-working-file-contains-a-pointer = 工作文件中是一个指针。请先下载对象再恢复文件。
diff-gitcraft-could-not-verify-this-pointer = GitCraft 无法将此指针与已暂存和已提交的文件进行核对。请检查这些版本以及 Git LFS 扩展。
diff-restore-the-working-file-to-replace = 恢复工作文件，用缓存的内容替换其中的指针。
diff-download-this-revisions-object-to-the = 将此版本的对象下载到本地缓存。
diff-the-object-is-available-in-the = 此版本的对象已在缓存中。
diff-download-object = 下载对象
diff-restore-working-file = 恢复工作文件
diff-reveal-working-file = 显示工作文件位置
diff-file-exceeds-the-preview-limit = 文件超出了 { $limit } 的预览上限
diff-binary-file = 二进制文件
diff-after = 之后
diff-before = 之前
diff-load-preview-up-to-20-mib = 加载预览（最多 20 MiB）
diff-the-file-no-longer-matches-the = 文件已与编码预览不一致。保存前请重新审阅格式。
diff-encoding = 编码
diff-keep-current-encoding = 保持当前编码
diff-utf-8-with-bom = UTF-8（带 BOM）
diff-line-endings = 换行符
diff-keep-normal-save-behavior = 保持常规保存方式
diff-convert-all-to-lf = 全部转换为 LF
diff-convert-all-to-crlf = 全部转换为 CRLF
# $old and $new are crlf, lf or mixed: the line breaks before and after.
diff-only-the-line-endings-changed =
    仅换行符发生了变化，从 { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF 与 LF 混合
    } 变为 { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF 与 LF 混合
    }。所有行均显示为未更改。
diff-preview = 预览
diff-review-file-format = 审阅文件格式
diff-file-format-preview-unavailable = 文件格式预览不可用
# $editor_endings is LF or CRLF; the lines values describe line endings.
diff-file-format-summary =
    { $file }

    仓库解码器 · { $decoder }
    编辑器新行 · { $editor_endings }

    磁盘上
    { $original_encoding } · { $original_lines } · { $original_bytes } 字节

    保存后
    { $output_encoding } · { $output_lines } · { $output_bytes } 字节
diff-preview-file-format = 预览文件格式
diff-save-reviewed-format = 按审阅的格式保存
diff-the-editor-changed-review-the-file = 编辑器内容已更改。请重新审阅文件格式。
diff-saved = 已保存 { $name }
diff-save-this-file-as-utf-8 = 将此文件保存为 UTF-8？
diff-the-current-encoding-cannot-represent-every = 当前编码无法表示所有字符。原文件没有改动。要将此文件转换为带字节顺序标记的 UTF-8 以保留你的文本吗？
diff-save-as-utf-8 = 保存为 UTF-8
diff-some-bytes-could-not-be-decoded = 有些字节无法解码。编辑前请选择正确的仓库编码。
diff-back-to-commit-details-esc = 返回提交详情（Esc）
diff-back-to-comparison-esc = 返回比较（Esc）
diff-back-to-working-changes-esc = 返回工作区更改（Esc）
diff-unstage-file = 取消暂存文件
diff-stage-file = 暂存文件
diff-binary = 二进制
diff-previous-change = 上一处更改
diff-next-change = 下一处更改
diff-previous-change-shortcut = 上一处更改（{ $shortcut }）
diff-next-change-shortcut = 下一处更改（{ $shortcut }）
diff-diff-view = 差异视图
diff-file-view = 文件视图
diff-hunk-view = 代码块视图
diff-inline-view = 内联视图
diff-split-view = 分栏视图
diff-diff-display-settings = 差异显示设置
diff-display = 显示
diff-word-wrap = 自动换行
diff-moved-to-line = 已移至第 { $line } 行
diff-moved-from-line = 从第 { $line } 行移来
diff-collapse-unchanged-lines = 折叠未更改的行
diff-show-hidden-unchanged-lines = 显示 { $count } 行未更改的内容
diff-diff-options = 差异选项
diff-whitespace = 空白
diff-show-all-whitespace-changes = 显示所有空白更改
diff-ignore-whitespace-at-line-ends = 忽略行尾空白
diff-ignore-changes-in-indentation-and-spacing = 忽略缩进和间距更改
diff-ignore-all-whitespace = 忽略所有空白
diff-line-matching = 行匹配
diff-algorithm-git-default = Git 默认
diff-algorithm-myers = Myers
diff-algorithm-minimal = 最小
diff-algorithm-patience = Patience
diff-algorithm-histogram = Histogram
diff-context-lines = 上下文行数
diff-reset-diff-options = 重置差异选项
diff-preview-the-markdown = 预览 Markdown
diff-show-the-markdown-code = 显示 Markdown 源码
diff-find-in-file = 在文件中查找
diff-lfs-locked-by-you = 已由你锁定（LFS）
diff-another-user = 其他用户
diff-lfs-locked-by = 已由 { $owner } 锁定（LFS）
diff-could-not-verify-lfs-lock = 无法验证 LFS 锁
diff-checking-lfs-lock = 正在检查 LFS 锁…
diff-lfs-read-only = LFS 只读
diff-lock-file = 锁定文件
diff-edit-in-working-directory = 在工作目录中编辑
diff-edit-this-file = 编辑此文件
diff-edit-the-working-folder-copy-of = 编辑此文件在工作目录中的副本
diff-save-changes = 保存更改
diff-save-ctrl-s = 保存（Ctrl+S）
diff-cancel = 取消
diff-review-format = 审阅格式…
diff-blame = 追溯
diff-history = 历史
diff-open-the-current-file-in-your = 在你配置的编辑器中打开当前文件
diff-open-working-copy = 打开工作副本
diff-this-file-does-not-exist-in = 工作目录中不存在此文件。
diff-loading = 正在加载…
diff-this-diff-exceeded-the-hunk-limit = 此差异超出了代码块数量上限。现显示完整比较，仅提供文件级操作。
diff-find-in-modified = 在修改后版本中查找
diff-find-in-original = 在原始版本中查找
diff-comparing = 正在比较…
diff-loading-diff = 正在加载差异…
diff-no-text-changes-to-show = 没有可显示的文本更改。
diff-show-unchanged-lines-above = 在上方多显示 { $count } 行未更改的内容
diff-show-unchanged-lines-below = 多显示 { $count } 行未更改的内容
diff-stage-hunk = 暂存代码块
diff-stage-lines = 暂存 { $count } 行
diff-discard-hunk = 丢弃代码块
diff-discard-lines = 丢弃 { $count } 行
diff-stash-hunk = 贮藏代码块
diff-stash-selected-lines = 贮藏所选行
diff-unstage-hunk = 取消暂存代码块
diff-unstage-lines = 取消暂存 { $count } 行
diff-stash-lines = 贮藏 { $count } 行
diff-select-all-changes-in-hunk = 选择此代码块中的所有更改
diff-clear-line-selection = 清除行选择
diff-copy-lines = 复制 { $count } 行
diff-copy-hunk = 复制代码块
diff-revert-hunk-in-working-tree = 在工作树中还原代码块
diff-revert-lines-in-working-tree = 在工作树中还原 { $count } 行
diff-apply-the-inverse-of-this-hunk = 将此代码块的反向更改应用到工作目录
diff-discard-lines-confirm = 丢弃 { $count } 行？
diff-discard-this-hunk = 丢弃此代码块？
diff-discard = 丢弃
diff-these-changes-are-removed-from-the = 这些更改将从工作目录中移除。你可以用“撤销”找回它们。
# What a screen reader says for the fold button in the margin. $action is fold or unfold; $line is the line number.
diff-fold-line =
    { $action ->
        [unfold] 展开第 { $line } 行
       *[fold] 折叠第 { $line } 行
    }
# What a screen reader says for a sticky line at the top of the file editor. $line is its line number.
diff-go-to-sticky-line = 转到第 { $line } 行
diff-fold-all = 全部折叠
diff-unfold-all = 全部展开
diff-side-by-side = 并排
# A picture comparison that slides the after picture over the before one behind a divider.
diff-swipe = 滑动
# A picture comparison that fades the after picture over the before one.
diff-onion-skin = 洋葱皮
# A picture comparison that highlights the pixels the two versions disagree on.
diff-difference = 差异
# The Image pane of a picture change, beside File and Diff.
diff-image-view = 图像
# What a screen reader calls the swipe divider, and how to move and pan it.
diff-swipe-position = 滑动位置
diff-swipe-how-to = 拖动可移动分隔线，按住 Shift 并拖动可平移，或将焦点移到分隔线上后使用方向键。
# Why the Swipe, Onion skin and Difference modes are off when one version of the picture is missing.
diff-needs-both-versions = 需要两个版本
diff-fit = 适应窗口
diff-actual-size = 实际大小
diff-show-one-image-pixel-per-screen = 每个图像像素对应一个屏幕像素
diff-linked-zoom = 联动缩放
diff-after-opacity = “之后”不透明度
diff-drag-to-pan-both-images = 拖动可同时平移两张图像
diff-drag-to-pan = 拖动可平移
# How large a difference per colour channel still counts as unchanged in Difference mode.
diff-image-sensitivity = 灵敏度
diff-image-sensitivity-tip = 像素差异达到多少才算已更改。数值越低越严格。
# Shown while the two versions of a picture are compared off the interface thread.
diff-comparing-images = 正在比较图像…
# How much of the picture changed: $count pixels of $percent per cent.
diff-image-pixels-changed = { $count } 个像素已更改（{ $percent } %）
diff-images-identical = 两张图像完全相同。
diff-image-different-sizes = 两张图像的尺寸不同；重叠区域之外的部分算作已更改。
diff-image-compared-reduced = 已按缩小的尺寸进行比较。
diff-could-not-compare-images = 无法比较这些图像：{ $error }
# Shown when a picture's pixels are too many to compare pixel by pixel.
diff-image-too-large = { $width } × { $height } 像素过多，无法渲染
diff-no-image = 无图像
diff-loading-image = 正在加载图像…
diff-could-not-preview-this-image = 无法预览此图像

diff-json-syntax-error = JSON 语法错误。{ $error }
diff-synchronize-scrolling = 同步滚动
diff-resize-comparison-panes = 调整比较窗格大小
diff-original = 原始
diff-modified = 修改后
diff-cursor-undo = 光标撤销
diff-cursor-redo = 光标重做
diff-copy-with-syntax-highlighting = 带语法高亮复制

diff-previous = 上一个
diff-previous-match-shift-enter = 上一个匹配项（Shift+Enter）
diff-next = 下一个
diff-next-match-enter = 下一个匹配项（Enter）
diff-match-case = 区分大小写
diff-word = 全词
diff-match-whole-word = 全词匹配
diff-use-regular-expression = 使用正则表达式
diff-invalid-regular-expression = 正则表达式无效
diff-no-matches = 无匹配项
diff-close-find = 关闭查找
diff-go-to-line-hint = 行（1–{ $lines }）或 行:列
diff-enter-a-line-from-1-to = 请输入 1 到 { $lines } 之间的行号
diff-close-go-to-line = 关闭转到行
diff-open-a-text-file-to-go-to = 打开文本文件后才能转到行
diff-replace = 替换
diff-show-replacement-controls = 显示替换选项
diff-replace-with = 替换为
diff-replace-match = 替换匹配项
diff-replace-all = 全部替换
diff-the-result-would-be-larger-than = 结果将超过 8 MiB，因此没有进行任何替换。

diff-copy = 复制
diff-select-all = 全选

diff-diff-overview = 差异概览
diff-minimap = 缩略图
diff-minimap-status = 左侧以绿色标记新增内容，蓝色标记修改内容，红色标记删除内容。右侧两栏依次显示已暂存和未暂存的更改。
diff-gutter-staged = 已暂存的更改。右键单击可取消暂存此代码块。
diff-gutter-unstaged = 未暂存的更改。右键单击可查看代码块操作。
diff-gutter-hunk = 代码块 { $number }

diff-more-unicode-characters-in-this-file = 此文件中还有更多 Unicode 字符。仅显示前 1,000 个匹配项。
diff-invisible-unicode-character-u = 不可见的 Unicode 字符 U+{ $code }
diff-unicode-character-u-resembles = Unicode 字符 U+{ $code } 与 { $other } 相似
diff-unicode-character-u-resembles-u = Unicode 字符 U+{ $code } 与 U+{ $other } 相似

diff-outline = 大纲
diff-filter-symbols = 筛选声明和标题
diff-outline-empty = 没有匹配的声明或标题。
diff-outline-limit = 仅显示前 { $count } 个条目中的结果。
diff-outline-entry = { $line }  { $label }

diff-search-every-line = 所有行
diff-search-deletions = 已删除的行
diff-search-additions = 新增的行
diff-search-context = 未更改的行

diff-inline-blame = 行内追溯
diff-inline-blame-paused = 此文件有未保存的更改，行内追溯已暂停。
diff-inline-blame-stale = 追溯信息已与此文件不符。请刷新差异后重试。

diff-json-compare = 比较 JSON 值
diff-json-invalid = 两个版本都必须包含有效的 JSON。请使用文本差异查看这些更改。
diff-json-same = 解析后的 JSON 值相同。请在文本差异中检查是否存在重复的键或数值精度差异。
diff-json-shortened = … 打开文本差异以查看其余更改。
diff-json-result =
    每个路径都显示原值 (-) 和新值 (+)。数组元素按位置比较。键重复时使用最后一个值。

    { $changes }

diff-external-update = 文件已在 GitCraft 外部被修改，或无法验证。保存前请检查磁盘上的版本。
diff-copy-unsaved = 复制未保存的文本
diff-reload-working = 从磁盘重新加载
diff-format-buffer = 使用外部工具格式化
diff-formatter-error = 格式化失败
diff-formatter-unchanged = 格式化工具返回的文本与原文相同。
diff-formatter-title = 预览格式化后的文本
diff-formatter-review = 请检查格式化后的文本。应用后会修改草稿。要将更改写入文件，请另行保存。
diff-formatter-apply = 应用到草稿
diff-formatter-final-newline = 末尾有换行符
diff-formatter-no-final-newline = 末尾无换行符
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = 当前换行符：{ $details }
diff-formatter-endings-after = 格式化后的换行符：{ $details }
diff-ignore-blank-lines = 忽略空行更改
diff-character-marks = 突出显示单词中更改的字符

diff-recovery-found = GitCraft 找到了此文件的未保存草稿。恢复草稿不会更改磁盘上的文件。
diff-recovery-restore = 恢复草稿
diff-recovery-remove = 删除已保存的草稿
diff-recovery-unavailable = 草稿备份不可用。其他窗口可能正在编辑此文件，或备份写入失败。
diff-recovery-conflict = 磁盘上的文件已更改。关闭此草稿前，请复制下方文本。GitCraft 将保留磁盘上的版本。
diff-recovery-loading = 正在检查是否有未保存的草稿…
diff-recovery-cleanup = GitCraft 无法删除备份。请重新打开文件查看已保存的草稿，或再次尝试删除草稿。
diff-recovery-retry = 重试备份草稿

diff-structure-title = { $file } 的结构更改
diff-structure-limit = 可比较每个版本不超过 1 MiB 的文件。
diff-compare-toml = 比较 TOML 值
diff-compare-json-lines = 比较 JSON Lines
diff-compare-blocks = 比较声明
diff-json-lines-invalid = 两个文件的每一行都必须包含且仅包含一个 JSON 值。
diff-json-lines-result =
    路径中的第一个数字是记录索引，从零开始。- 表示原值，+ 表示新值。键重复时使用最后一个值。

    { $changes }
diff-toml-limit = TOML 条目过多或路径过长。请改用文本差异。
diff-toml-invalid = 两个版本都必须包含有效的 TOML。
diff-toml-same = 解析后的 TOML 值相同。注释和键的顺序已忽略。
diff-toml-result =
    每个路径都显示原值 (-) 和新值 (+)。数组索引从零开始。

    { $changes }
diff-structure-source-limit = 每个版本最多可比较 20,000 行，每行最多 2,000 字节。
diff-structure-no-blocks = 未识别出任何命名块。请查看文本差异。
diff-structure-order = 声明顺序已更改。
diff-structure-other = 已识别区块之外的文本或布局发生了更改。
diff-structure-same-blocks = 识别出的声明相同。请查看文本差异了解详情。
diff-structure-blocks =
    已修改声明的原行号范围 (-) 和新行号范围 (+)。此摘要可识别左花括号位于声明行的命名块，并比较其文本，包括格式。

    { $changes }

diff-hunk-only-line-endings =
    仅行尾符发生了变化。
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF 与 LF 混合
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF 与 LF 混合
    }
