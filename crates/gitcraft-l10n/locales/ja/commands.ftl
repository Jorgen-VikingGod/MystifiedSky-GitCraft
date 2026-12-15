commands-select-a-commit-before-creating-a = タグを作成する前にコミットを選択します。
commands-git-signs-all-tags = Git はすべてのタグに署名します
commands-git-signs-annotated-tags = Git は注釈付きタグに署名します
commands-git-tag-signing-is-off = Git タグ署名はオフ
commands-gits-default-key = Git のデフォルト鍵

commands-commit-signing-on-open =
    コミット { $sha }
    { $summary }

    開いているものへの署名 · { $signing }

commands-the-local-branch-is-no-longer = ローカルブランチ { $name } は利用できなくなりました。
commands-has-no-upstream-branch-configured = { $name }は上流のブランチを設定していません。
commands-the-upstream-is-missing-locally-fetch = アップストリーム { $upstream } がローカルに見つかりません。リモートからフェッチするか、ブランチのアップストリームを更新してください。
commands-unresolved-gitlink-conflict = 未解決の gitlink コンフリクト
commands-no-checkout = チェックアウトなし
commands-checkout-has-local-changes = チェックアウトにローカル変更があります
commands-checkout-is-clean = チェックアウトはクリーン
commands-checkout-status-unavailable = チェックアウトステータスが利用できません

commands-path-configured-url-recorded-in-parent =
    パス { $file }
    設定されたURL { $url }

    親HEADに記録されています { $recorded }
    親インデックスにステージ済みファイル { $staged }
    チェックアウト済み { $checked_out }
    { $status }

commands-submodule-details = サブモジュールの詳細
commands-leave-empty-to-inspect-only = 確認のみのために空欄
commands-new-remote-url = 新しいリモート URL
commands-close = 閉じる
commands-review-url-change = URL 変更を見直す
commands-git-will-also-synchronize-the-remote = Git はこの登録されたサブモジュールのリモート URL も同期します。
commands-git-will-use-the-new-url = Git は次回このサブモジュールを初期化するときに新しい URL を使用します。

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    現在
    { $url }

    新規
    { $new_url }

    { $sync }
    記録されたリビジョンと作業ファイルはそのまま維持されます。

commands-review-submodule-url-change = サブモジュール URL の変更を見直す
commands-update-url = 更新 URL
commands-copied-to-clipboard = クリップボードにコピー

commands-name-already-exists =
    { $kind ->
        [branch] { $name }ブランチは既に存在する。
       *[tag] タグ { $name } は既に存在します。
    }

