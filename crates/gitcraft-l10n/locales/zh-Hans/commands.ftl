# Simplified Chinese. A message missing here shows in English. See docs/TRANSLATING.md.

commands-select-a-commit-before-creating-a = 创建标签前请先选择一个提交。
commands-git-signs-all-tags = Git 为所有标签签名
commands-git-signs-annotated-tags = Git 为附注标签签名
commands-git-tag-signing-is-off = Git 标签签名已关闭
commands-gits-default-key = Git 的默认密钥
commands-commit-signing-on-open =
    提交 { $sha }
    { $summary }

    打开时的签名 · { $signing }
commands-the-local-branch-is-no-longer = 本地分支 { $name } 已不可用。
commands-has-no-upstream-branch-configured = { $name } 没有配置上游分支。
commands-the-upstream-is-missing-locally-fetch = 本地缺少上游 { $upstream }。请获取其远程，或更新该分支的上游。
commands-unresolved-gitlink-conflict = 未解决的 gitlink 冲突
commands-no-checkout = 未检出
commands-checkout-has-local-changes = 检出中有本地更改
commands-checkout-is-clean = 检出是干净的
commands-checkout-status-unavailable = 无法获取检出状态
commands-path-configured-url-recorded-in-parent =
    路径  { $file }
    配置的 URL  { $url }

    父仓库 HEAD 中记录的  { $recorded }
    父仓库索引中暂存的  { $staged }
    已检出的  { $checked_out }
    { $status }
commands-submodule-details = 子模块详情
commands-leave-empty-to-inspect-only = 留空则仅查看
commands-new-remote-url = 新的远程 URL
commands-close = 关闭
commands-review-url-change = 审阅 URL 更改
commands-git-will-also-synchronize-the-remote = Git 还会同步此已注册子模块的远程 URL。
commands-git-will-use-the-new-url = 下次初始化此子模块时，Git 将使用新的 URL。
commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    当前
    { $url }

    新
    { $new_url }

    { $sync }
    记录的修订和工作文件保持不变。
commands-review-submodule-url-change = 审阅子模块 URL 更改
commands-update-url = 更新 URL
commands-copied-to-clipboard = 已复制到剪贴板
# $kind is what the name is for: branch or tag.
commands-name-already-exists =
    { $kind ->
        [branch] 分支 { $name } 已存在。
       *[tag] 标签 { $name } 已存在。
    }
