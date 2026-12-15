# Simplified Chinese. A message missing here shows in English. See docs/TRANSLATING.md.

core-system-could-not-identify-the-discarded-changes = 无法识别已放弃的更改。
core-system-choose-a-gitcraft-discard-backup = 请选择一个 GitCraft 放弃备份。
core-system-this-discard-backup-is-no-longer = 此放弃备份已不可用。
core-system-could-not-read-the-files-in = 无法读取此恢复备份中的文件。
core-system-there-are-no-files-in-this = 此恢复备份中没有文件。
core-system-the-files-have-changed-since-the = 恢复之后文件已发生变化。恢复此备份前请先保存这些更改。
core-system-an-untracked-file-would-be-overwritten = 一个未跟踪的文件将被覆盖。恢复此备份前请先移走它。
core-system-could-not-reset-the-working-files =
    { $message }
    恢复失败后无法重置工作文件：{ $detail }
    备份仍然可用。
core-system-could-not-start = 无法启动 { $program }：{ $error }
core-system-choose-an-editor-executable = 请选择编辑器可执行文件。
core-system-the-executable-was-not-found-browse = 找不到该可执行文件。请浏览到它的完整路径，或使用 PATH 中的命令。
core-system-this-editor-has-no-launcher-on = 此编辑器在此平台上没有启动器。
core-system-via-launch-services-use-open-sample = 通过 Launch Services 使用 { $app }。请用“打开示例”进行验证。
core-system-the-launcher-was-not-found-on = 在 PATH 中找不到启动器 { $cmd }。如果已安装该编辑器，请选择自定义可执行文件。
core-system-could-not-create-a-temporary-folder = 无法创建临时文件夹：{ $error }
core-system-could-not-write-the-sample-file = 无法写入示例文件：{ $error }
core-system-the-temporary-folder-path-is-not = 临时文件夹路径不是有效的 UTF-8。
core-system-choose-the-editor-executable-in-preferences = 请在“偏好设置 > 外部工具”中选择编辑器可执行文件。
core-system-choose-a-supported-editor-in-preferences = 请在“偏好设置 > 外部工具”中选择受支持的编辑器。
core-system-editor-launcher-wasnt-found = 找不到编辑器启动器 { $cmd }。
core-system-editor-launcher-wasnt-found-choose-its = 找不到编辑器启动器 { $cmd }。请在“偏好设置 > 外部工具”中选择其可执行文件。
core-system-could-not-open = 无法打开 { $app }：{ $stderr }
core-system-choose-the-terminal-executable-in-preferences = 请在“偏好设置 > 外部工具”中选择终端可执行文件。
core-system-choose-a-supported-terminal-in-preferences = 请在“偏好设置 > 外部工具”中选择受支持的终端。
core-system-no-terminal-launcher-found-choose-one = 找不到终端启动器。请在“偏好设置 > 外部工具”中选择一个。
core-system-git-bash-wasnt-found-next-to = 在配置的 Git 可执行文件旁边找不到 Git Bash。
core-system-custom-flags-contain-an-unclosed-quote = 自定义参数中有未闭合的引号。
core-system-this-file-has-no-changes-to = 此文件没有可导出的更改。
core-system-there-are-no-uncommitted-changes-to = 没有可放入补丁的未提交更改（新文件需要先暂存）。
core-system-merge-commits-cannot-be-exported-as = 合并提交无法导出为邮件补丁。请改为选择单个提交。
core-system-the-patch-series-exceeds-the-64 = 补丁系列超出了 64 MB 的导出上限。请少选一些提交。
core-system-the-patch-contains-a-path-that = 补丁中有一个不是有效 UTF-8 的路径。
core-system-git-could-not-list-all-paths = Git 无法列出补丁中的所有路径。
core-system-git-could-not-identify-both-paths = Git 无法识别重命名文件的两个路径。
core-system-no-paths-found-in-the-patch = 补丁中没有找到路径。
core-system-could-not-open-the-git-commit = 无法打开 Git 提交模板：{ $error }
core-system-git-commit-templates-must-be-text = Git 提交模板必须是小于 64 KB 的文本。
core-system-the-git-commit-template-is-not = Git 提交模板不是 UTF-8。
core-system-select-a-regular-file = 请选择一个普通文件
core-system-could-not-read-the-patch-for = 无法读取补丁以供审阅：{ $error }
core-system-the-temporary-patch-path-contains-unsupported = 临时补丁路径包含不受支持的字符。
core-system-could-not-read-the-patch-preview = 无法读取补丁预览：{ $error }
core-system-the-file-summary-is-unavailable-for = 此邮箱没有文件摘要。导入时 Git 会解码这些邮件。
core-system-the-patch-file-changed-after-you = 审阅后补丁文件发生了变化。应用前请重新打开预览。
core-system-could-not-read-the-patch-file = 无法读取补丁文件：{ $error }
core-system-the-patch-filename-contains-unsupported-characte = 补丁文件名包含不受支持的字符。
core-system-finish-or-abort-the-current-git = 导入邮件补丁前请先完成或中止当前的 Git 操作。
core-system-the-saved-path-is-a-file = 保存的路径是一个文件。请选择仓库文件夹。
core-system-the-repository-folder-could-not-be = 找不到仓库文件夹。
core-system-could-not-open-the-repository-folder = 无法打开仓库文件夹。{ $error }
core-system-enter-each-range-as-base-tip = 请将每个范围输入为 基础..顶端，使用两个提交 ID、分支或标签。
core-system-git-could-not-resolve-to-a = Git 无法将 { $reference } 解析为提交。
core-system-conflict-prevention-is-off-while-is = 检出 { $head } 时冲突预防处于关闭状态。
core-system-no-branch-matches-this-repositorys-base = 没有分支匹配此仓库的基础分支。
core-system-no-target-branch-to-compare-with = 没有可比较的目标分支。
core-system-git-could-not-resolve-both-commits = Git 无法解析预览所需的两个提交。
core-system-git-reported-a-merge-conflict-without = Git 报告了合并冲突，但没有指明文件。
core-system-the-displayed-diff-has-changed-refresh = 显示的差异已变化。请刷新后重新选择更改。
core-system-partial-staging-requires-utf-8-text = 部分暂存需要 UTF-8 文本。请暂存整个文件以保留其原始编码。
core-system-that-change-is-no-longer-there = 这处更改已不存在。文件已变化，请重试。
core-system-invalid-hunk-header = 代码块头无效
core-system-invalid-old-hunk-range = 旧代码块范围无效
core-system-invalid-new-hunk-range = 新代码块范围无效
core-system-hunk-at-line-did-not-apply = 第 { $start } 行的代码块未能应用
core-system-hunk-range-overflow = 代码块范围溢出
core-system-the-temporary-index-path-is-not = 临时索引路径不是有效的 UTF-8。
core-system-the-original-path-already-exists-move = 原路径已存在。贮藏重命名前请先移走它。
core-system-could-not-open-a-temporary-rename = 无法打开临时重命名补丁。
core-system-there-are-no-unstaged-changes-to = 没有可放弃的未暂存更改。
core-system-the-rename-or-its-working-file = 重命名或其工作文件已变化。请刷新后重试。
core-system-git-kept-the-snapshot-in-stashes = 清理失败前，Git 已将快照保留在“贮藏”中。{ $message }
core-system-there-are-no-untracked-files-to = 没有可贮藏的未跟踪文件。
core-system-could-not-read-all-untracked-paths = 无法安全地读取所有未跟踪路径。
core-system-an-untracked-file-overlaps-a-staged = 一个未跟踪的文件与已暂存的删除重叠。请先提交该删除或取消暂存。
core-system-the-displayed-diff-changed-refresh-it = 显示的差异已变化。请刷新后重新选择更改。
core-system-the-selected-hunk-is-unavailable = 所选代码块不可用。
core-system-the-selected-change-overlaps-staged-changes = 所选更改与已暂存的更改重叠。请先贮藏该文件，或取消暂存重叠的更改。
core-system-no-changed-lines-were-selected = 没有选择任何更改的行。
core-system-the-selection-was-saved-to-the = 所选内容已保存到贮藏中。Git 无法将其从工作目录中移除：{ $error }
core-system-the-file-is-too-large-for = 文件太大，无法预览格式。
# A text encoding. BOM is the byte order mark.
core-system-utf-8-with-bom = UTF-8（带 BOM）
core-system-no-line-endings = 无行尾
core-system-git-could-not-verify-the-file = Git 无法验证该文件的 working-tree-encoding 属性。
core-system-git-specifies-a-working-tree-encoding = Git 为此文件指定了工作区编码。转换为 UTF-8 前请检查 .gitattributes。
core-system-the-file-changed-outside-this-editor = 文件在此编辑器之外被修改。你的草稿已保留；保存前请重新打开文件并进行比较。
core-system-file-has-no-parent-directory = 文件没有父目录
core-system-file-has-no-name = 文件没有名称
core-system-the-file-resolves-outside-this-repository = 该文件解析到此仓库之外，无法在这里保存。
core-system-the-file-resolves-into-the-repositorys = 该文件解析到仓库的 Git 元数据中，无法在这里保存。
core-system-the-resolved-path-is-not-valid = 解析后的路径不是有效的 UTF-8，无法验证其属性。
core-system-could-not-verify-the-git-lfs = 无法验证 { $file } 的 Git LFS 锁：{ $error }
core-system-lock-with-git-lfs-before-editing = 编辑前请先用 Git LFS 锁定 { $file }。
core-system-the-output-format-or-destination-changed = 预览后输出格式或目标发生了变化。保存前请重新检查文件格式。
# Shown after the code ENCODING_DECODE_LOSS, which stays in English.
core-system-existing-bytes-cannot-be-decoded = 现有字节无法用此编码解码。请选择正确的仓库编码，或明确将审阅后的文本转换为 UTF-8；原文件已保留。
core-system-reload-the-file-history-to-continue = 请重新加载文件历史以继续。
core-system-this-history-position-is-invalid = 此历史位置无效。
core-system-choose-a-commit-to-blame = 请选择一个要追溯的提交。
core-system-could-not-read-this-file-for = 无法读取此文件以进行追溯
core-system-this-file-exceeds-the-2-mb = 此文件超出了追溯的 2 MB 上限。请在外部编辑器中打开。
core-system-this-file-exceeds-the-100-000 = 此文件超出了追溯的 100,000 行上限。
core-system-is-not-a-file-in-this = “{ $file }”不是此仓库中的文件
core-system-could-not-read-this-file-it = 无法读取此文件。它可能已被移动或删除。
core-system-this-file-is-too-large-to = 此文件太大，无法复制。
core-system-this-is-a-binary-file-so = 这是二进制文件，无法作为文本复制。
core-system-git-version-check-timed-out = Git 版本检查超时。
core-system-git-could-not-start-requirement = GitCraft 需要 Git 2.38 或更高版本。Git 无法启动。请检查“偏好设置 > 实验性 > Git 可执行文件”。
core-system-git-is-too-old = GitCraft 需要 Git 2.38 或更高版本。配置的可执行文件报告的版本为 Git { $version }。
core-system-git-reported-no-version = GitCraft 需要 Git 2.38 或更高版本。配置的可执行文件没有报告 Git 版本。
core-system-history-filters-must-be-at-most = 历史筛选不能超过 4,096 字节，且不能包含 NUL 字符。
core-system-enter-dates-in-yyyy-mm-dd = 请按 YYYY-MM-DD 格式输入日期。
core-system-the-end-date-must-be-on = 结束日期不能早于开始日期。
core-system-choose-a-supported-content-search-mode = 请选择受支持的内容搜索模式。
core-system-enter-a-repository-relative-path-using = 请输入相对于仓库的路径，使用正斜杠。
core-system-a-git-read-stopped-unexpectedly = 一次 Git 读取意外停止
core-system-git-status-read-stopped-unexpectedly = Git 状态读取意外停止
# Shown above a diff. $old and $new are Git file modes such as 100644 and 100755.
core-system-file-mode-changed = 文件模式从 { $old } 更改为 { $new }
core-system-partial-changes-and-text-patch-export = 部分更改和文本补丁导出需要 UTF-8 的补丁内容。请暂存整个文件以保留其原始字节，或先明确将其转换为 UTF-8。
core-system-large-diff-use-the-virtualized-comparison = 差异较大：请使用虚拟化比较或整个文件的操作。
core-system-binary-file = 二进制文件
core-system-history-changed-reload-the-repository-to = 历史已变化；请重新加载仓库以继续。
core-system-could-not-create-a-cancellable-git = 无法创建可取消的 Git 任务：{ $error }
core-system-could-not-start-git = 无法启动 git：{ $error }
core-system-could-not-read-the-selected-git = 无法读取所选的 Git LFS 指针。请刷新文件后重试。
core-system-the-lfs-pointer-changed-refresh-the = LFS 指针已变化。请刷新文件并检查新的对象 ID。
core-system-git-lfs-kept-the-pointer-because = 由于无法缓存对象，Git LFS 保留了指针。请检查 LFS 端点和下载设置。
core-system-the-working-copy-no-longer-has = 工作副本中已没有此指针。现有文件内容已保留。
core-system-this-pointer-uses-a-git-lfs = 此指针使用了 Git LFS 扩展。请使用仓库的 Git LFS 配置恢复它。
core-system-the-pointer-differs-from-the-current = 指针与当前提交或已暂存的版本不同。恢复前请检查该文件。
core-system-the-working-pointer-is-unavailable = 工作指针不可用。
core-system-the-working-pointer-changed-review-the = 工作指针已变化。恢复前请检查该文件。
core-system-git-lfs-did-not-report-a = Git LFS 没有报告本地缓存。
core-system-download-the-git-lfs-object-before = 替换工作副本指针前，请先下载 Git LFS 对象。
core-system-the-cached-lfs-object-is-larger = 缓存的 LFS 对象大于审阅时的大小。
core-system-the-cached-lfs-object-failed-verification = 缓存的 LFS 对象未通过验证。工作指针已保留。
core-system-the-working-pointer-changed-while-reading = 读取缓存对象期间工作指针发生了变化。
core-system-repository-scan-canceled = 仓库扫描已取消。
core-system-could-not-scan-this-folder = 无法扫描此文件夹：{ $error }
core-system-branch-is-required = 需要 { $branch } 分支
# $kind is the Gitflow branch type: feature, release or hotfix.
core-system-gitflow-name-is-required =
    { $kind ->
        [feature] 需要功能名称
        [release] 需要发布名称
       *[hotfix] 需要热修复名称
    }