commands-create-branch-2 = ブランチを作成
commands-create-branch-here = ここでブランチを作成
commands-branch-name = ブランチ名
commands-create-annotated-tag = 注釈付きタグを作成
commands-create-tag-2 = タグを作成
commands-reading-the-target-commit-and-tag = ターゲットのコミットとタグ署名の設定を読み込み…
commands-annotation-message = コメントメッセージ
commands-annotation-message-optional = 注釈メッセージ (オプション)
commands-tag-name = タグ名
commands-enter-an-annotation-message = 注釈メッセージを入力します。
commands-new-branch-name = 新しいブランチ名
commands-rename = { $name } の名前変更
commands-rename-2 = 名前を変更
commands-create-branch-from-stash = スタッシュからブランチを作成
commands-stash-changes-and-keep-staged = ステージ済みの変更を残してスタッシュ
commands-stash-untracked-files-only-2 = 未追跡ファイルのみをスタッシュ
commands-stash-changes = 変更をスタッシュ
commands-stash-title-optional = スタッシュのタイトル（オプション）
commands-set-an-upstream-branch-before-pulling = 引き出す前にアップストリームブランチを設定します。
commands-choose-the-remote-branch-this-local = このローカルブランチがプルするリモートブランチを選択します。
commands-choose-upstream = 上流を選択
commands-set-an-upstream-branch = アップストリームブランチを設定しますか？
commands-compare-with-upstream = アップストリームと比較
commands-reading-the-local-and-upstream-branch = ローカルブランチとアップストリームブランチの先端を読み込みます。…
commands-fetch-a-remote-to-list-its = リモートをフェッチしてブランチを一覧表示
commands-stop-tracking = 追跡を停止
commands-remote-branch-2 = リモートブランチ
commands-choose-an-upstream-for = { $branch }の上流を選んで
commands-authors = 著者
commands-name-or-email-one-per-line = 名前またはメールアドレス (1行1つ)
commands-committer-date-from-utc = コミット日時の開始日 (UTC)
commands-committer-date-through-utc = コミット日時の終了日 (UTC)
commands-file-or-folder-path = ファイルまたはフォルダのパス
commands-changes-containing = 含む変更
commands-added-or-removed-lines-matching-a = 正規表現に一致する行を追加または削除しました。
commands-added-or-removed-text = 追加または削除されたテキスト
commands-content-search = コンテンツ検索
commands-filter-commit-history = コミット履歴をフィルタ
commands-search-the-selected-branches-across-their = 選択したブランチの全履歴を検索します。一行に一人の作者を入力して、どれかにマッチさせます。
commands-save-filter = フィルタを保存…
commands-enter-at-least-one-history-filter = 保存する前に少なくとも一つの履歴フィルタを入力してください。
commands-saved-filters = 保存されたフィルタ…
commands-apply-filters = フィルタを適用
commands-filter-name = フィルタ名
commands-save-and-apply = 保存して適用
commands-save-history-filter = 履歴を保存するフィルタ
commands-enter-a-filter-name-of-1 = フィルタ名を 1 から 80 文字まで入力してください。
commands-that-name-already-exists-choose-another = その名前は既に存在します。別の名前を選択したり、保存されたフィルタを削除してください。
commands-saved-filter = 保存されたフィルタ
commands-filters-are-saved-for-this-repository = フィルタはこのリポジトリに保存されます。
commands-saved-history-filters = 保存された履歴フィルター
commands-delete-saved-filter = 保存されたフィルタを削除
commands-apply-filter = フィルタを適用
commands-remote-details = リモート詳細· { $name }
commands-reading-remote-destinations = リモートデスティネーションを読み込む…
commands-fetch = フェッチ
commands-tracking-branches = トラッキングブランチ
commands-no-local-branches-track-this-remote = このリモートにはローカルブランチは追跡されていません。
commands-current = 現在
commands-tracks = トラック
commands-missing-locally = ローカルに欠けている
commands-edit-remote = リモートを編集
commands-fetch-url = フェッチURL
commands-name = ネーム
commands-push-url = プッシュ URL
commands-use-gits-configured-default = Git の設定されたデフォルトを使う
commands-save = 保存
commands-enter-a-fetch-url = フェッチ URL を入力します。
commands-remove = { $name } を削除しますか？
commands-remove-2 = 取り除く
commands-the-remote-and-its-remote-tracking = リモートとそのリモート追跡ブランチはこのリポジトリから削除されます。サーバ上の何も変更されません。
commands-create-a-new-branch-from = { $start } から新しいブランチを作成
commands-create-this-as-a-new-branch = チェックアウトしたコミットから新しいブランチとして作成
commands-folder-for-the-worktree = ワークツリーのフォルダ
commands-branch = ブランチ
commands-existing-branch-or-a-new-branch = 既存のブランチまたは新しいブランチ名
commands-a-worktree-is-a-second-working = ワークツリーは、同じリポジトリの2番目の作業フォルダで、独自のブランチがチェックアウトされています。
commands-create-worktree = ワークツリーの作成
commands-checking-the-folder-and-branch = フォルダとブランチをチェック…
commands-worktree-already-exists = ワークツリーは既に存在します
commands-edit-details = 詳細を編集
commands-open-worktree = ワークツリーを開く
commands-lock = ロック
commands-lock-worktree = ワークツリーをロック
commands-message-optional = メッセージ (オプション):
commands-checking-the-folder-and-its-git = フォルダとその Git 状態をチェック…
commands-review-worktree-removal = ワークツリーの削除を確認
commands-could-not-check-worktree = ワークツリーのチェックに失敗しました

commands-this-worktree-is-locked-unlock-it =
    このワークツリーはロックされています。削除する前にワークツリーメニューからロックを解除してください。

    { $path }

commands-worktree-is-locked = ワークツリーはロックされています

commands-the-worktree-folder-is-missing-only =
    ワークツリーフォルダが見つかりません。古い登録のみが削除されます。

    { $path }

commands-the-git-link-is-missing-the =
    Git リンクが欠けています。フォルダとそのファイルは保持されます。

    { $path }

commands-unresolved-conflicts = { " " }· 未解決のコンフリクト

commands-staged-unstaged-untracked-deleting-these-changes =
    ステージ済み { $staged } · 未ステージ { $unstaged } · 未追跡 { $untracked }{ $conflicts }

    これらの変更を削除するには、別途強制削除の確認が必要です。

commands-no-staged-unstaged-or-untracked-changes = ステージされた、ステージされていない、またはトラッキングされていない変更はありません。フォルダとそのファイルは、無視されたファイルを含めて削除されます。
commands-remove-registration = 登録を削除
commands-remove-worktree = ワークツリーの削除
commands-remove-worktree-2 = ワークツリーを削除しますか？

commands-the-branch-will-be-kept =
    { $intro }

    ブランチは保持されます。

commands-also-delete-the-branch = ブランチ { $branch } も削除します。
commands-also-delete-from-the-remote = リモートからも { $upstream } を削除して
commands-save-or-discard-open-editor-changes = 削除する前に、ワークツリー内の開いているエディタの変更を保存または破棄してください。

commands-local-branch-will-also-be-deleted =
    { "" }

    ローカルブランチ { $branch } も削除されます。

commands-remote-branch-will-also-be-deleted = { " " }リモートブランチ { $remote_branch } も削除されます。