commands-create-branch-2 = 创建分支
commands-create-branch-here = 在此处创建分支
commands-branch-name = 分支名称
commands-create-annotated-tag = 创建附注标签
commands-create-tag-2 = 创建标签
commands-reading-the-target-commit-and-tag = 正在读取目标提交和标签签名设置…
commands-annotation-message = 附注说明
commands-annotation-message-optional = 附注说明（可选）
commands-tag-name = 标签名称
commands-enter-an-annotation-message = 请输入附注说明。
commands-new-branch-name = 新分支名称
commands-rename = 重命名 { $name }
commands-rename-2 = 重命名
commands-create-branch-from-stash = 从贮藏创建分支
commands-stash-changes-and-keep-staged = 贮藏更改并保留已暂存的内容
commands-stash-untracked-files-only-2 = 仅贮藏未跟踪的文件
commands-stash-changes = 贮藏更改
commands-stash-title-optional = 贮藏标题（可选）
commands-set-an-upstream-branch-before-pulling = 拉取前请先设置上游分支。
commands-choose-the-remote-branch-this-local = 选择此本地分支要从哪个远程分支拉取。
commands-choose-upstream = 选择上游
commands-set-an-upstream-branch = 设置上游分支？
commands-compare-with-upstream = 与上游比较
commands-reading-the-local-and-upstream-branch = 正在读取本地分支和上游分支的顶端…
commands-fetch-a-remote-to-list-its = 获取一个远程以列出其分支。
commands-stop-tracking = 停止跟踪
commands-remote-branch-2 = 远程分支
commands-choose-an-upstream-for = 为 { $branch } 选择上游。
commands-authors = 作者
commands-name-or-email-one-per-line = 姓名或邮箱，每行一个
commands-committer-date-from-utc = 提交者日期起（UTC）
commands-committer-date-through-utc = 提交者日期止（UTC）
commands-file-or-folder-path = 文件或文件夹路径
commands-changes-containing = 包含以下内容的更改
commands-added-or-removed-lines-matching-a = 新增或删除的行匹配正则表达式
commands-added-or-removed-text = 新增或删除的文本
commands-content-search = 内容搜索
commands-filter-commit-history = 筛选提交历史
commands-search-the-selected-branches-across-their = 在所选分支的完整历史中搜索。每行输入一位作者，匹配其中任意一位即可。
commands-save-filter = 保存筛选…
commands-enter-at-least-one-history-filter = 保存前请至少输入一个历史筛选条件。
commands-saved-filters = 已保存的筛选…
commands-apply-filters = 应用筛选
commands-filter-name = 筛选名称
commands-save-and-apply = 保存并应用
commands-save-history-filter = 保存历史筛选
commands-enter-a-filter-name-of-1 = 请输入 1 到 80 个字符的筛选名称。
commands-that-name-already-exists-choose-another = 该名称已存在。请换一个名称，或删除已保存的筛选。
commands-saved-filter = 已保存的筛选
commands-filters-are-saved-for-this-repository = 筛选会为此仓库保存。
commands-saved-history-filters = 已保存的历史筛选
commands-delete-saved-filter = 删除已保存的筛选
commands-apply-filter = 应用筛选
commands-remote-details = 远程详情 · { $name }
commands-reading-remote-destinations = 正在读取远程目标…
commands-fetch = 获取
commands-tracking-branches = 跟踪分支
commands-no-local-branches-track-this-remote = 没有本地分支跟踪此远程。
commands-current = 当前
commands-tracks = 跟踪
commands-missing-locally = 本地缺失
commands-edit-remote = 编辑远程
commands-fetch-url = 获取 URL
commands-name = 名称
commands-push-url = 推送 URL
commands-use-gits-configured-default = 使用 Git 配置的默认值
commands-save = 保存
commands-enter-a-fetch-url = 请输入获取 URL。
commands-remove = 移除 { $name }？
commands-remove-2 = 移除
commands-the-remote-and-its-remote-tracking = 将从此仓库中移除该远程及其远程跟踪分支。服务器上的内容不会改变。
commands-create-a-new-branch-from = 从 { $start } 创建新分支
commands-create-this-as-a-new-branch = 从当前检出的提交创建为新分支
commands-folder-for-the-worktree = 工作树的文件夹
commands-branch = 分支
commands-existing-branch-or-a-new-branch = 现有分支或新分支名称
commands-a-worktree-is-a-second-working = 工作树是同一仓库的第二个工作目录，检出它自己的分支。
commands-create-worktree = 创建工作树
commands-checking-the-folder-and-branch = 正在检查文件夹和分支…
commands-worktree-already-exists = 工作树已存在
commands-edit-details = 编辑详情
commands-open-worktree = 打开工作树
commands-lock = 锁定
commands-lock-worktree = 锁定工作树
commands-message-optional = 说明（可选）：
commands-checking-the-folder-and-its-git = 正在检查文件夹及其 Git 状态…
commands-review-worktree-removal = 审阅工作树移除
commands-could-not-check-worktree = 无法检查工作树
commands-this-worktree-is-locked-unlock-it =
    此工作树已锁定。移除前请先从“工作树”菜单中解锁。

    { $path }
commands-worktree-is-locked = 工作树已锁定
commands-the-worktree-folder-is-missing-only =
    工作树文件夹不存在。只会移除它过时的注册信息。

    { $path }
commands-the-git-link-is-missing-the =
    缺少 Git 链接。文件夹及其文件将被保留。

    { $path }
commands-unresolved-conflicts = { " " }· 未解决的冲突
commands-staged-unstaged-untracked-deleting-these-changes =
    已暂存 { $staged } · 未暂存 { $unstaged } · 未跟踪 { $untracked }{ $conflicts }

    删除这些更改需要另外确认“强制移除”。
commands-no-staged-unstaged-or-untracked-changes = 没有已暂存、未暂存或未跟踪的更改。文件夹及其文件（包括被忽略的文件）将被删除。
commands-remove-registration = 移除注册
commands-remove-worktree = 移除工作树
commands-remove-worktree-2 = 移除工作树？
commands-the-branch-will-be-kept =
    { $intro }

    分支将被保留。
commands-also-delete-the-branch = 同时删除分支 { $branch }
commands-also-delete-from-the-remote = 同时从远程删除 { $upstream }
commands-save-or-discard-open-editor-changes = 移除前请保存或放弃工作树中编辑器里未保存的更改。
commands-local-branch-will-also-be-deleted =
    { "" }

    本地分支 { $branch } 也将被删除。
commands-remote-branch-will-also-be-deleted = { " " }远程分支 { $remote_branch } 也将被删除。
commands-this-worktree-has-local-changes-force =
    此工作树有本地更改。强制移除会永久删除以下位置的文件夹及所有文件：

    { $path }

    此文件夹中已暂存的更改、未暂存的更改、未跟踪的文件和被忽略的文件都将丢失。继续前请提交或备份你想保留的内容。{ $branches }
