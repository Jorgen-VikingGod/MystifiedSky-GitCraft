# Simplified Chinese. A message missing here shows in English. See docs/TRANSLATING.md.

hosting-check-permissions-or-reconnect = 请检查权限或重新连接
hosting-connection-check-failed = 连接检查失败
hosting-some-results-are-unavailable = 部分结果不可用
hosting-results-unavailable = 结果不可用
hosting-changes-requested = 已请求更改
hosting-review-needed = 需要审查
hosting-checks-blocked = 检查受阻
hosting-merge-blocked = 合并受阻
hosting-ready = 就绪
hosting-drafts = 草稿
hosting-status-unavailable = 状态不可用
hosting-unknown-repository = 未知仓库
hosting-reviewer-unavailable = 审查者不可用
hosting-no-reviewers-requested = 未请求审查者
hosting-pull-request-stack = 拉取请求堆栈 · #{ $number }
hosting-dependents = 依赖项
hosting-parent = 父级
hosting-review-base-change = 审阅基础分支更改…
hosting-close = 关闭
hosting-the-pull-request-changed-refresh-launchpad = 拉取请求已更改。请刷新 Launchpad 并重新查看其堆栈。
hosting-change-the-base-of-pull-request = 更改拉取请求 #{ $number } 的基础分支？
hosting-source-current-base-new-base =
    { $title }

    源 · { $source }
    { $source_sha }

    当前基础分支 · { $current_base }
    { $current_base_sha }

    新基础分支 · { $requested_base }
    { $requested_base_sha }
hosting-change-base = 更改基础分支
hosting-pull-request-base-updated = 拉取请求的基础分支已更新。
hosting-github-accepted-the-base-update-launchpad = GitHub 已接受基础分支更新。Launchpad 正在刷新当前分支的末端。
hosting-saved-views = 已保存的视图
hosting-save-current-view = 保存当前视图…
hosting-rename = 重命名 { $name }
hosting-delete = 删除 { $name }
hosting-delete-the-saved-launchpad-view = 删除已保存的 Launchpad 视图“{ $name }”？
hosting-delete-saved-view = 删除已保存的视图
hosting-delete-view = 删除视图
hosting-rename-view = 重命名视图
hosting-save-view = 保存视图
hosting-view-name = 视图名称
hosting-a-saved-view-already-uses-this = 已有保存的视图使用此名称。
hosting-this-saved-view-is-no-longer = 此保存的视图已不可用。
hosting-use-up-to-48-characters-on = 请使用不超过 48 个字符的单行文本。
hosting-merged = 已合并 #{ $number }
hosting-its-pull-request-was-merged-click = 其拉取请求已合并。点击打开。
hosting-this-repositorys-remote-is-outside-the = 此仓库的远程不属于已配置的托管服务。
hosting-loading = 正在加载…
# A section heading in the left panel for GitLab, in capitals where the language has them.
hosting-merge-requests-heading = 合并请求
# A section heading in the left panel.
hosting-pull-requests-heading = 拉取请求
hosting-start-a-pull-request = 发起拉取请求
hosting-closed = 已关闭
hosting-created-by-me = 我创建的
hosting-merged-2 = 已合并
hosting-open = 打开
hosting-review-requested = 已请求审查
# Tooltip on a pull request in the left panel: its source and target branches, then who opened it.
hosting-pull-request-tip =
    { $source } → { $target }
    创建者：{ $author }