commands-this-worktree-has-local-changes-force =
    このワークツリーにはローカルの変更があります。強制削除すると、フォルダとその中のすべてのファイルが永続的に削除されます:

    { $path }

    このフォルダ内のステージ済み変更、未ステージ変更、未追跡ファイル、および無視されたファイルは失われます。続行する前に保持したいものをコミットまたはバックアップしてください.{ $branches }

commands-force-remove = 強制削除
commands-force-remove-worktree = ワークツリーを強制削除しますか？
commands-path = パス
commands-remote-url = リモート URL
commands-reading-revisions-and-working-tree = 読み込みリビジョンとワーキングツリー…
commands-initialize-gitflow = Gitflowを初期化
commands-update-gitflow-config = Gitflow 設定を更新
commands-main-master = メイン/マスター
commands-develop = 開発
commands-feature-prefix = 機能プレフィックス
commands-release-prefix = リリースプレフィックス
commands-hotfix-prefix = ホットフィックス接頭辞
commands-version-tag-prefix = バージョンタグのプレフィックス
commands-changing-these-prefixes-will-cause-any = これらの接頭辞を変更すると、 接頭辞が異なる既存のブランチは Gitflow で無視されます。

commands-gitflow-name =
    { $kind ->
        [feature] 機能名
        [release] リリースバージョン
       *[hotfix] ホットフィックスバージョン
    }

commands-gitflow-start =
    { $kind ->
        [feature] 機能開始
        [release] リリース開始
       *[hotfix] ホットフィックス開始
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] 機能完了· { $name }
        [release] リリース完了· { $name }
       *[hotfix] ホットフィックス完了· { $name }
    }

commands-delete-branch = ブランチを削除
commands-tag-message = タグメッセージ
commands-tag-message-2 = タグ メッセージ
commands-review-finish = レビュー完了
commands-gitflow-finish-unavailable = Gitflow 完了不可
commands-review-gitflow-finish = レビューGitflowフィニッシュ· { $name }

commands-source =
    ソース · { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    { $branch } にマージ済み

commands-merge-into =
    { "" }

    { $branch } にマージ
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] 機能完了
        [release] リリース完了
       *[hotfix] ホットフィックス完了
    }

commands-reuse-tag-at =
    { "" }
    { $tag } と { $existing } のタグを再利用

commands-create-annotated-tag-on-the-merge =
    { "" }
    マージ結果にアノテートタグ { $tag } を作成します。

commands-delete-the-source-branch-after-the =
    { "" }

    マージが成功した後、ソースブランチを削除します。

commands-keep-the-source-branch =
    { "" }

    ソースブランチを保持します。