core-system-unknown-gitflow-branch-type = 未知的 Gitflow 分支类型
# $kind is the Gitflow branch type: feature, release or hotfix.
core-system-gitflow-branch-required-to-start =
    { $kind ->
        [feature] 开始功能需要 { $branch } 分支
        [release] 开始发布需要 { $branch } 分支
       *[hotfix] 开始热修复需要 { $branch } 分支
    }
core-system-unknown-gitflow-branch-type-2 = 未知的 Gitflow 分支类型。
core-system-the-tag-is-invalid = 标签 { $tag } 无效。
core-system-tag-exists-and-does-not-point = 标签 { $tag } 已存在，但没有指向提交。
# $kind is the Gitflow branch type: feature, release or hotfix.
core-system-gitflow-branch-required-to-finish-this =
    { $kind ->
        [feature] 完成此功能需要分支 { $branch }。
        [release] 完成此发布需要分支 { $branch }。
       *[hotfix] 完成此热修复需要分支 { $branch }。
    }
core-system-the-target-branch-is-checked-out = 目标分支 { $branch } 已在 { $path } 中检出。
core-system-tag-already-exists-and-does-not = 标签 { $tag } 已存在，且与这个未完成的操作不一致。
# $kind is the Gitflow branch type: feature, release or hotfix.
core-system-gitflow-nothing-to-finish =
    { $kind ->
        [feature] 没有要完成的功能
        [release] 没有要完成的发布
       *[hotfix] 没有要完成的热修复
    }