hosting-view-on = 在 { $service } 上查看
hosting-view-pull-request = 查看拉取请求
hosting-load-more-pull-requests = 加载更多拉取请求
hosting-loading-more = 正在加载更多…
# A section heading in the left panel.
hosting-issues-heading = 议题
hosting-no-matching-pull-requests = 没有匹配的拉取请求。
hosting-no-matching-pull-requests-on-the = 已加载的页面中没有匹配的拉取请求。
hosting-view-issue = 查看议题
hosting-start-an-agent-session = 启动代理会话
hosting-create-branch-for-this-issue = 为此议题创建分支
hosting-view-issue-in = 在 { $service } 中查看议题
hosting-load-more-issues = 加载更多议题
hosting-no-open-issues = 没有未关闭的议题。
hosting-branch-name = 分支名称
hosting-create-a-branch-for = 为 { $issue } 创建分支
hosting-create-and-checkout = 创建并检出
# A section heading; the number of checks may follow in brackets.
hosting-checks = 检查
hosting-loading-checks = 正在加载检查…
hosting-no-checks-were-reported = 没有报告任何检查。
hosting-refresh-checks = 刷新检查
hosting-this-branchs-remote-is-outside-the = 此分支的远程不属于已配置的托管服务。
hosting-close-esc = 关闭（Esc）
hosting-open-in-browser = 在浏览器中打开
hosting-server-default = 服务器默认
hosting-merge-without-squashing = 合并但不压缩
hosting-merge-commit = 合并提交
hosting-squash-and-merge = 压缩并合并
hosting-rebase-and-merge = 变基并合并
hosting-fast-forward = 快进
hosting-rebase-with-merge-commit = 变基并创建合并提交
hosting-merge = 合并
hosting-draft-pull-requests-cannot-be-merged = 草稿拉取请求无法合并。
# Followed by the source branch, the word "into" and the target branch.
hosting-wants-to-merge = 请求合并
# Between two branch names drawn as pills: <source branch> into <target branch>.
hosting-into-target-branch = 到
# Before how long ago the pull request was updated, which is drawn after it in another color.
hosting-updated = · 更新于
hosting-draft = 草稿
hosting-check-out-this-pull-request-s = 以分离头指针模式检出此拉取请求的源提交
hosting-checkout = 检出 { $source }
hosting-merge-pull-request = 合并拉取请求
hosting-server-default-strategy = 服务器默认策略
hosting-merge-2 = 合并 #{ $number }？
hosting-this-merges-into-on-the-server = 这会在服务器上将 { $source } 合并到 { $target }（{ $method }）。
hosting-refresh-merge-status = 刷新合并状态
hosting-delete-remote-source-branch = 删除远程源分支
hosting-delete-local-source-branch = 删除本地源分支
hosting-squash-commit-message = 压缩提交说明
hosting-leave-blank-to-use-the-server = 留空则使用服务器默认值
hosting-the-hosting-service-did-not-provide = 托管服务没有提供可用的合并方式。请在浏览器中查看。
hosting-no-description = 无描述。
# The heading above the comments of a pull request or issue.
hosting-comments-heading = 评论
hosting-leave-a-comment = 发表评论
hosting-comment = 评论
hosting-loading-comments = 正在加载评论…
hosting-no-comments-yet = 还没有评论。
hosting-load-more-comments = 加载更多评论
hosting-retry = 重试
hosting-review = 审查
hosting-loading-review = 正在加载审查…
hosting-no-reviewers-requested-2 = 未请求审查者。
hosting-requested-reviewers = 已请求的审查者 · { $reviewers }
hosting-comma-separated-usernames = 用逗号分隔的用户名
hosting-request-review = 请求审查
hosting-review-message = 审查意见
hosting-approve = 批准
hosting-request-changes = 请求更改
hosting-choose-a-file = 选择文件
hosting-changed-file = 已更改的文件
hosting-select-this-line-for-an-inline = 选择此行添加行内评论
hosting-showing-the-first-1-500-diff = 仅显示前 1,500 行差异。请在浏览器中打开拉取请求以审查后面的行。
# $side is RIGHT for the new version of the file, LEFT for the old one.
hosting-comment-on-line =
    { $side ->
        [RIGHT] 评论第 { $number } 行（新）
       *[other] 评论第 { $number } 行（旧）
    }
hosting-inline-comment = 行内评论
hosting-post-inline-comment = 发布行内评论
# After the author of a review comment on a line of code.
hosting-comment-line-number = · 第 { $line } 行
hosting-review-updated = 审查已更新。
hosting-the-repository-s-destination-remote-changed = 仓库的目标远程已更改。请重新打开拉取请求。
hosting-delete-merged-source-local = 如果 { $branch } 仍与已合并的提交一致，要从此克隆中删除它吗？
hosting-delete-merged-source-remote = 如果 { $branch } 仍与已合并的提交一致，要从源仓库中删除它吗？
hosting-delete-branch = 删除分支
hosting-delete-merged-branch = 删除已合并的分支？
hosting-the-hosting-service-did-not-return = 托管服务没有返回经过验证的 HTTPS 源仓库。
hosting-the-source-branch-name-is-invalid = 源分支名称无效。
hosting-could-not-confirm-that-is-safe = 无法确认可以安全地从 { $repository } 删除 { $source }。
hosting-deleted-from-the-source-repository = 已从源仓库删除 { $name }
hosting-issue = 议题
hosting-this-issue-is-no-longer-open = 此议题已不再打开。
# Followed by the author's name.
hosting-opened-by = 创建者
hosting-this-pull-request-stacks-on-so = 此拉取请求堆叠在 #{ $number }（{ $title }）之上，因此其目标是 { $source }。
hosting-no-template = 无模板
hosting-choose-a-pull-request-template = 选择拉取请求模板
hosting-continue = 继续
hosting-template = 模板
hosting-into-branch = 目标分支
hosting-title = 标题
hosting-description = 描述
hosting-create-as-a-draft = 创建为草稿
hosting-the-branch-is-pushed-first-if = 如果远程还没有此分支，会先推送它。
hosting-start-a-pull-request-from = 从 { $branch } 发起拉取请求
hosting-write-with-ai = 用 AI 撰写
hosting-create-pull-request = 创建拉取请求
hosting-creating-pull-request = 正在创建拉取请求…
hosting-created = 已创建 #{ $number }：{ $title }
hosting-check-out-pull-request = 检出拉取请求 #{ $number }？
hosting-gitcraft-will-check-out-the-pull =
    GitCraft 将以分离头指针模式在以下位置检出此拉取请求的源提交：
    { $path }