commands-force-remove = 强制移除
commands-force-remove-worktree = 强制移除工作树？
commands-path = 路径
commands-remote-url = 远程 URL
commands-reading-revisions-and-working-tree = 正在读取修订和工作树…
commands-initialize-gitflow = 初始化 Gitflow
commands-update-gitflow-config = 更新 Gitflow 配置
commands-main-master = 主分支（main/master）
commands-develop = 开发分支（develop）
commands-feature-prefix = 功能分支前缀
commands-release-prefix = 发布分支前缀
commands-hotfix-prefix = 热修复分支前缀
commands-version-tag-prefix = 版本标签前缀
commands-changing-these-prefixes-will-cause-any = 更改这些前缀后，Gitflow 会忽略前缀不同的现有分支。
# $kind is the Gitflow branch type: feature, release or hotfix.
commands-gitflow-name =
    { $kind ->
        [feature] 功能名称
        [release] 发布版本
       *[hotfix] 热修复版本
    }
# $kind is the Gitflow branch type: feature, release or hotfix.
commands-gitflow-start =
    { $kind ->
        [feature] 开始功能
        [release] 开始发布
       *[hotfix] 开始热修复
    }
# $kind is the Gitflow branch type: feature, release or hotfix.
commands-gitflow-finish-named =
    { $kind ->
        [feature] 完成功能 · { $name }
        [release] 完成发布 · { $name }
       *[hotfix] 完成热修复 · { $name }
    }
commands-delete-branch = 删除分支
commands-tag-message = 标签说明
commands-tag-message-2 = 标签说明
commands-review-finish = 审阅完成操作
commands-gitflow-finish-unavailable = 无法完成 Gitflow
commands-review-gitflow-finish = 审阅 Gitflow 完成操作 · { $name }
commands-source =
    来源 · { $branch }
    { $sha }
commands-previously-merged-into =
    { "" }

    之前已合并到 { $branch }
commands-merge-into =
    { "" }

    合并到 { $branch }
    { $sha }
# $kind is the Gitflow branch type: feature, release or hotfix.
commands-gitflow-finish =
    { $kind ->
        [feature] 完成功能
        [release] 完成发布
       *[hotfix] 完成热修复
    }
commands-reuse-tag-at =
    { "" }
    复用位于 { $existing } 的标签 { $tag }
commands-create-annotated-tag-on-the-merge =
    { "" }
    在合并结果上创建附注标签 { $tag }。
commands-delete-the-source-branch-after-the =
    { "" }

    合并成功后删除来源分支。
commands-keep-the-source-branch =
    { "" }

    保留来源分支。