core-system-branch-is-required-to-finish-feature = 完成功能需要 { $branch } 分支
# $kind is the Gitflow branch type: feature, release or hotfix.
core-system-gitflow-branch-required-to-finish =
    { $kind ->
        [feature] 完成该功能需要 { $branch } 分支
        [release] 完成该发布需要 { $branch } 分支
       *[hotfix] 完成该热修复需要 { $branch } 分支
    }
core-system-a-default-branch-could-not-be = 无法确定默认分支。清理分支需要一个默认分支作为比较对象。
core-system-git-returned-an-incomplete-branch-record = Git 返回了不完整的分支记录。
core-system-could-not-inspect-gitmodules = 无法检查 .gitmodules：{ $error }
core-system-gitmodules-must-be-a-regular-file = .gitmodules 必须是普通文件。
core-system-could-not-read-gitmodules = 无法读取 .gitmodules：{ $error }
core-system-gitmodules-exceeds-the-1-mib-review = .gitmodules 超出了 1 MiB 的审阅上限。
core-system-the-path-is-no-longer-listed = 该路径已不在 .gitmodules 中。
core-system-more-than-one-submodule-uses-this = .gitmodules 中有多个子模块使用此路径。
core-system-enter-a-remote-url-or-path = 请输入不含控制字符的远程 URL 或路径。
core-system-could-not-resolve-repository-folder = 无法解析仓库文件夹：{ $error }
core-system-resolve-the-linked-submodule-folder-before = 更新 URL 前请先解析链接的子模块文件夹。
core-system-gitmodules-changed-since-this-review-open = 此次审阅后 .gitmodules 已变化。请重新打开子模块详情。
# "git lfs install" is a command; keep it as is.
core-system-this-revision-uses-git-lfs = 此修订使用了 Git LFS。请安装 Git LFS 并运行 git lfs install，然后重试检出。
core-system-git-lfs-version-check-timed-out = Git LFS 版本检查超时。
core-system-could-not-check-the-target-tree = 无法检查目标文件树的 Git LFS 属性。
core-system-could-not-read-the-target-trees = 无法读取目标文件树的 Git LFS 属性。
core-system-git-lfs-configuration-check-timed-out = Git LFS 配置检查超时。
core-system-git-lfs-did-not-report-its = Git LFS 没有报告其缓存位置。
core-system-cache-cleanup-is-unavailable-for-a = 自定义或共享的 Git LFS 存储目录无法进行缓存清理。
core-system-git-lfs-returned-an-unrecognized-cache = Git LFS 返回了无法识别的缓存候选项。请更新 Git LFS 后重试。
core-system-a-git-lfs-cache-object-points = 一个 Git LFS 缓存对象指向了预期位置之外。
core-system-git-lfs-returned-incomplete-cache-details = Git LFS 返回的缓存详情不完整。请更新 Git LFS 后重试。
core-system-git-returned-incomplete-lockable-attributes = Git 返回的可锁定属性不完整。
core-system-the-git-lfs-lock-server-did = Git LFS 锁服务器没有响应。
core-system-the-git-lfs-server-did-not = Git LFS 服务器没有返回经过验证的锁所有权。
core-system-missing-git-lfs-lock-id = 缺少 Git LFS 锁 ID。
core-system-missing-git-lfs-lock-path = 缺少 Git LFS 锁路径。
core-system-an-ignore-rule-must-be-a = 忽略规则必须是单行文本。
core-system-could-not-read-gitignore-its-contents = 无法读取 .gitignore，其内容已保留：{ $error }
core-system-this-gitignore-contains-binary-or-unsupported = 此 .gitignore 包含二进制或不受支持的编码数据。其内容已保留。
core-system-choose-an-empty-folder-for-a = 请为新仓库选择一个空文件夹。现有文件没有被更改。
core-system-repository-created-but-git-lfs-setup = 仓库已创建，但 Git LFS 设置没有完成：{ $message }。请检查 Git LFS 安装和现有的 pre-push 钩子，然后在仓库偏好设置中重试“初始化 LFS”。
# Shown after the code ENCODING_UNREPRESENTABLE, which stays in English.
core-system-text-cannot-be-saved-as = 此文本无法保存为 { $encoding }。请保存为 UTF-8 以保留所有字符。
core-system-set-your-name-and-email-profiles = 请先设置你的姓名和邮箱（在“个人资料”或“账户”中）。
core-system-a-gpg-passphrase-cannot-contain-line = GPG 密码短语不能包含换行符。
core-system-the-key-was-created-but-could = 密钥已创建，但之后找不到它。
core-system-no-public-key-found-for = 找不到 { $key } 的公钥
core-system-the-backup-files-or-git-operation = 备份文件或 Git 操作已变化。删除前请重新审阅候选项。
core-system-gitcraft-is-closing = GitCraft 正在关闭。
core-system-request-cancelled = 请求已取消
core-system-the-request-timed-out = 请求超时。
core-system-read-cancelled-or-timed-out = 读取已取消或超时
core-system-git-command-timed-out-review-the = Git 命令超时。重试前请检查仓库状态。
core-system-git-read-cancelled-or-timed-out = Git 读取已取消或超时
core-system-git-output-exceeded-the-read-budget = Git 输出超出了读取上限
core-system-these-commits-include-a-merge-interactive = 这些提交中包含合并提交。不支持对合并提交进行交互式变基。
core-system-could-not-locate-the-repositorys-git = 找不到仓库的 Git 目录。
core-system-finish-or-abort-the-current-replay = 开始另一个计划前，请先完成或中止当前的重放。
core-system-each-replay-step-must-identify-a = 每个重放步骤都必须用完整哈希指明一个提交。
core-system-a-replay-command-must-be-one = 重放命令必须是一行非空内容，且不超过 8192 字节。
core-system-the-replay-plan-contains-a-merge = 重放计划中包含合并提交。请单独拣选它以选择父提交。
core-system-could-not-prepare-a-merge-conflict = 无法准备合并冲突。{ $error }
core-system-the-folder-doesnt-exist = 文件夹 { $path } 不存在
core-system-is-not-a-git-repository = { $path } 不是 Git 仓库
core-system-the-selected-commit-is-no-longer = 所选提交已不可用。
core-system-the-selected-commit-is-invalid = 所选提交无效。
core-system-this-repositorys-remote-isnt-on-a = 此仓库的远程不在已连接的服务上（{ core-hosting-settings }）。
core-system-enter-a-folder-name-without-parent = 请输入文件夹名称，不要包含上级目录。
core-system-no-available-clone-folder-name-was = 找不到可用的克隆文件夹名称。请换一个名称或上级文件夹。
core-system-enter-a-repository-url-or-path = 请输入仓库 URL 或路径，不要包含命令选项。
core-system-use-a-single-valid-folder-name = 请在所选上级文件夹中使用一个有效的文件夹名称。
core-system-folder-already-exists-try = 文件夹 { $name } 已存在。请试试 { $available }。
core-system-lfs-required-history-downloaded = { core-system-this-revision-uses-git-lfs } Git 历史已下载到 { $folder }。
core-system-the-repository-was-cloned-but-its = 仓库已克隆，但无法初始化其子模块：{ $message }
core-system-the-repository-was-cloned-but-the = 仓库已克隆，但无法设置稀疏检出：{ $message }
core-system-settings-path-has-no-parent = 设置路径没有父目录
core-system-invalid-preferences-were-preserved-in = 无效的偏好设置已保存在 { $saved } 中。
core-system-could-not-read-the-existing-preferences = 无法读取 { $path }：{ $error }。现有的偏好设置已保留。
core-system-restored-preferences-from-the-last-readable = 已从最近一个可读取的备份恢复偏好设置。
core-system-no-readable-backup-was-available = { $warning } 没有可读取的备份。
core-system-preferences-must-be-a-json-object = 偏好设置必须是 JSON 对象。
core-system-preferences-on-disk-are-invalid-restart = 磁盘上的偏好设置无效。保存前请重启以恢复它们。
core-system-could-not-lock-the-preferences = 无法锁定偏好设置：{ $error }
core-system-failed-to-open-path = 无法打开路径
core-system-failed-to-open = 无法打开：{ $error }
core-system-the-stash-message-contains-an-invalid = 贮藏说明包含无效字符。
core-system-git-could-not-resolve-the-stash = Git 无法解析贮藏路径。
core-system-this-repository-does-not-have-a = 此仓库没有 GitCraft 可以安全编辑的基于文件的贮藏日志。
core-system-could-not-lock-the-stash-list = 无法锁定贮藏列表：{ $error }
core-system-that-stash-no-longer-exists = 该贮藏已不存在。
core-system-the-selected-stash-moved-refresh-and = 所选贮藏的位置已变化。请刷新后重试。
core-system-the-stash-log-is-incomplete = 贮藏日志不完整。
core-system-the-stash-log-entry-has-no = 贮藏日志条目没有说明字段。
core-system-the-stash-order-changed-refresh-and = 贮藏顺序已变化。请刷新后重试。
core-system-the-repository-window-has-closed = 仓库窗口已关闭。
core-system-paste-at-most-256-kb-at = 每次向终端粘贴的内容不能超过 256 KB。
core-system-that-terminal-has-closed = 该终端已关闭
core-system-terminal-input-is-busy-or-closed = 终端输入正忙或已关闭。请稍候再发送更多输入。
core-system-the-update-feed-names-an-invalid = 更新源中的版本号无效。
core-system-the-newest-release-has-no-update = 最新版本没有适用于此平台的更新。
core-system-the-update-feed-has-an-invalid = 更新源中的下载地址无效。
core-system-the-update-feed-has-an-insecure = 更新源中的下载地址不安全。
core-system-the-update-signature-is-malformed = 更新签名格式错误。
core-system-the-update-public-key-is-invalid = 更新公钥无效。
core-system-the-updates-signature-doesnt-match-it = 更新的签名不匹配，没有安装。
core-system-the-update-is-signed-for-version = 该更新的签名对应版本 { $signed }，而不是 { $version }。
core-system-this-copy-was-installed-from-a = 此副本是通过软件包安装的。请从 GitHub Releases 安装较新的 DEB 或 RPM 软件包。
core-system-updates-arent-available-on-this-platform = 此平台不提供更新。
core-system-the-update-feed-answered = 更新源返回了 { $status }。
core-system-the-update-feed-is-too-large = 更新源太大。
core-system-the-update-feed-is-not-valid = 更新源无效。
core-system-could-not-save-the-update = 无法保存更新：{ $error }
core-system-the-download-answered = 下载返回了 { $status }。
core-system-the-update-is-too-large = 更新太大。
core-system-could-not-find-gitcraft = 找不到 GitCraft：{ $error }
core-system-could-not-identify-this-gitcraft-process = 无法识别此 GitCraft 进程：{ $error }
core-system-could-not-schedule-the-installer = 无法安排安装程序：{ $error }
core-system-this-copy-is-not-an-appimage = 此副本不是 AppImage。
core-system-could-not-find-gitcrafts-application-bundle = 找不到 GitCraft 的应用程序包。
core-system-could-not-locate-windows-powershell = 找不到 Windows PowerShell。
core-system-could-not-find-the-installed-gitcraft = 找不到已安装的 GitCraft。
core-system-could-not-start-gitcraft-again = 无法重新启动 GitCraft：{ $error }
core-system-the-update-is-not-an-appimage = 该更新不是 AppImage。
core-system-the-appimage-has-no-folder = 该 AppImage 没有所在文件夹。
core-system-could-not-write-the-update-next = 无法在 AppImage 旁边写入更新：{ $error }
core-system-could-not-replace-the-appimage = 无法替换 AppImage：{ $error }
core-system-could-not-find-a-package-manager = 找不到用于安装更新的软件包管理器。
core-system-could-not-find-pkexec = 找不到用于请求管理员权限的 pkexec。请使用软件包管理器安装更新。
core-system-could-not-ask-for-administrator-permission = 无法请求管理员权限：{ $error }
core-system-the-package-installer-failed = 软件包安装程序失败：{ $error }
core-system-the-package-installer-exited-with = 软件包安装程序退出，代码为 { $code }。
core-system-the-application-has-no-folder = 该应用程序没有所在文件夹。
core-system-could-not-unpack-the-update-next = 无法在 GitCraft 旁边解包更新：{ $error }
core-system-could-not-unpack-the-update = 无法解包更新：{ $error }
core-system-the-update-holds-no-application = 该更新中没有应用程序。
core-system-could-not-move-the-current-gitcraft = 无法移走当前的 GitCraft：{ $error }
core-system-could-not-install-the-update = 无法安装更新：{ $error }
core-system-cannot-watch = 无法监视 { $directory }：{ $error }
core-system-workspace = 工作区
core-system-could-not-write-the-workspace = 无法写入工作区：{ $error }
core-system-the-workspace-file-is-larger-than = 工作区文件大于 1 MiB。
core-system-could-not-read-the-workspace = 无法读取工作区：{ $error }
core-system-this-is-not-a-gitcraft-workspace = 这不是 GitCraft 工作区文件。
core-system-imported-workspace = 导入的工作区
core-system-the-workspace-file-is-larger-than-2 = 工作区文件大于 8 MiB。
core-system-could-not-read-the-workspace-folders = 无法读取工作区文件夹：{ $error }
core-system-folder-path-is-missing = 缺少文件夹路径
core-system-a-block-comment-in-the-workspace = 工作区中的一个块注释不完整。
core-system-this-linked-worktree-is-no-longer = 此链接的工作树已不再注册。
core-system-choose-a-worktree-folder-and-enter = 请选择工作树文件夹并输入有效的分支名称。
core-system-the-folder-already-has-a-worktree = 文件夹 { $path } 中已有工作树。
core-system-is-already-checked-out-at = { $branch } 已在 { $path } 检出。
core-system-the-folder-already-contains-files-choose = 文件夹 { $path } 中已有文件。请选择一个空文件夹或新文件夹。
core-system-could-not-use = 无法使用 { $path }。{ $error }
core-system-enter-a-valid-name-for-the = 请为新分支输入有效的名称。
core-system-the-branch-already-exists-choose-the = 分支 { $branch } 已存在。请选择现有分支或输入新名称。
core-system-the-worktree-is-locked-disconnected-or = 工作树已锁定、断开连接或已移动。请刷新并重新检查。
core-system-could-not-remove-the-stale-worktree = 无法移除过时的工作树注册信息。{ $error }
core-system-the-worktree-registry-is-outside-the = 工作树注册表位于仓库之外。
core-system-the-worktree-is-locked-or-its = 工作树已锁定，或其 Git 链接已变化。
core-system-the-worktree-registration-is-ambiguous-or = 工作树注册信息不明确或已被重定向。
core-system-gits-registration-for-this-folder-could = 找不到 Git 对此文件夹的注册信息。
core-system-the-worktree-was-reconnected-or-locked = 工作树已重新连接或已锁定。请刷新后重试。
core-system-runtime-directory-not-private = 运行时目录 { $path } 必须归当前用户所有，且权限必须为 0700。
core-system-storage-directory-changed = 存储目录 { $path } 已更改。请先重启 GitCraft，再向该目录保存数据。
core-system-storage-entry-not-file = 存储条目 { $path } 不是普通文件。
core-system-storage-entry-not-owned = 存储条目 { $path } 必须归当前用户所有，且其他用户不得有写入权限。
core-system-storage-record-invalid = { $path } 中的存储元数据无效或不兼容。请恢复元数据后再继续。
core-system-storage-lock-not-owned = 存储锁 { $path } 必须归当前用户所有。
core-system-storage-directory-not-owned = 存储目录 { $path } 必须归当前用户所有。

core-system-migration-conflict = 记录在 { $path } 的迁移与此个人资料冲突。请还原原始位置，或手动恢复不完整的个人资料。
core-system-migration-no-readable-preferences = 所选的旧版个人资料没有可读取的偏好设置或备份。请先恢复其设置，再启动 GitCraft。
core-system-sample-path-not-utf8 = 数据文件夹路径 { $path } 包含 GitCraft 无法传递给 Git 的字符，因此无法在此创建示例项目。

core-system-formatter-executable = 请使用绝对路径选择格式化工具的可执行文件。
core-system-formatter-input-limit = 外部格式化工具接受的文件大小上限为 1 MiB。
core-system-formatter-failed = 外部格式化工具运行失败。{ $error }
core-system-formatter-invalid = 格式化工具返回的文本为空或不是有效的 UTF-8 文本。
core-system-formatter-output-limit = 格式化工具的输出超出了限制。
core-system-duplicate-job = 此 Git 操作已在运行。