hosting-check-out = 检出
hosting-the-selected-repository-is-no-longer = 所选仓库已不再打开。
hosting-open-the-pull-request-s-destination = 检出前，请先在 GitCraft 中打开此拉取请求的目标仓库。
hosting-launchpad = Launchpad
hosting-refresh = 刷新
hosting-refreshing = 正在刷新…
hosting-local-work = 本地工作
hosting-all = 全部
hosting-issues = 议题
hosting-pull-requests = 拉取请求
hosting-search-title-repository-person-label-or = 搜索标题、仓库、人员、标签或编号
hosting-clear = 清除
hosting-all-providers = 所有提供商
hosting-authored-by-me = 我创建的
hosting-review-requested-from-me = 请求我审查的
hosting-assigned-to-me = 分配给我的
hosting-any-role = 任意角色
hosting-all-workspaces = 所有工作区
hosting-by-attention = 按关注程度
hosting-by-repository = 按仓库
hosting-by-reviewer = 按审查者
hosting-flat-list = 平铺列表
hosting-comfortable = 宽松
hosting-compact = 紧凑
hosting-back-to-active = 返回活跃项
hosting-snoozed = 已暂缓（{ $count }）
hosting-some-workspace-repositories-could-not-be = 无法读取工作区中的部分仓库。请刷新重试。
hosting-could-not-read-this-workspace-refresh = 无法读取此工作区。请刷新重试。
hosting-matching-workspace-repositories = 正在匹配工作区仓库...
hosting-loaded-results-shown = 已加载 { $total } 个结果，显示 { $shown } 个
hosting-connect-a-hosting-or-issue-tracking = 连接托管或议题跟踪账户，即可在此查看你的拉取请求和议题。
hosting-open-accounts = 打开账户
hosting-retrying = 正在重试…
hosting-retry-2 = 重试 { $service }
hosting-account-settings = 账户设置
hosting-no-snoozed-items-match-this-view = 没有与此视图匹配的暂缓项。
hosting-loading-results = 正在加载结果…
hosting-no-loaded-results-match-these-filters = 没有已加载的结果与这些筛选条件匹配。
hosting-some-connected-services-could-not-return = 部分已连接的服务无法返回结果。
hosting-no-open-issues-assigned-to-you = 没有分配给你的未关闭议题。
hosting-nothing-needs-you-right-now = 目前没有需要你处理的事项。
hosting-view-pull-request-stack = 查看拉取请求堆栈
hosting-checks-passed = 检查已通过
hosting-checks-pending = 检查等待中
hosting-checks-failed = 检查失败
hosting-checks-unavailable = 检查不可用
hosting-open-check-details = { $checks } · 打开检查详情
hosting-issue-actions = 议题操作
hosting-pull-request-actions = 拉取请求操作
hosting-copy-link = 复制链接
hosting-open-in-browser-2 = 在浏览器中打开
hosting-open-pull-request = 打开拉取请求
hosting-check-out-2 = 检出…
hosting-view-stack = 查看堆栈
hosting-move-to-active = 移到活跃项
hosting-unpin = 取消固定
hosting-pin = 固定
hosting-snooze-for-24-hours = 暂缓 24 小时
hosting-snooze-for-7-days = 暂缓 7 天
hosting-snooze-until-updated = 暂缓到有更新为止
hosting-pinned-pull-requests = 已固定的拉取请求
hosting-pinned-issues = 已固定的议题
hosting-pull-requests-2 = 拉取请求
hosting-pull-requests-3 = { $repository } 的拉取请求
# A heading in the Launchpad above the issues of one repository.
hosting-repository-issues = { $repository } 的议题
hosting-issues-assigned-to-you = 分配给你的议题
hosting-checking-account-connections = 正在检查账户连接…
hosting-loading-results-from-connected-services = 正在从已连接的服务加载结果…
hosting-looking-for-a-matching-repository = 正在查找匹配的仓库…
hosting-load-more-results = 加载更多结果
hosting-could-not-load-all-launchpad-results = { $service } 无法加载全部 Launchpad 结果。
hosting-connect-an-integration = 连接集成
hosting-select-an-integration = 选择集成
hosting-is-in-draft = { $repository }#{ $number } 是草稿
hosting-no-pull-requests = 没有拉取请求
hosting-reviewed-file = 标记为已审查
hosting-saved-review-count = 此个人资料中已审查 { $reviewed } 个文件，共加载 { $total } 个文件