commands-optimize-local-git-data-rebuild-the = 优化本地 Git 数据、重建提交图，或清理过时的远程跟踪分支。
commands-run-garbage-collection = 运行垃圾回收
commands-run-git-garbage-collection = 运行 Git 垃圾回收？
commands-git-may-remove-unreachable-objects-according = Git 可能会按配置的过期时间删除不可达的对象。命名分支、标签和贮藏条目仍然可用。
commands-run-maintenance = 运行维护
commands-write-commit-graph = 写入提交图
commands-fetch-and-prune-remotes = 获取并修剪远程
commands-add-a-remote-before-fetching-history = 获取历史前请先添加远程。
commands-fetch-500-more-commits = 再获取 500 个提交
commands-fetch-all-history = 获取全部历史
commands-download-filtered-objects = 下载被过滤的对象
commands-this-repository-already-has-complete-history = 此仓库已有完整历史。
commands-choose-how-much-to-download-full = 选择要下载多少。完整历史或被过滤的对象可能很大。
commands-no-discarded-changes-to-recover = 没有可恢复的已放弃更改。
commands-backup = 备份
commands-recover-discarded-changes = 恢复已放弃的更改
commands-restores-the-files-and-staging-from = 从此备份恢复文件和暂存状态。如果与当前更改重叠，Git 可能会拒绝恢复或报告冲突。
commands-restore = 恢复
commands-after = 之后
commands-before = 之前
commands-compare = 比较
commands-compare-two-versions-of-a-series = 比较一系列提交的两个版本，例如变基前后。
commands-no-commits-to-compare = 没有可比较的提交。
commands-compare-commit-ranges-2 = 比较提交范围：{ $before } → { $after }
commands-search-the-last-200-entries = 搜索最近 200 条记录
commands-pattern-for-example-psd-or-assets = 模式（例如 *.psd 或 assets/**）
commands-track = 跟踪
commands-track-with-git-lfs = 用 Git LFS 跟踪
commands-checking-the-local-cache = 正在检查本地缓存...
commands-git-lfs-cache = Git LFS 缓存
commands-git-lfs-found-no-cached-objects = Git LFS 没有找到可清理的缓存对象。
commands-git-lfs-found-cached-totaling-older =
    { $path }

    Git LFS 找到 { $count } 个缓存对象，共 { $size }。较早的修订可能需要重新下载这些文件。
commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } 没有可用于验证这些备份的 Git LFS 批量端点。你可以在这里查看缓存。
commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    清理缓存前，Git LFS 会检查每个候选对象是否都已备份到 { $remote }。如果验证失败，清理会停止。
commands-review-git-lfs-cache-cleanup-2 = 审阅 Git LFS 缓存清理
commands-verify-and-prune = 验证并清理
commands-more-actions = 更多操作
commands-reset-to-this-commit = 将 { $branch } 重置到此提交
commands-soft-keep-all-changes = Soft - 保留所有更改
commands-mixed-keep-working-copy-but-reset = Mixed - 保留工作副本，但重置索引
commands-hard-discard-all-changes = Hard - 放弃所有更改
commands-reset-to-this-commit-2 = 将 { $branch } 重置到此提交？
commands-hard-reset-throws-away-all-uncommitted = 硬重置会丢弃所有未提交的更改。“撤销”可以把分支移回原处，但无法恢复已丢弃的工作。
commands-reset-hard = 硬重置
commands-fast-forward-to = 将 { $branch } 快进到 { $to }
commands-merge-into-2 = 将 { $branch } 合并到 { $into }
commands-rebase-onto = 将 { $branch } 变基到 { $onto }
commands-push-2 = 推送 { $branch }
commands-move-to-without-a-merge-commit = 将 { $branch } 移到 { $to }，不创建合并提交。
commands-merge-into-git-fast-forwards-when = 将 { $branch } 合并到 { $into }。可以快进时 Git 会快进。
commands-replay-s-commits-on-top-of = 在 { $onto } 之上重放 { $branch } 的提交。
commands-send-to-its-configured-push-destination = 将 { $branch } 发送到其配置的推送目标。
commands-runs-in = { " " }在 { $worktree } 中运行。
commands-checks-out-in-this-worktree = { " " }在此工作树中检出 { $branch }。
commands-updates-the-current-worktree = { " " }更新当前工作树。
commands-one-of-the-selected-refs-is = 所选引用中有一个已不可用。
commands-one-of-the-selected-branches-changed = 所选分支中有一个已更改。请查看当前分支后重试。
commands-check-out-or-first-to-merge = 请先检出 { $target } 或 { $source }，再合并或变基它们。
commands-start-a-pull-request-from-into = 发起从 { $source } 到 { $into } 的拉取请求
commands-open-the-pull-request-form-with = 打开拉取请求表单，并选中这些分支。
commands-branch-actions-2 = 分支操作…
commands-checkout-2 = 检出 { $name }
commands-open-worktree-for = 打开 { $name } 的工作树
commands-squash-merge-into = 将 { $branch } 压缩合并到 { $into }
commands-interactive-rebase-onto = 将 { $branch } 交互式变基到 { $onto }
commands-push-3 = 推送 { $name }
commands-compare-with-upstream-2 = 与上游比较 · { $upstream }
commands-pull-fast-forward-only = 拉取 { $name }（仅快进）
commands-start-a-pull-request-from = 从 { $name } 发起拉取请求
commands-the-hosting-service = 托管服务
commands-view-pull-request-on = 在 { $host } 上查看拉取请求 #{ $number }
commands-copy-link-for-pull-request = 复制拉取请求 #{ $number } 的链接
commands-explain-branch-changes-preview = 解释分支更改（预览）
commands-set-upstream-now-deleted = 设置上游（当前为 { $upstream }，已删除）
commands-set-upstream-now = 设置上游（当前为 { $upstream }）
commands-create-worktree-from = 从 { $name } 创建工作树
commands-rename-commit = 重命名提交
commands-create-tag-here = 在此处创建标签
commands-remove-worktree-and-delete = 移除工作树并删除 { $name }…
commands-delete = 删除 { $name }
commands-delete-2 = 删除 { $n }？
commands-delete-3 = 删除
commands-the-branch-label-is-removed-you = 分支标签将被移除。你可以用“撤销”撤回此操作。
commands-delete-and = 删除 { $branch } 和 { $upstream }…
commands-delete-and-2 = 删除 { $branch } 和 { $upstream }？
commands-the-local-branch-is-removed-undo = 本地分支将被移除（“撤销”可以恢复），{ $upstream } 将从远程服务器上删除，对所有人生效。
commands-delete-both = 全部删除
commands-delete-from-the-remote = 从远程删除 { $branch }？
commands-this-removes-the-branch-on-the = 这会从远程服务器上删除该分支，对所有人生效。
commands-hide-in-the-graph = 在图中隐藏
commands-show-in-the-graph = 在图中显示
commands-solo = 单独显示
commands-stop-soloing-this-branch = 停止单独显示此分支
commands-pin-to-left = 固定到左侧
commands-unpin-from-left = 从左侧取消固定
commands-stop-soloing-all-branches = 停止单独显示所有分支
commands-copy-branch-name = 复制分支名称
commands-copy-commit-sha = 复制提交 SHA
commands-copy-link-to-branch = 复制分支链接
commands-checkout-the-commit-at = 检出 { $name } 所在的提交
commands-stop-solo = 停止单独显示
commands-show-annotation = 显示附注
commands-this-tag-has-no-annotation = 此标签没有附注。
commands-push-to-remote = 将 { $name } 推送到远程
commands-delete-from-remote = 从远程删除 { $name }
commands-delete-from = 从 { $remote } 删除 { $tag }？
commands-delete-remote-tag = 删除远程标签
commands-this-deletes-the-tag-on-the = 这会从远程删除该标签，对所有人生效。你的本地标签会保留。
commands-delete-locally = 在本地删除 { $name }
commands-copy-tag-name = 复制标签名称
commands-copy-link-to-this-tag = 复制此标签的链接
commands-cherry-pick-commit = 拣选提交
commands-revert-commit = 还原提交
commands-relative-to-parent = 相对于父提交 { $number }：{ $sha }{ $summary }
commands-relative-to-parent-2 = { $action }（相对于父提交 { $number }）？
commands-cherry-pick-merge-against-parent = 应用该合并相对于父提交 { $number }（{ $parent }）的更改。
commands-revert-merge-against-parent = 撤销该合并相对于父提交 { $number }（{ $parent }）的更改。
commands-cherry-pick = 拣选
commands-revert = 还原
commands-bisect = 二分查找
commands-mark-this-commit-good = 将此提交标记为好
commands-mark-this-commit-bad = 将此提交标记为坏
commands-skip-this-commit = 跳过此提交
commands-start-bisect-here-bad = 从此处开始二分查找（坏）
commands-known-good-commit-branch-or-tag = 已知良好的提交、分支或标签
commands-start-bisect = 开始二分查找
commands-squash-commits = 压缩 { $count } 个提交
commands-cherry-pick-commits = 拣选 { $count } 个提交
commands-checkout-branch = 检出分支
commands-checkout-this-commit-detached-head = 检出此提交（分离头指针）
commands-this-commit = 此提交
commands-create-worktree-from-2 = 从以下位置创建工作树
commands-create-annotated-tag-here = 在此处创建附注标签
commands-copy-commit-message = 复制提交说明
commands-copy-link-to-this-commit = 复制此提交的链接
commands-create-fixup-commit-for-this-commit = 为此提交创建修正提交
commands-commit-the-currently-staged-changes-as = 将当前已暂存的更改提交为“{ $summary }”的修正提交？
commands-create-fixup = 创建修正
commands-create-fixup-commit = 创建修正提交
commands-rebase-onto-this-commit = 将 { $branch } 变基到此提交
commands-edit-commit-history = 编辑提交历史
commands-create-patch-from-commit = 从提交创建补丁
commands-share-a-private-patch = 分享私有补丁
commands-push-and-start-a-pull-request = 推送 { $branch } 并发起拉取请求
commands-compare-commit-against-working-directory = 将提交与工作目录比较
commands-copy-branch-name-2 = 复制分支名称：{ $name }
commands-pin-to-left-2 = 固定到左侧：{ $name }
commands-unpin-from-left-2 = 从左侧取消固定 { $name }
commands-solo-2 = 单独显示：{ $name }
commands-select-a-commit-on-the-checked = 选择当前检出分支上的提交
commands-interactive-rebase-children-of = 交互式变基 { $sha } 的 { $count } 个子提交
commands-interactive-rebase-from-here = 从此处交互式变基 { $branch }
commands-recompose-commits-with-ai = 用 AI 从此处重新组合 { $count } 个提交
commands-squash-into-the-commit-below = 压缩到下方的提交
commands-drop-commit = 丢弃提交
commands-move-commit-up = 上移提交
commands-move-commit-down = 下移提交
commands-apply-stash = 应用贮藏
commands-create-branch-from-stash-2 = 从贮藏创建分支…
commands-edit-stash-message = 编辑贮藏说明
commands-stash-message = 贮藏说明
commands-delete-stash = 删除贮藏
commands-delete-this-stash = 删除此贮藏？
commands-copy-stash-sha = 复制贮藏 SHA
commands-apply-stashed-file = 应用贮藏的文件
commands-restore-file-from-this-commit = 从此提交恢复文件
commands-replace-in-the-working-folder-with = 用 { $sha } 中的版本替换工作目录中的 { $file }？它当前的更改会保存为备份，你可以从“操作”中恢复。
commands-restore-this-file = 恢复此文件？
commands-unstage = 取消暂存
commands-stage = 暂存
commands-stash-file = 贮藏文件
commands-discard-changes = 放弃更改
commands-discard-unstaged-changes-to-the-rename = 放弃对 { $file } 的未暂存更改？重命名仍保持暂存。你可以撤销此操作。
commands-discard-all-changes-to-you-can = 放弃对 { $file } 的所有更改？你可以撤销此操作。
commands-discard = 放弃
commands-discard-changes-2 = 放弃更改？
commands-ignore-this-file = 忽略此文件
commands-ignore-all-files-in = 忽略“{ $folder }”中的所有文件
commands-ignore-all-files-with-extension = 忽略所有扩展名为 { $extension } 的文件
commands-ignore = 忽略
commands-ignore-and-stop-tracking = 忽略并停止跟踪
commands-track-files-with-git-lfs = 用 Git LFS 跟踪 { $extension } 文件
commands-create-patch-from-file-changes = 从文件更改创建补丁
commands-delete-file = 删除文件
commands-delete-file-2 = 删除文件
commands-delete-this-file = 删除此文件？
commands-permanently-delete-from-the-working-directory = 从工作目录中永久删除 { $file }？未暂存或未跟踪的内容将丢失。已暂存的更改会保留。
commands-lock-file = 锁定文件
commands-unlock-file = 解锁文件
commands-track-this-extension-and-require-a = 跟踪此扩展名并要求锁定
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = 在外部差异工具中打开
commands-open-in-external-merge-tool = 在外部合并工具中打开
commands-copy-file-path = 复制文件路径
commands-stage-files =
    { $count ->
       *[other] 暂存 { $count } 个文件
    }
commands-unstage-files =
    { $count ->
       *[other] 取消暂存 { $count } 个文件
    }
commands-stash-files =
    { $count ->
       *[other] 贮藏 { $count } 个文件
    }
commands-discard-changes-to-files =
    { $count ->
       *[other] 放弃 { $count } 个文件的更改
    }
commands-discard-all-changes-to-files =
    { $count ->
       *[other] 要放弃 { $count } 个文件的所有更改吗？此操作可以撤销。
    }
commands-delete-files =
    { $count ->
       *[other] 删除 { $count } 个文件
    }
commands-delete-these-files = 要删除这些文件吗？
commands-permanently-delete-files =
    { $count ->
       *[other] 要从工作目录中永久删除 { $count } 个文件吗？
    }
commands-delete-files-2 = 删除文件
commands-copy-file-paths = 复制文件路径
commands-copy-file-contents-to-clipboard = 将文件内容复制到剪贴板
commands-open-in = 在 { $editor } 中打开
commands-open-file-in-default-program = 用默认程序打开文件
commands-file-history-2 = 文件历史
commands-containing-folder-history = 所在文件夹的历史
commands-repo-actions = 仓库操作
commands-navigation = 导航
commands-command-palette = 命令面板
commands-ui = 界面
commands-fetch-all = 全部获取
commands-pull = 拉取
commands-push = 推送
commands-create-branch = 创建分支
commands-checkout = 检出
commands-switch-branch = 切换分支
commands-branch-actions = 分支操作
commands-merge-rebase-fast-forward-compare-branches = 合并 变基 快进 比较 分支 拖放
commands-create-tag = 创建标签
commands-stash = 贮藏
commands-stash-and-keep-staged-changes = 贮藏并保留已暂存的更改
commands-stash-untracked-files-only = 仅贮藏未跟踪的文件
commands-pop-stash = 弹出贮藏
commands-stage-all-changes = 暂存所有更改
commands-unstage-all-changes = 取消暂存所有更改
commands-discard-all-changes = 放弃所有更改
commands-reset-hard-all = 硬重置 全部
commands-undo = 撤销
commands-redo = 重做
commands-focus-commit-message = 聚焦提交说明
commands-view-working-directory-changes-wip = 查看 工作目录 更改 WIP
commands-search-commits = 搜索提交
commands-review-commit-ai-context = 审阅提交的 AI 上下文
commands-file-history = 文件历史
commands-history = 历史
commands-blame = 追溯
commands-open-repo-in-vs-code = 在 VS Code 中打开仓库
commands-command-line-console = 命令行 控制台
commands-open-external-terminal = 打开外部终端
commands-folder-explorer-finder = 文件夹 资源管理器 访达
commands-open-in-file-manager = 在文件管理器中打开
commands-open-in-external-diff-merge-tool = 在外部差异/合并工具中打开
commands-configure-gitflow = 配置 Gitflow
commands-configure-lfs = 配置 LFS
commands-initialize-lfs-on-this-repo = 在此仓库中初始化 LFS
commands-prune-lfs-storage = 清理 LFS 存储
commands-review-git-lfs-cache-cleanup = 审阅 Git LFS 缓存清理
commands-configure-commit-signing = 配置提交签名
commands-gpg-ssh-accounts-identity = GPG SSH 账户 身份
commands-add-remote = 添加远程
commands-set-upstream = 设置上游
commands-add-a-new-worktree = 添加新工作树
commands-add-submodule = 添加子模块
commands-compare-commit-ranges = 比较提交范围
commands-repository-maintenance = 仓库维护
commands-go-to-head = 转到 HEAD
commands-go-to-line = 转到行
commands-next-change = 下一处更改
commands-previous-change = 上一处更改
commands-fetch-more-repository-history = 获取更多仓库历史
commands-recover-commits-from-reflog = 从引用日志恢复提交
commands-clean-up-local-branches = 清理本地分支
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello 连接
commands-integrations = 集成
commands-sparse-checkout = 稀疏检出
commands-new-tab = 新建标签页
commands-close-tab = 关闭标签页
commands-reopen-closed-tab = 重新打开关闭的标签页
commands-open-tabs-list = 打开标签页列表
commands-jump-to-the-next-open-tab = 跳到下一个打开的标签页
commands-jump-to-the-previous-open-tab = 跳到上一个打开的标签页
commands-move-tab-left = 标签页左移
commands-reorder-rearrange = 重新排序 排列
commands-move-tab-right = 标签页右移
commands-select-tab-1 = 选择标签页 1
commands-select-tab-2 = 选择标签页 2
commands-select-tab-3 = 选择标签页 3
commands-select-tab-4 = 选择标签页 4
commands-select-tab-5 = 选择标签页 5
commands-select-tab-6 = 选择标签页 6
commands-select-tab-7 = 选择标签页 7
commands-select-tab-8 = 选择标签页 8
commands-select-tab-9 = 选择标签页 9
commands-open-repo = 打开仓库
commands-search-for-a-repository-to-open = 搜索要打开的仓库
commands-clone-repo = 克隆仓库
commands-init-repo = 初始化仓库
commands-initialize-create = 初始化 创建
commands-open-workspaces = 打开工作区
commands-manage-workspaces = 管理工作区
commands-workspace-group-repositories-create-delete-expor = 工作区 分组 仓库 创建 删除 导出
commands-open-repo-management = 打开仓库管理
commands-repositories-favorites-recent-fetch-all-pull = 仓库 收藏 最近 全部获取 全部拉取
commands-open-favorite-repo-1 = 打开收藏的仓库 1
commands-open-favorite-repo-2 = 打开收藏的仓库 2
commands-open-favorite-repo-3 = 打开收藏的仓库 3
commands-open-favorite-repo-4 = 打开收藏的仓库 4
commands-open-favorite-repo-5 = 打开收藏的仓库 5
commands-open-favorite-repo-6 = 打开收藏的仓库 6
commands-open-favorite-repo-7 = 打开收藏的仓库 7
commands-open-favorite-repo-8 = 打开收藏的仓库 8
commands-open-favorite-repo-9 = 打开收藏的仓库 9
commands-toggle-command-palette = 切换命令面板
commands-toggle-left-panel = 切换左侧面板
commands-toggle-commit-details-panel = 切换提交详情面板
commands-in-app-terminal-command-line-console = 内置终端 命令行 控制台
commands-toggle-terminal-panel = 切换终端面板
commands-new-terminal-tab = 新建终端标签页
commands-close-terminal-tab = 关闭终端标签页
commands-next-terminal-tab = 下一个终端标签页
commands-previous-terminal-tab = 上一个终端标签页
commands-select-terminal-tab-1 = 选择终端标签页 1
commands-select-terminal-tab-2 = 选择终端标签页 2
commands-select-terminal-tab-3 = 选择终端标签页 3
commands-select-terminal-tab-4 = 选择终端标签页 4
commands-select-terminal-tab-5 = 选择终端标签页 5
commands-select-terminal-tab-6 = 选择终端标签页 6
commands-select-terminal-tab-7 = 选择终端标签页 7
commands-select-terminal-tab-8 = 选择终端标签页 8
commands-select-terminal-tab-9 = 选择终端标签页 9
commands-increase-zoom = 放大
commands-decrease-zoom = 缩小
commands-reset-zoom = 重置缩放
commands-toggle-toolbar-labels = 切换工具栏标签
commands-toggle-menus-in-title-bar = 切换标题栏中的菜单
commands-switch-theme = 切换主题
commands-switch-to-profile = 切换到个人资料
commands-keyboard-shortcuts = 键盘快捷键
commands-preferences-options = 偏好设置 选项
commands-settings = 设置
commands-activity-log = 活动日志
commands-logs = 日志
commands-filter-the-left-panel = 筛选左侧面板
commands-toggle-full-screen = 切换全屏
commands-global = 全局
commands-repository = 仓库
commands-terminal = 终端
commands-open-a-repository-first = 请先打开一个仓库
commands-open-a-files-changes-first = 请先打开一个文件的更改
commands-external-comparison-of-saved-commits-ranges = 无法对已保存的提交、范围和贮藏进行外部比较。请对此选择使用应用内的差异视图。
commands-there-is-no-favorite-repository = 没有第 { $number } 个收藏的仓库。
commands-editor-ide = { $group } 编辑器 IDE
commands-open-repo-in = 在 { $name } 中打开仓库
commands-local-branch = 本地分支
commands-remote-branch = 远程分支
commands-tag = 标签
commands-current-choice = 当前
commands-workspace = 工作区
commands-workspace-repositories = { $count } 个仓库
commands-local = 本地
commands-remote = 远程
commands-branches = 分支
commands-tags = 标签
commands-files = 文件
commands-search-for-commands-and-actions-e = 搜索命令和操作（例如：打开仓库）
commands-search-for-a-branch-to-checkout = 搜索要检出的分支
commands-choose-the-source-branch = 选择来源分支
commands-choose-the-target-branch-or-tag = 选择目标分支或标签
commands-search-for-a-file-to-view = 搜索文件以查看其历史 / 追溯
commands-search-for-a-file-to-view-2 = 搜索文件以查看谁改了什么（即追溯）
commands-search-for-a-theme-to-switch = 搜索要切换的主题
commands-search-for-a-profile-to-switch = 搜索要切换的个人资料
commands-search-for-a-workspace-to-open = 搜索要打开的工作区
commands-loading-files = 正在加载文件…
commands-no-matches = 没有匹配项
commands-filter-shortcuts-f = 筛选快捷键（{ $menu } + F）
commands-preview-default-for = 预览 { $command } 的默认值
commands-reset = 重置
commands-press-keys = 请按键…
commands-click-then-press-the-new-keys = 点击后按下新的按键（Esc 取消，Backspace 删除）
commands-same-scope-conflict = 同一范围内冲突
commands-context-overlap = 上下文重叠
commands-available-throughout-gitcraft-including-its-text = 在 GitCraft 的任何位置可用，包括其文本框。
commands-available-throughout-gitcraft-when-a-text = 在 GitCraft 的任何位置可用，文本框有焦点时除外。
commands-requires-an-open-repository-editor-shortcuts = 需要打开一个仓库。当编辑器所在面板处理该按键时，编辑器快捷键优先。
commands-controls-the-built-in-terminal-for = 控制当前仓库的内置终端。
commands-also-assigned-to =
    { $scope }
    { $hint }

    同时分配给
    { $others }
commands-no-shortcut = 无快捷键
commands-default = 默认 · { $shortcut }
commands-restore-default = 恢复默认
commands-cancel = 取消
commands-default-also-assigned-to = 默认值也分配给了 { $overlaps }
commands-built-in = 内置
commands-select-a-graph-row = 选择图中的一行
commands-stage-or-unstage-the-file-in = 在差异中暂存或取消暂存文件
commands-save-file-edits = 保存文件编辑
commands-custom-shortcuts-need-ctrl-alt-or = 自定义快捷键需要包含 Ctrl、Alt 或平台修饰键（或 F 键）。
# Keys in the keyboard shortcuts list; translate only "or".
commands-arrow-keys-or-j-k = ↑ / ↓ 或 J / K
# The Home and End keys, named as the keyboard labels them.
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = 选择图中已加载的第一行或最后一行
commands-clear-the-graph-selection-or-close = 清除图中的选择或关闭当前视图
commands-commit-from-the-summary-or-description = 从摘要或描述中提交
commands-discard-review-details =
    { $prompt }

    { $items }
commands-discard-inverse-preview =
    将应用到 { $file } 的更改（+ 表示恢复一行，- 表示删除一行）

    { $changes }
commands-discard-preview-limited = 预览已截短。操作将应用于整个选区。
commands-select-the-line-in-the-file-editor = 在文件编辑器中选择当前行，再按一次选择下一行
commands-insert-a-line-below-or-above-in-the = 在文件编辑器中在下方或上方插入一行
commands-indent-or-outdent-lines-in-the-file = 在文件编辑器中增加或减少行缩进
commands-expand-or-shrink-the-selection-in-the = 在文件编辑器中扩大或缩小选择范围
commands-discard-inverse-with-mode =
    丢弃 { $file } 中的这些行也会撤销以下文件模式更改。
    { $mode }

    要恢复 (+) 或删除 (-) 的行
    { $changes }