commands-optimize-local-git-data-rebuild-the = ローカルのGitデータを最適化し、コミットグラフを再構築し、古いリモート追跡ブランチを清掃します。
commands-run-garbage-collection = ガベージコレクションを実行
commands-run-git-garbage-collection = Git のガベージコレクションを実行しますか？
commands-git-may-remove-unreachable-objects-according = 設定された有効期限に従い、Gitは到達不能なオブジェクトを削除する場合があります。名前付きブランチ、タグ、スタッシュエントリは利用可能です。
commands-run-maintenance = メンテナンス実行
commands-write-commit-graph = コミットグラフを書き込む
commands-fetch-and-prune-remotes = リモートをフェッチとプルーン
commands-add-a-remote-before-fetching-history = 履歴を取得する前にリモートを追加します。
commands-fetch-500-more-commits = さらに500コミットをフェッチ
commands-fetch-all-history = 全履歴をフェッチ
commands-download-filtered-objects = フィルタリングされたオブジェクトをダウンロード
commands-this-repository-already-has-complete-history = このリポジトリには既に完了した履歴がある。
commands-choose-how-much-to-download-full = ダウンロードする量を選択します。履歴またはフィルタリングされたオブジェクトは大きくなります。
commands-no-discarded-changes-to-recover = 破棄された変更は復元できません。
commands-backup = バックアップ
commands-recover-discarded-changes = 廃棄された変更を復元
commands-restores-the-files-and-staging-from = このバックアップからファイルとステージを復元します。現在の変更が重複する場合、Git は復元を拒否するか、衝突を報告するかもしれません。
commands-restore = 復元
commands-after = アフター
commands-before = 前へ
commands-compare = 比較
commands-compare-two-versions-of-a-series = リベースの前と後のように、コミットのシリーズの2つのバージョンを比較します。
commands-no-commits-to-compare = 比較するコミットがありません。
commands-compare-commit-ranges-2 = コミット範囲を比較: { $before } → { $after }
commands-search-the-last-200-entries = 最後の 200 エントリを検索
commands-pattern-for-example-psd-or-assets = パターン (例: *.psd または assets/**)
commands-track = トラック
commands-track-with-git-lfs = Git LFS でトラック
commands-checking-the-local-cache = ローカルキャッシュをチェック中…
commands-git-lfs-cache = Git LFS キャッシュ
commands-git-lfs-found-no-cached-objects = Git LFS はクリーンアップ対象のキャッシュオブジェクトを見つけませんでした。

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
       *[other] Git LFS で { $size } のキャッシュオブジェクトを{ $count }個見つけました。
    }
    古いリビジョンはこれらのファイルを再度ダウンロードする必要がある場合があります。

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } にはこれらのバックアップを確認するための Git LFS バッチエンドポイントがありません。キャッシュは [こちら] で確認できます。

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    キャッシュをクリアする前に、Git LFS は候補となるすべてのオブジェクトが { $remote } でバックアップされているか確認します。検証に失敗した場合は、クリーンアップを停止します。

commands-review-git-lfs-cache-cleanup-2 = Git LFS キャッシュクリーニングを見直す
commands-verify-and-prune = 検証と整理
commands-more-actions = もっと多くのアクション
commands-reset-to-this-commit = このコミットに { $branch } をリセット
commands-soft-keep-all-changes = ソフト - すべての変更を保持
commands-mixed-keep-working-copy-but-reset = 混合 - ワーキングコピーを保持し、インデックスをリセット
commands-hard-discard-all-changes = 強制 - すべての変更を破棄
commands-reset-to-this-commit-2 = このコミットに { $branch } をリセットしますか？
commands-hard-reset-throws-away-all-uncommitted = ハードリセットを行うと、コミットしていない変更がすべて破棄されます。「元に戻す」でブランチの位置は戻せますが、破棄した変更は復元できません。
commands-reset-hard = ハードリセット
commands-fast-forward-to = { $branch } を { $to } へファストフォワード
commands-merge-into-2 = { $branch } を { $into } にマージ
commands-rebase-onto = { $branch } を { $onto } にリベース
commands-push-2 = プッシュ{ $branch }
commands-move-to-without-a-merge-commit = { $branch } をマージコミットなしで { $to } に移動
commands-merge-into-git-fast-forwards-when = { $branch } を { $into } にマージ。可能な場合はGitがファストフォワードします。
commands-replay-s-commits-on-top-of = { $onto } の上に { $branch } のコミットを再生します。
commands-send-to-its-configured-push-destination = { $branch } を設定されたプッシュ先へ送信します。
commands-runs-in = { " " }{ $worktree } で実行中。
commands-checks-out-in-this-worktree = { " " }{ $branch }をこのワークツリーでチェックアウトします。
commands-updates-the-current-worktree = { " " }現在のワークツリーを更新します。
commands-one-of-the-selected-refs-is = 選択した参照の一つはもはや利用できません。
commands-one-of-the-selected-branches-changed = 選択したブランチの一つが変更されました。現在のブランチを確認して、もう一度試してください。
commands-check-out-or-first-to-merge = まずは { $target } か { $source } をチェックして、マージまたはリベースします。
commands-start-a-pull-request-from-into = { $source } から { $into } への pull 要求を開始
commands-open-the-pull-request-form-with = これらのブランチを選択して pull リクエストフォームを開きます。
commands-branch-actions-2 = ブランチアクション…
commands-checkout-2 = { $name } をチェックアウト
commands-open-worktree-for = { $name }のワークツリーを開く
commands-squash-merge-into = { $branch }を{ $into }にスクワッシュマージ
commands-interactive-rebase-onto = インタラクティブリベース{ $branch }から{ $onto }
commands-push-3 = プッシュ{ $name }
commands-compare-with-upstream-2 = アップストリームと比較 · { $upstream }
commands-pull-fast-forward-only = { $name }をプル (ファストフォワードのみ)
commands-start-a-pull-request-from = { $name } から pull 要求を開始
commands-the-hosting-service = ホスティングサービス
commands-view-pull-request-on = { $host } における pull request #{ $number } を見る
commands-copy-link-for-pull-request = プルリクエスト #{ $number } のリンクをコピー
commands-explain-branch-changes-preview = AI でブランチの変更を説明（プレビュー）
commands-set-upstream-now-deleted = アップストリームを設定 (現在は { $upstream } で削除)
commands-set-upstream-now = アップストリームを設定 (現在は { $upstream })
commands-create-worktree-from = { $name }からワークツリーを作成
commands-rename-commit = コミットの名前を変更
commands-create-tag-here = ここでタグを作成
commands-remove-worktree-and-delete = ワークツリーを削除し{ $name }を削除…
commands-delete = { $name }を削除
commands-delete-2 = { $n } を削除しますか？
commands-delete-3 = 削除
commands-the-branch-label-is-removed-you = ブランチラベルが削除されました。{ app-undo } で元に戻すことができます。
commands-delete-and = { $branch }と{ $upstream }を削除…
commands-delete-and-2 = { $branch }と{ $upstream }を削除しますか？
commands-the-local-branch-is-removed-undo = ローカルブランチは削除されます（アンダシで復元可能）し、{ $upstream }はリモートサーバー上で全員に対して削除されます。
commands-delete-both = 両方を削除
commands-delete-from-the-remote = リモコンから{ $branch }を削除しますか？
commands-this-removes-the-branch-on-the = これはリモートサーバ上のすべての人に対してブランチを削除します。
commands-hide-in-the-graph = グラフに隠す
commands-show-in-the-graph = グラフに表示
commands-solo = ソロ
commands-stop-soloing-this-branch = このブランチのソロを停止
commands-pin-to-left = 左にピン
commands-unpin-from-left = 左からアンピン
commands-stop-soloing-all-branches = すべてのブランチのソロを停止
commands-copy-branch-name = ブランチ名をコピー
commands-copy-commit-sha = コミット sha をコピー
commands-copy-link-to-branch = ブランチへリンクをコピー
commands-checkout-the-commit-at = コミットを { $name } でチェックアウト
commands-stop-solo = ストップ・ソロ
commands-show-annotation = アノテーション表示
commands-this-tag-has-no-annotation = このタグには注釈がありません。
commands-push-to-remote = { $name }をリモートにプッシュ
commands-delete-from-remote = リモートから { $name } を削除
commands-delete-from = { $remote } から { $tag } を削除しますか？
commands-delete-remote-tag = リモートタグを削除
commands-this-deletes-the-tag-on-the = これは、リモート上のタグを全員に対して削除します。ローカルのタグは保持されます。
commands-delete-locally = { $name } をローカルで削除
commands-copy-tag-name = タグ名をコピー
commands-copy-link-to-this-tag = このタグへのリンクをコピー
commands-cherry-pick-commit = コミットをチェリーピック
commands-revert-commit = コミットを打ち消す
commands-relative-to-parent = 親 { $number } に対する相対: { $sha }{ $summary }
commands-relative-to-parent-2 = 親 { $number } に対する { $action } を実行しますか？
commands-cherry-pick-merge-against-parent = 親{ $number }（{ $parent }）と比較してマージの変更を適用します。
commands-revert-merge-against-parent = 親 { $number } ({ $parent }) と比較してマージの変更を取り消す。
commands-cherry-pick = チェリーピック
commands-revert = 元に戻す
commands-bisect = ビセクト
commands-mark-this-commit-good = このコミットを良いとしてマーク
commands-mark-this-commit-bad = このコミットを悪いものとしてマーク
commands-skip-this-commit = このコミットをスキップ
commands-start-bisect-here-bad = ここで二分割を開始 (悪い)
commands-known-good-commit-branch-or-tag = 知られている良いコミット、ブランチ、タグ
commands-start-bisect = ビセクト開始
commands-squash-commits = Squash { $count }のコミット
commands-cherry-pick-commits = { $count }個のコミットをチェリーピック
commands-checkout-branch = ブランチをチェックアウト
commands-checkout-this-commit-detached-head = このコミットをチェックアウト (デタッチドHEAD)
commands-this-commit = このコミットは
commands-create-worktree-from-2 = からワークツリーを作成
commands-create-annotated-tag-here = ここで注釈付きタグを作成
commands-copy-commit-message = コミットメッセージをコピー
commands-copy-link-to-this-commit = このコミットへのリンクをコピー
commands-create-fixup-commit-for-this-commit = このコミットの修正コミットを作成
commands-commit-the-currently-staged-changes-as = 現在ステージされた変更を「{ $summary }」のフィックスアップとしてコミットしますか？
commands-create-fixup = フィックスアップ作成
commands-create-fixup-commit = 修正コミットを作成
commands-rebase-onto-this-commit = このコミットにリベース { $branch }
commands-edit-commit-history = コミット履歴を編集
commands-create-patch-from-commit = コミットからパッチを作成
commands-share-a-private-patch = プライベートパッチを共有
commands-push-and-start-a-pull-request = { $branch }をプッシュし、プルリクエストを開始
commands-compare-commit-against-working-directory = コミットとワーキングディレクトリを比較
commands-copy-branch-name-2 = ブランチ名をコピー: { $name }
commands-pin-to-left-2 = 左にピン: { $name }
commands-unpin-from-left-2 = 左から { $name } をピン解除
commands-solo-2 = ソロ: { $name }
commands-select-a-commit-on-the-checked = チェックアウトしたブランチのコミットを選択
commands-interactive-rebase-children-of = インタラクティブリベース { $sha } の{ $count }の子
commands-interactive-rebase-from-here = ここからインタラクティブリベース { $branch }
commands-recompose-commits-with-ai = ここから AI で { $count } 件のコミットを再構成
commands-squash-into-the-commit-below = 下のコミットにスクワッシュ
commands-drop-commit = コミットを削除
commands-move-commit-up = コミットをアップに移動
commands-move-commit-down = コミットを下へ移動
commands-apply-stash = スタッシュを適用
commands-create-branch-from-stash-2 = スタッシュからブランチを作成…
commands-edit-stash-message = スタッシュメッセージを編集
commands-stash-message = スタッシュメッセージ
commands-delete-stash = スタッシュを削除
commands-delete-this-stash = このスタッシュを削除しますか？
commands-copy-stash-sha = スタッシュのshaをコピー
commands-apply-stashed-file = スタッシュされたファイルを適用
commands-restore-file-from-this-commit = このコミットからファイルを復元
commands-replace-in-the-working-folder-with = ワークフォルダの { $file } を { $sha } のバージョンに置き換えますか？現在の変更はバックアップとして保存され、アクションから復元できます。
commands-restore-this-file = このファイルを復元しますか？
commands-unstage = ステージ解除
commands-stage = ステージ
commands-stash-file = スタッシュファイル
commands-discard-changes = 変更を破棄
commands-discard-unstaged-changes-to-the-rename = ステージされていない変更を { $file } に捨てますか？名前変更はステージされています。これを無効にできます。
commands-discard-all-changes-to-you-can = { $file } のすべての変更を破棄しますか？ これは取り消せます。
commands-discard = 破棄
commands-discard-changes-2 = 変更を削除しますか？
commands-ignore-this-file = このファイルを無視
commands-ignore-all-files-in = "{ $folder }" 内のすべてのファイルを無視
commands-ignore-all-files-with-extension = 拡張子 { $extension } のすべてのファイルを無視する
commands-ignore = 無視
commands-ignore-and-stop-tracking = 無視して追跡を停止
commands-track-files-with-git-lfs = Git LFS で { $extension } ファイルを追跡
commands-create-patch-from-file-changes = ファイルの変更からパッチを作成
commands-delete-file = ファイルを削除
commands-delete-file-2 = ファイルを削除
commands-delete-this-file = このファイルを削除しますか？
commands-permanently-delete-from-the-working-directory = 作業ディレクトリから { $file } を完全に削除しますか？未ステージまたは未追跡の内容は失われます。ステージ済みの変更は保持されます。
commands-lock-file = ファイルをロック
commands-unlock-file = ファイルのロック解除
commands-track-this-extension-and-require-a = この拡張子を追跡し、ロックを要求します
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = 外部の Diff ツールで開く
commands-open-in-external-merge-tool = 外部マージツールで開く
commands-copy-file-path = ファイルパスをコピー
commands-stage-files = ステージ{ $count }ファイル
commands-unstage-files = ファイルをアンステージ{ $count }に
commands-stash-files = { $count }ファイルをスタッシュ
commands-discard-changes-to-files = { $count }ファイルの変更を破棄
commands-discard-all-changes-to-files = { $count }個のファイルのすべての変更を破棄しますか？ これは取り消せます。
commands-delete-files = { $count }ファイルを削除
commands-delete-these-files = これらのファイルを削除しますか？
commands-permanently-delete-files = 作業ディレクトリから { $count } ファイルを永久に削除しますか？
commands-delete-files-2 = ファイルを削除
commands-copy-file-paths = ファイルパスをコピー
commands-copy-file-contents-to-clipboard = ファイルの内容をクリップボードにコピー
commands-open-in = { $editor }で開く
commands-open-file-in-default-program = ファイルをデフォルトのアプリケーションで開く
commands-file-history-2 = ファイル履歴
commands-containing-folder-history = フォルダの履歴を含む
commands-repo-actions = リポジトリのアクション
commands-navigation = ナビゲーション
commands-command-palette = コマンドパレット
commands-ui = UI
commands-fetch-all = すべてフェッチ
commands-pull = プル
commands-push = プッシュ
commands-create-branch = ブランチを作成
commands-checkout = チェックアウト
commands-switch-branch = スイッチ・ブランチ
commands-branch-actions = ブランチアクション
commands-merge-rebase-fast-forward-compare-branches = merge rebase ファストフォワード 比較 ブランチ ドラッグドロップ
commands-create-tag = タグを作成
commands-stash = スタッシュ
commands-stash-and-keep-staged-changes = ステージ済みの変更を残してスタッシュ
commands-stash-untracked-files-only = 未追跡ファイルのみをスタッシュ
commands-pop-stash = Stash pop
commands-stage-all-changes = すべてステージ
commands-unstage-all-changes = すべてステージ解除
commands-discard-all-changes = すべての変更を破棄
commands-reset-hard-all = すべてハードリセット
commands-undo = 元に戻す
commands-redo = やり直す
commands-focus-commit-message = コミットメッセージをフォーカス
commands-view-working-directory-changes-wip = ワーキングディレクトリの変更を見る
commands-search-commits = コミットを検索
commands-review-commit-ai-context = コミットAIコンテキストの確認
commands-file-history = ファイル履歴
commands-history = 履歴
commands-blame = ブレーム
commands-open-repo-in-vs-code = VS Code でリポジトリを開く
commands-command-line-console = コマンドラインコンソール
commands-open-external-terminal = 外部ターミナルを開く
commands-folder-explorer-finder = フォルダエクスプローラ ファインダー
commands-open-in-file-manager = ファイルマネージャで開く
commands-open-in-external-diff-merge-tool = 外部の Diff/Merge ツールで開く
commands-configure-gitflow = Gitflow を設定
commands-configure-lfs = lfs を設定
commands-initialize-lfs-on-this-repo = このリポジトリで LFS を初期化
commands-prune-lfs-storage = lfsストレージを整理
commands-review-git-lfs-cache-cleanup = Git LFS キャッシュクリーニングを見直す
commands-configure-commit-signing = コミット署名の設定
commands-gpg-ssh-accounts-identity = gpg ssh アカウントのアイデンティティ
commands-add-remote = リモートを追加
commands-set-upstream = アップストリームを設定
commands-add-a-new-worktree = 新しいワークツリーを追加
commands-add-submodule = サブモジュールを追加
commands-compare-commit-ranges = コミット範囲を比較
commands-repository-maintenance = リポジトリのメンテナンス
commands-go-to-head = HEADへ移動
commands-go-to-line = 行へ移動
commands-next-change = 次の変更
commands-previous-change = 前の変更
commands-fetch-more-repository-history = リポジトリの履歴をさらにフェッチ
commands-recover-commits-from-reflog = reflog からコミットを復元
commands-clean-up-local-branches = ローカルのブランチをクリーンアップ
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello 連携
commands-integrations = 外部サービス連携
commands-sparse-checkout = スパースチェックアウト
commands-new-tab = 新しいタブ
commands-close-tab = タブを閉じる
commands-reopen-closed-tab = 閉じたタブを再開
commands-open-tabs-list = タブのリストを開く
commands-jump-to-the-next-open-tab = 次の開いたタブに移動
commands-jump-to-the-previous-open-tab = 前の開いたタブに移動
commands-move-tab-left = タブを左に移動
commands-reorder-rearrange = 並べ替え
commands-move-tab-right = タブを右に移動
commands-select-tab-1 = タブ 1 を選択
commands-select-tab-2 = タブ 2 を選択
commands-select-tab-3 = タブ 3 を選択
commands-select-tab-4 = タブ 4 を選択
commands-select-tab-5 = タブ 5 を選択
commands-select-tab-6 = タブ 6 を選択
commands-select-tab-7 = タブ 7 を選択
commands-select-tab-8 = タブ 8 を選択
commands-select-tab-9 = タブ 9 を選択
commands-open-repo = リポジトリを開く
commands-search-for-a-repository-to-open = 開くリポジトリを検索
commands-clone-repo = リポジトリをクローン
commands-init-repo = リポジトリを作成
commands-initialize-create = 初期化作成
commands-open-workspaces = 開いたワークスペース
commands-manage-workspaces = ワークスペースを管理
commands-workspace-group-repositories-create-delete-expor = ワークスペースグループリポジトリ作成削除エクスポート
commands-open-repo-management = オープンリポジトリ管理
commands-repositories-favorites-recent-fetch-all-pull = リポジトリのお気に入り、最近のフェッチ、すべてプル、すべてプル
commands-open-favorite-repo-1 = お気に入りのリポジトリ 1 を開く
commands-open-favorite-repo-2 = お気に入りのリポジトリ 2 を開く
commands-open-favorite-repo-3 = お気に入りのリポジトリ 3 を開く
commands-open-favorite-repo-4 = お気に入りのリポジトリ 4 を開く
commands-open-favorite-repo-5 = お気に入りのリポジトリ 5 を開く
commands-open-favorite-repo-6 = お気に入りのリポジトリ 6 を開く
commands-open-favorite-repo-7 = お気に入りのリポジトリ 7 を開く
commands-open-favorite-repo-8 = お気に入りのリポジトリ 8 を開く
commands-open-favorite-repo-9 = お気に入りのリポジトリ 9 を開く
commands-toggle-command-palette = コマンドパレットを切り替え
commands-toggle-left-panel = 左パネルを切り替え
commands-toggle-commit-details-panel = コミットの詳細パネルを切り替え
commands-in-app-terminal-command-line-console = アプリ内のターミナルコマンドラインコンソール
commands-toggle-terminal-panel = ターミナルパネルを切り替え
commands-new-terminal-tab = 新しいターミナルタブ
commands-close-terminal-tab = ターミナルタブを閉じる
commands-next-terminal-tab = 次のターミナルタブ
commands-previous-terminal-tab = 前のターミナルタブ
commands-select-terminal-tab-1 = ターミナルタブ 1 を選択
commands-select-terminal-tab-2 = ターミナルタブ 2 を選択
commands-select-terminal-tab-3 = ターミナルタブ 3 を選択
commands-select-terminal-tab-4 = ターミナルタブ 4 を選択
commands-select-terminal-tab-5 = ターミナルタブ 5 を選択
commands-select-terminal-tab-6 = ターミナルタブ 6 を選択
commands-select-terminal-tab-7 = ターミナルタブ 7 を選択
commands-select-terminal-tab-8 = ターミナルタブ 8 を選択
commands-select-terminal-tab-9 = ターミナルタブ 9 を選択
commands-increase-zoom = ズームを拡大
commands-decrease-zoom = ズームを縮小
commands-reset-zoom = ズームをリセット
commands-toggle-toolbar-labels = ツールバーラベルを切り替え
commands-toggle-menus-in-title-bar = タイトルバーのメニューを切り替え
commands-switch-theme = テーマを切り替え
commands-switch-to-profile = プロファイルに切り替え
commands-keyboard-shortcuts = キーボードショートカット
commands-preferences-options = 設定オプション
commands-settings = 設定
commands-activity-log = アクティビティログ
commands-logs = ログ
commands-filter-the-left-panel = 左パネルをフィルタ
commands-toggle-full-screen = フルスクリーンを切り替え
commands-global = グローバル
commands-repository = リポジトリ
commands-terminal = ターミナル
commands-open-a-repository-first = まずリポジトリを開く
commands-open-a-files-changes-first = ファイルの変更を先に開く
commands-external-comparison-of-saved-commits-ranges = 保存されたコミット、範囲、スタッシュの外部比較は利用できません。この選択に対してはアプリケーション内の diff を使用してください。
commands-there-is-no-favorite-repository = { $number } の好きなリポジトリはありません。
commands-editor-ide = { $group } ide エディタ
commands-open-repo-in = { $name }でリポジトリを開く
commands-local-branch = 地元ブランチ
commands-remote-branch = リモートブランチ
commands-tag = タグ
commands-current-choice = 現行
commands-workspace = ワークスペース
commands-workspace-repositories = { $count }のリポジトリ
commands-local = ローカル
commands-remote = リモート
commands-branches = ブランチ
commands-tags = タグ
commands-files = ファイル
commands-search-for-commands-and-actions-e = コマンドや操作を検索（例：リポジトリを開く）
commands-search-for-a-branch-to-checkout = チェックアウトするブランチを検索
commands-choose-the-source-branch = ソースのブランチを選択
commands-choose-the-target-branch-or-tag = ターゲットのブランチまたはタグを選択
commands-search-for-a-file-to-view = ファイルを検索して履歴/blameを表示します。
commands-search-for-a-file-to-view-2 = 誰が何をしたか（blame）を見るためにファイルで検索
commands-search-for-a-theme-to-switch = テーマを検索して切り替えますName
commands-search-for-a-profile-to-switch = 切り替えるプロファイルを検索
commands-search-for-a-workspace-to-open = 開くワークスペースを検索
commands-loading-files = ファイルを読み込み中…
commands-no-matches = 一致なし
commands-filter-shortcuts-f = フィルタショートカット ({ $menu } + F)
commands-preview-default-for = { $command } のデフォルトのプレビュー
commands-reset = リセット
commands-press-keys = 押すキー…
commands-click-then-press-the-new-keys = クリックして、新しいキーを押す (Esc はキャンセル、Backspace は削除)
commands-same-scope-conflict = 同一スコープの競合
commands-context-overlap = コンテキストの重複
commands-available-throughout-gitcraft-including-its-text = テキストフィールドを含めて GitCraft の全体で利用可能です。
commands-available-throughout-gitcraft-when-a-text = テキストフィールドがフォーカスされていないときは GitCraft で利用できます。
commands-requires-an-open-repository-editor-shortcuts = 開いたリポジトリが必要です。パネルがキーを扱うときは、エディタのショートカットが優先されます。
commands-controls-the-built-in-terminal-for = アクティブなリポジトリの内蔵ターミナルを制御します。

commands-also-assigned-to =
    { $scope }
    { $hint }

    関連付けられている
    { $others }

commands-no-shortcut = ショートカットなし
commands-default = デフォルト ·{ $shortcut }
commands-restore-default = デフォルトを復元
commands-cancel = キャンセル
commands-default-also-assigned-to = { $overlaps } にもデフォルトで割り当てられています
commands-built-in = 内蔵
commands-select-a-graph-row = グラフの行を選択
commands-stage-or-unstage-the-file-in = diff内のファイルをステージまたは未ステージ化
commands-save-file-edits = ファイルの編集を保存
commands-custom-shortcuts-need-ctrl-alt-or = カスタムショートカットには Ctrl, Alt, またはプラットフォーム修飾キー (または F キー) が必要です。
commands-arrow-keys-or-j-k = ↑/↓またはJ/K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = 最初または最後に読み込まれたグラフ行を選択
commands-clear-the-graph-selection-or-close = グラフの選択をクリアまたはアクティブなビューを閉じます
commands-commit-from-the-summary-or-description = 要約または説明からコミット

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    { $file } に適用される変更 (+ 行を復元、- 行を削除)

    { $changes }

commands-discard-preview-limited = プレビューを短縮しました。アクションは選択範囲全体を含むことになります。
commands-select-the-line-in-the-file-editor = ファイルエディタで行を選択し、次の行を選んでください。
commands-insert-a-line-below-or-above-in-the = ファイルエディタの上下に行を挿入
commands-indent-or-outdent-lines-in-the-file = ファイルエディタで行を引用するか引用しないか
commands-expand-or-shrink-the-selection-in-the = ファイルエディタで選択範囲を拡大または縮小します

commands-discard-inverse-with-mode =
    { $file } のこれらの行を破棄すると、次のファイルのモード変更も元に戻ります。
    { $mode }

    復元する行 (+) または削除する行 (-)
    { $changes }
