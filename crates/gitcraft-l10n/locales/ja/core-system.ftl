core-system-could-not-identify-the-discarded-changes = 廃棄された変更を識別できませんでした。
core-system-choose-a-gitcraft-discard-backup = GitCraftの破棄バックアップを選択します。
core-system-this-discard-backup-is-no-longer = この破棄バックアップは利用できません。
core-system-could-not-read-the-files-in = この復元バックアップのファイルを読めませんでした。
core-system-there-are-no-files-in-this = この復元バックアップにはファイルがありません。
core-system-the-files-have-changed-since-the = 復元後にファイルが変更されました。このバックアップを復元する前に変更を保存してください。
core-system-an-untracked-file-would-be-overwritten = 追跡されていないファイルは上書きされます。バックアップを復元する前に移動してください。

core-system-could-not-reset-the-working-files =
    { $message }
    復旧に失敗した後の作業ファイルをリセットできませんでした: { $detail }
    バックアップはまだ利用可能です。

core-system-could-not-start = { $program } を起動できませんでした: { $error }
core-system-choose-an-editor-executable = エディタの実行ファイルを選択します。
core-system-the-executable-was-not-found-browse = 実行ファイルが見つかりません。その完全なパスをブラウズしたり、PATH 上でコマンドを使用してください。
core-system-this-editor-has-no-launcher-on = このエディタにはこのプラットフォーム用のランチャーがありません。
core-system-via-launch-services-use-open-sample = { $app } 発射サービスを通して 確認するにはオープンサンプルを使ってください
core-system-the-launcher-was-not-found-on = { $cmd } ランサが PATH に見つかりません。エディタがインストールされている場合は、カスタム実行ファイルを選択してください。
core-system-could-not-create-a-temporary-folder = 一時フォルダを作成できませんでした: { $error }
core-system-could-not-write-the-sample-file = サンプルファイルに書き込めませんでした: { $error }
core-system-the-temporary-folder-path-is-not = 一時フォルダのパスは有効な UTF-8 ではありません。
core-system-choose-the-editor-executable-in-preferences = 設定 > 外部ツールで実行可能なエディタを選択します。
core-system-choose-a-supported-editor-in-preferences = 設定 > 外部ツールでサポートされているエディタを選択します。
core-system-editor-launcher-wasnt-found = エディタランチャー{ $cmd }が見つかりませんでした。
core-system-editor-launcher-wasnt-found-choose-its = エディタランチャー { $cmd } が見つかりません。 設定 > 外部ツールで実行ファイルを選択してください。
core-system-could-not-open = { $app }:{ $stderr }を開けませんでした
core-system-choose-the-terminal-executable-in-preferences = 設定 > 外部ツールでターミナル実行ファイルを選択します。
core-system-choose-a-supported-terminal-in-preferences = 設定 > 外部ツールでサポートされているターミナルを選択します。
core-system-no-terminal-launcher-found-choose-one = ターミナルランチャーが見つかりません。 設定 > 外部ツールで選択してください。
core-system-git-bash-wasnt-found-next-to = 設定されたGit実行可能ファイルの隣にGit Bashが見つかりませんでした。
core-system-custom-flags-contain-an-unclosed-quote = カスタムフラグには引用符が含まれています。
core-system-this-file-has-no-changes-to = このファイルにはエクスポートする変更がありません。
core-system-there-are-no-uncommitted-changes-to = パッチに入れる未コミットの変更はありません。新しいファイルはまずステージ化される必要があります。
core-system-merge-commits-cannot-be-exported-as = マージコミットはメールボックスパッチとしてエクスポートできません。個々のコミットを選択してください。
core-system-the-patch-series-exceeds-the-64 = パッチシリーズは 64 MB のエクスポート制限を超えています。コミットを少なく選択してください。
core-system-the-patch-contains-a-path-that = パッチにUTF-8として無効なパスが含まれています。
core-system-git-could-not-list-all-paths = Git はパッチのすべてのパスをリストできませんでした。
core-system-git-could-not-identify-both-paths = Git は名前変更されたファイルの両方のパスを識別できませんでした。
core-system-no-paths-found-in-the-patch = パッチにパスが見つかりません。
core-system-could-not-open-the-git-commit = Git コミットテンプレートを開けませんでした: { $error }
core-system-git-commit-templates-must-be-text = Gitコミットテンプレートは64 KB未満のテキストである必要があります。
core-system-the-git-commit-template-is-not = Git コミットテンプレートはUTF-8ではありません。
core-system-select-a-regular-file = 通常のファイルを選択
core-system-could-not-read-the-patch-for = レビューのためのパッチを読み込めませんでした: { $error }
core-system-the-temporary-patch-path-contains-unsupported = 一時的なパッチパスにはサポートされていない文字が含まれています。
core-system-could-not-read-the-patch-preview = パッチのプレビューを読み込めませんでした: { $error }
core-system-the-file-summary-is-unavailable-for = このメールボックスのファイルサマリーは利用できません。インポート時にGitがメッセージをデコードします。
core-system-the-patch-file-changed-after-you = レビュー後にパッチファイルが変更されました。適用する前に再度プレビューを開いてください。
core-system-could-not-read-the-patch-file = パッチファイルを読み込めませんでした: { $error }
core-system-the-patch-filename-contains-unsupported-characte = パッチファイル名にはサポートされていない文字が含まれています。
core-system-finish-or-abort-the-current-git = メールボックスパッチをインポートする前に、現在の Git 操作を終了または中止します。
core-system-the-saved-path-is-a-file = 保存されたパスはファイルです。リポジトリフォルダを選択してください。
core-system-the-repository-folder-could-not-be = リポジトリフォルダが見つかりませんでした。
core-system-could-not-open-the-repository-folder = リポジトリフォルダを開けませんでした。{ $error }
core-system-enter-each-range-as-base-tip = 各範囲をbase..tipとして、2つのコミットID、ブランチ、またはタグを使用してください。
core-system-git-could-not-resolve-to-a = Git は { $reference } をコミットに解決できませんでした。
core-system-conflict-prevention-is-off-while-is = { $head }がチェックアウトされている間は、コンフリクト防止はオフです。
core-system-no-branch-matches-this-repositorys-base = このリポジトリのベースブランチに一致するブランチはありません。
core-system-no-target-branch-to-compare-with = 比較するターゲットブランチがありません。
core-system-git-could-not-resolve-both-commits = Git はプレビューのための両方のコミットを解決できませんでした。
core-system-git-reported-a-merge-conflict-without = Git はファイル名を指定せずにマージの衝突を報告しました。
core-system-the-displayed-diff-has-changed-refresh = 表示されている diff は変更されています。更新して変更を再選択してください。
core-system-partial-staging-requires-utf-8-text = 部分的なステージングにはUTF-8テキストが必要です。元のエンコーディングを保持するために、ファイル全体をステージしてください。
core-system-that-change-is-no-longer-there = 変更はもうありません。ファイルが変更されました。もう一度試してください。
core-system-invalid-hunk-header = 無効なハンクヘッダ
core-system-invalid-old-hunk-range = 無効な古いハンク範囲
core-system-invalid-new-hunk-range = 無効な新しいハンク範囲
core-system-hunk-at-line-did-not-apply = 行{ $start }のハングは適用されませんでした。
core-system-hunk-range-overflow = ハンク範囲オーバーフロー
core-system-the-temporary-index-path-is-not = 一時インデックスパスは有効な UTF-8 ではありません。
core-system-the-original-path-already-exists-move = 元のパスは既に存在します。リネームをスタッシュする前に移動してください。
core-system-could-not-open-a-temporary-rename = 一時的な名前変更パッチを開けませんでした。
core-system-there-are-no-unstaged-changes-to = 破棄する未ステージの変更はありません。
core-system-the-rename-or-its-working-file = 名前変更または作業ファイルが変更されました。更新してやり直してください。
core-system-git-kept-the-snapshot-in-stashes = クリーンアップが失敗する前に、GitはStashesにスナップショットを保持しました。{ $message }
core-system-there-are-no-untracked-files-to = スタッシュする未追跡ファイルはありません。
core-system-could-not-read-all-untracked-paths = すべての未追跡パスを安全に読み取ることができませんでした。
core-system-an-untracked-file-overlaps-a-staged = 未追跡ファイルがステージされた削除と重複しています。まずその削除をコミットするか、ステージ解除してください。
core-system-the-displayed-diff-changed-refresh-it = 表示されている diff は変更されています。更新して変更を再選択してください。
core-system-the-selected-hunk-is-unavailable = 選択したハングは利用できません。
core-system-the-selected-change-overlaps-staged-changes = 選択した変更がステージされた変更と重複しています。まずファイルをスタッシュするか、重複する変更をステージ解除してください。
core-system-no-changed-lines-were-selected = 変更された行は選択されていません。
core-system-the-selection-was-saved-to-the = 選択はスタッシュに保存されました。Gitが作業ディレクトリから削除できませんでした。: { $error }
core-system-the-file-is-too-large-for = ファイルはフォーマットのプレビューに大きすぎます。
core-system-utf-8-with-bom = BOM を含む UTF-8
core-system-no-line-endings = 改行コードがありません
core-system-git-could-not-verify-the-file = Git はファイルの working-tree-encoding 属性を検証できませんでした。
core-system-git-specifies-a-working-tree-encoding = Git はこのファイルのワーキングツリーエンコーディングを指定しています。UTF-8 に変換する前に .gitattributes を確認してください。
core-system-the-file-changed-outside-this-editor = このエディターの外でファイルが変更されました。下書きは保持されています。未保存の内容をコピーしてからファイルを開き直し、保存する前に内容を比較してください。
core-system-file-has-no-parent-directory = ファイルに親ディレクトリがありません。
core-system-file-has-no-name = ファイルには名前がありません
core-system-the-file-resolves-outside-this-repository = ファイルはこのリポジトリの外で解決され、ここに保存できません。
core-system-the-file-resolves-into-the-repositorys = ファイルはリポジトリの Git メタデータに解析され、ここに保存できません。
core-system-the-resolved-path-is-not-valid = 解決されたパスは有効な UTF-8 ではなく、その属性を検証できません。
core-system-could-not-verify-the-git-lfs = { $file } の Git LFS ロックを検証できませんでした: { $error }
core-system-lock-with-git-lfs-before-editing = 編集する前に{ $file }をGit LFSでロックしてください。
core-system-the-output-format-or-destination-changed = プレビュー後に出力形式または宛先が変更されました。保存する前にファイル形式を再確認してください。
core-system-existing-bytes-cannot-be-decoded = 既存のバイトはこのエンコーディングでは復号できません。正しいリポジトリエンコーディンを選択するか、修正テキストを UTF-8 に変換してください。元のファイルは保持されます。
core-system-reload-the-file-history-to-continue = ファイル履歴を再読み込んで続けてください。
core-system-this-history-position-is-invalid = この履歴の位置は無効です。
core-system-choose-a-commit-to-blame = ブレームするコミットを選択してください。
core-system-could-not-read-this-file-for = このファイルについてブレームできませんでした。
core-system-this-file-exceeds-the-2-mb = このファイルは2 MBのblame制限を超えています。外部エディタで開いてください。
core-system-this-file-exceeds-the-100-000 = このファイルは100000行のblame制限を超えています。
core-system-is-not-a-file-in-this = "{ $file }" はこのリポジトリにないファイルです
core-system-could-not-read-this-file-it = このファイルを読み込めませんでした。移動または削除された可能性があります。
core-system-this-file-is-too-large-to = このファイルはコピーするには大きすぎます。
core-system-this-is-a-binary-file-so = これはバイナリファイルですので、テキストとしてコピーできません。
core-system-git-version-check-timed-out = Git バージョンチェックのタイムアウト。
core-system-git-could-not-start-requirement = GitCraft には Git 2.38 以上が必要です。Git を起動できませんでした。 設定 > 実験 > Git 実行ファイルをチェックしてください。
core-system-git-is-too-old = GitCraftには Git 2.38 以上が必要です。設定された実行ファイルは Git { $version } を報告します。
core-system-git-reported-no-version = GitCraft には Git 2.38 以上が必要です。設定された実行ファイルは Git バージョンを報告していません。
core-system-history-filters-must-be-at-most = 履歴フィルターは最大4096バイトでなければならず、NUL文字を含めることはできません。
core-system-enter-dates-in-yyyy-mm-dd = 日付はYYYY-MM-DD形式で入力してください。
core-system-the-end-date-must-be-on = 終了日は開始日以降である必要があります。
core-system-choose-a-supported-content-search-mode = サポートされているコンテンツ検索モードを選択します。
core-system-enter-a-repository-relative-path-using = 前スラッシュを使ってリポジトリに対する相対パスを入力してください。
core-system-a-git-read-stopped-unexpectedly = Git の読み込みが予期せず停止しました
core-system-git-status-read-stopped-unexpectedly = Git の状態読み込みが予期せず停止しました
core-system-file-mode-changed = ファイルモードを{ $old }から{ $new }に変更
core-system-partial-changes-and-text-patch-export = 部分的な変更やテキストパッチのエクスポートには UTF-8 のパッチコンテンツが必要です。 元のバイトを保持するためにファイル全体をステージ化するか、まずは明示的に UTF- 8 に変換してください。
core-system-large-diff-use-the-virtualized-comparison = 大規模な差分: 仮想比較またはファイル全体のアクションを使用してください。
core-system-binary-file = バイナリファイル
core-system-history-changed-reload-the-repository-to = 履歴が変更されました。続行するにはリポジトリを再読み込みしてください。
core-system-could-not-create-a-cancellable-git = キャンセル可能な Git ジョブを作成できませんでした: { $error }
core-system-could-not-start-git = git を起動できませんでした: { $error }
core-system-could-not-read-the-selected-git = 選択した Git LFS ポインタを読み込めませんでした。ファイルを更新してもう一度試してください。
core-system-the-lfs-pointer-changed-refresh-the = LFS ポインタが変更されました。ファイルを更新して新しいオブジェクト ID を確認してください。
core-system-git-lfs-kept-the-pointer-because = Git LFS はオブジェクトをキャッシュできなかったのでポインタを保持しました。LFS エンドポイントとダウンロードの設定を確認してください。
core-system-the-working-copy-no-longer-has = 作業コピーにはもはやこのポインタがありません。既存のファイルの内容は保持されました。
core-system-this-pointer-uses-a-git-lfs = このポインタは Git LFS 拡張を使用しています。リポジトリの Git LFS コンテキストで復元してください。
core-system-the-pointer-differs-from-the-current = ポインタが現在のコミットまたはステージされたバージョンと異なります。復元する前にファイルを確認してください。
core-system-the-working-pointer-is-unavailable = 作業ポインタは利用できません。
core-system-the-working-pointer-changed-review-the = 作業中のポインタが変更されました。復元する前にファイルを確認してください。
core-system-git-lfs-did-not-report-a = Git LFS はローカルキャッシュを報告しませんでした。
core-system-download-the-git-lfs-object-before = 作業コピーポインタを置き換える前に Git LFS オブジェクトをダウンロードします。
core-system-the-cached-lfs-object-is-larger = キャッシュされた LFS オブジェクトは検証したサイズより大きい。
core-system-the-cached-lfs-object-failed-verification = キャッシュされた LFS オブジェクトの検証に失敗しました。作動ポインタを保持しました。
core-system-the-working-pointer-changed-while-reading = キャッシュされたオブジェクトを読み込む間に、作業ポインタが変更されました。
core-system-repository-scan-canceled = リポジトリのスキャンをキャンセルしました。
core-system-could-not-scan-this-folder = このフォルダをスキャンできませんでした: { $error }
core-system-branch-is-required = { $branch } ブランチが必要です。

core-system-gitflow-name-is-required =
    { $kind ->
        [feature] 機能名が必要です
        [release] リリース名が必要です
       *[hotfix] ホットフィックス名が必要です
    }

core-system-unknown-gitflow-branch-type = 未知の Gitflow ブランチタイプ

core-system-gitflow-branch-required-to-start =
    { $kind ->
        [feature] { $branch }ブランチはフィーチャーを開始するために必要です。
        [release] リリースを開始するには{ $branch }ブランチが必要です
       *[hotfix] ホットフィックスを開始するには{ $branch }ブランチが必要です
    }

core-system-unknown-gitflow-branch-type-2 = 未知の Gitflow ブランチタイプ。
core-system-the-tag-is-invalid = タグ{ $tag }は無効です。
core-system-tag-exists-and-does-not-point = タグ { $tag } は存在し、コミットに指向していません。

core-system-gitflow-branch-required-to-finish-this =
    { $kind ->
        [feature] このフィーチャーを完了するには{ $branch }ブランチが必要です
        [release] このリリースを完了するには{ $branch }ブランチが必要です
       *[hotfix] このホットフィックスを完了するには{ $branch }ブランチが必要です
    }

core-system-the-target-branch-is-checked-out = 対象ブランチ { $branch } は { $path } でチェックアウトされています。
core-system-tag-already-exists-and-does-not = タグ{ $tag }は既に存在しており、この未完の操作に一致しません。

core-system-gitflow-nothing-to-finish =
    { $kind ->
        [feature] 完了する機能がありません
        [release] 完了するリリースがありません
       *[hotfix] 完了するホットフィックスがありません
    }

core-system-branch-is-required-to-finish-feature = フィーチャーを完了するには{ $branch }ブランチが必要です

core-system-gitflow-branch-required-to-finish =
    { $kind ->
        [feature] フィーチャーを完了するには{ $branch }ブランチが必要です
        [release] リリースを完了するには{ $branch }ブランチが必要です
       *[hotfix] ホットフィックスを完了するには{ $branch }ブランチが必要です
    }

core-system-a-default-branch-could-not-be = デフォルトブランチを決定できませんでした。比較対象となるデフォルトブランチが必要です。
core-system-git-returned-an-incomplete-branch-record = Git は不完全なブランチレコードを返しました。
core-system-could-not-inspect-gitmodules = .gitmodulesを検査できませんでした: { $error }
core-system-gitmodules-must-be-a-regular-file = .gitmodulesは通常のファイルである必要があります
core-system-could-not-read-gitmodules = .gitmodules を読み込めませんでした: { $error }
core-system-gitmodules-exceeds-the-1-mib-review = .gitmodulesは1 MiBのレビュー制限を超えています
core-system-the-path-is-no-longer-listed = パスが.gitmodulesに記載されていません。
core-system-more-than-one-submodule-uses-this = 複数のサブモジュールがこのパスを.gitmodulesで使用しています。
core-system-enter-a-remote-url-or-path = リモート URL またはパスをコントロール文字なしで入力してください。
core-system-could-not-resolve-repository-folder = リポジトリフォルダを解決できませんでした: { $error }
core-system-resolve-the-linked-submodule-folder-before = URL を更新する前にリンクされたサブモジュールフォルダを解決します。
core-system-gitmodules-changed-since-this-review-open = このレビュー以降、.gitmodulesが変更されました。サブモジュールの詳細を再度開いてください。
core-system-this-revision-uses-git-lfs = このリビジョンはGit LFSを使用しています。Git LFSをインストールし、git lfs installを実行してから、再度チェックアウトしてください。
core-system-git-lfs-version-check-timed-out = Git LFS バージョンチェックのタイムアウト。
core-system-could-not-check-the-target-tree = ターゲットツリーの Git LFS 属性をチェックできませんでした。
core-system-could-not-read-the-target-trees = ターゲットツリーの Git LFS 属性を読み込めませんでした。
core-system-git-lfs-configuration-check-timed-out = Git LFS 設定チェックのタイムアウト。
core-system-git-lfs-did-not-report-its = Git LFS はキャッシュの位置を報告しませんでした。
core-system-cache-cleanup-is-unavailable-for-a = カスタムまたは共有のGit LFSストレージディレクトリではキャッシュのクリーンアップは利用できません。
core-system-git-lfs-returned-an-unrecognized-cache = Git LFS は認識できないキャッシュ候補を返しました。Git LFS を更新してもう一度試してください。
core-system-a-git-lfs-cache-object-points = Git LFS キャッシュオブジェクトは、期待される位置の外側を指す。
core-system-git-lfs-returned-incomplete-cache-details = Git LFS は不完全なキャッシュの詳細を返しました。Git LFS を更新してやり直してください。
core-system-git-returned-incomplete-lockable-attributes = Git は不完全なロック可能な属性を返しました。
core-system-the-git-lfs-lock-server-did = Git LFS ロックサーバが応答しませんでした。
core-system-the-git-lfs-server-did-not = Git LFSサーバーが検証済みのロック所有権を返しませんでした。
core-system-missing-git-lfs-lock-id = Git LFS ロック ID が欠けています。
core-system-missing-git-lfs-lock-path = Git LFS ロックパスがありません。
core-system-an-ignore-rule-must-be-a = 無視ルールはテキストの一行でなければなりません。
core-system-could-not-read-gitignore-its-contents = .gitignoreを読み込めませんでした。内容は保持されました。: { $error }
core-system-this-gitignore-contains-binary-or-unsupported = この .gitignore にはバイナリまたはサポートされていないエンコーディングされたデータが含まれています。その内容は保持されました。
core-system-choose-an-empty-folder-for-a = 新しいリポジトリのための空のフォルダを選択してください。既存のファイルは変更されません。
core-system-repository-created-but-git-lfs-setup = リポジトリは作成されましたが、Git LFSのセットアップが完了しませんでした: { $message }。Git LFSのインストールと既存のpre-pushフックを確認してから、リポジトリ設定でLFSを初期化し直してください。
core-system-text-cannot-be-saved-as = このテキストは { $encoding } として保存できません。すべての文字を保存するには UTF-8 として保管してください。
core-system-set-your-name-and-email-profiles = まず、名前とメールアドレス（プロファイルまたはアカウント）を設定してください。
core-system-a-gpg-passphrase-cannot-contain-line = GPG パスフレーズには行切りは含まれません。
core-system-the-key-was-created-but-could = キーは作成されましたが、後で見つけることができませんでした。
core-system-no-public-key-found-for = { $key } の公開鍵が見つかりませんでした
core-system-the-backup-files-or-git-operation = バックアップファイルまたは Git 操作が変更されました。削除する前に候補を再確認してください。
core-system-gitcraft-is-closing = GitCraft を終了します。
core-system-request-cancelled = リクエストがキャンセルされました
core-system-the-request-timed-out = リクエストがタイムアウトしました。
core-system-read-cancelled-or-timed-out = 読み込みがキャンセルされたかタイムアウトしました
core-system-git-command-timed-out-review-the = Gitコマンドがタイムアウトしました。再試行する前にリポジトリの状態を確認してください。
core-system-git-read-cancelled-or-timed-out = Gitの読み取りがキャンセルされたかタイムアウトしました。
core-system-git-output-exceeded-the-read-budget = Git 出力が読み込み予算を超えました
core-system-these-commits-include-a-merge-interactive = これらのコミットにはマージが含まれています。マージコミットの上でのインタラクティブリベースはサポートされていません。
core-system-could-not-locate-the-repositorys-git = リポジトリの Git ディレクトリを見つけられませんでした。
core-system-finish-or-abort-the-current-replay = 次のプランを開始する前に、現在のリプレイを完了または中止してください。
core-system-each-replay-step-must-identify-a = 各リプレイステップは、コミットをそのフルハッシュで識別しなければならない。
core-system-a-replay-command-must-be-one = リプレイコマンドは、最大8192バイトの空でない1行である必要があります。
core-system-the-replay-plan-contains-a-merge = リプレイプランにマージコミットが含まれています。親を選択するために個別にチェリーピックしてください。
core-system-could-not-prepare-a-merge-conflict = マージコンフリクトの準備ができませんでした。{ $error }
core-system-the-folder-doesnt-exist = フォルダ { $path } は存在しません
core-system-is-not-a-git-repository = { $path }は Git リポジトリではありません
core-system-the-selected-commit-is-no-longer = 選択したコミットはもはや利用できません。
core-system-the-selected-commit-is-invalid = 選択されたコミットは無効です。
core-system-this-repositorys-remote-isnt-on-a = このリポジトリのリモートは接続されたサービス ({ core-hosting-settings }) にない。
core-system-enter-a-folder-name-without-parent = 親ディレクトリを含まないフォルダ名を入力してください。
core-system-no-available-clone-folder-name-was = 利用可能なクローンフォルダ名が見つかりませんでした。別の名前または親フォルダを選択してください。
core-system-enter-a-repository-url-or-path = コマンドオプションなしでリポジトリのURLまたはパスを入力してください。
core-system-use-a-single-valid-folder-name = 選択した親フォルダ内に有効なフォルダ名を一つ使用してください。
core-system-folder-already-exists-try = フォルダ { $name } は既に存在します。{ $available } を試してください。
core-system-lfs-required-history-downloaded = { core-system-this-revision-uses-git-lfs } Git履歴が { $folder } にダウンロードされました。
core-system-the-repository-was-cloned-but-its = リポジトリはクローンされましたが、サブモジュールは初期化できませんでした: { $message }
core-system-the-repository-was-cloned-but-the = リポジトリはクローンされましたが、スパースチェックアウトを設定できませんでした: { $message }
core-system-settings-path-has-no-parent = 設定パスには親がありません
core-system-invalid-preferences-were-preserved-in = { $saved }に無効な設定が保存されています。
core-system-could-not-read-the-existing-preferences = { $path }:{ $error }を読めませんでした。既存の設定を保持しました。
core-system-restored-preferences-from-the-last-readable = 最後の読み取り可能なバックアップから設定を復元しました。
core-system-no-readable-backup-was-available = { $warning } 読み取り可能なバックアップがありません。
core-system-preferences-must-be-a-json-object = 設定は JSON オブジェクトでなければなりません。
core-system-preferences-on-disk-are-invalid-restart = ディスク上の設定は無効です。保存する前に復元するために再起動してください。
core-system-could-not-lock-the-preferences = 設定をロックできませんでした: { $error }
core-system-failed-to-open-path = パスを開けませんでした
core-system-failed-to-open = 開けませんでした: { $error }
core-system-the-stash-message-contains-an-invalid = スタッシュメッセージに無効な文字が含まれています。
core-system-git-could-not-resolve-the-stash = Git はスタッシュパスを解決できませんでした。
core-system-this-repository-does-not-have-a = このリポジトリには、GitCraftが安全に編集できるファイルベースのスタッシュログがありません。
core-system-could-not-lock-the-stash-list = スタッシュリストをロックできませんでした。: { $error }
core-system-that-stash-no-longer-exists = そのスタッシュは存在しません。
core-system-the-selected-stash-moved-refresh-and = 選択したスタッシュが移動しました。更新してもう一度お試しください。
core-system-the-stash-log-is-incomplete = スタッシュログが不完全です。
core-system-the-stash-log-entry-has-no = スタッシュログのエントリにメッセージフィールドがありません。
core-system-the-stash-order-changed-refresh-and = スタッシュの順序が変更されました。更新してもう一度お試しください。
core-system-the-repository-window-has-closed = リポジトリウィンドウが閉じました。
core-system-paste-at-most-256-kb-at = ターミナルに一度に最大256 KBを貼り付けてください。
core-system-that-terminal-has-closed = ターミナルは閉鎖された
core-system-terminal-input-is-busy-or-closed = ターミナルの入力がビジーまたは閉じています。入力を送信する前に待ってください。
core-system-the-update-feed-names-an-invalid = 更新フィードの名前は無効なバージョンです。
core-system-the-newest-release-has-no-update = 最新のリリースは、このプラットフォームの更新はありません。
core-system-the-update-feed-has-an-invalid = 更新フィードには無効なダウンロードアドレスが含まれています。
core-system-the-update-feed-has-an-insecure = 更新フィードには安全でないダウンロードアドレスが含まれています。
core-system-the-update-signature-is-malformed = 更新署名が不正です。
core-system-the-update-public-key-is-invalid = 更新公開鍵が無効です。
core-system-the-updates-signature-doesnt-match-it = 更新の署名が一致しません。インストールされていません。
core-system-the-update-is-signed-for-version = アップデートはバージョン{ $signed }に署名されていますが、{ $version }ではありません。
core-system-this-copy-was-installed-from-a = このコピーはパッケージからインストールされています。GitHub Releasesから新しいDEBまたはRPMパッケージをインストールしてください。
core-system-updates-arent-available-on-this-platform = このプラットフォームでは更新が利用できません。
core-system-the-update-feed-answered = 更新フィードは{ $status }だ
core-system-the-update-feed-is-too-large = 更新フィードが大きすぎます。
core-system-the-update-feed-is-not-valid = 更新フィードは有効ではありません。
core-system-could-not-save-the-update = 更新を保存できませんでした: { $error }
core-system-the-download-answered = ダウンロードは{ $status }で完了しました。
core-system-the-update-is-too-large = 更新は大きすぎます。
core-system-could-not-find-gitcraft = GitCraft を見つけられませんでした: { $error }
core-system-could-not-identify-this-gitcraft-process = この GitCraft プロセスを識別できませんでした: { $error }
core-system-could-not-schedule-the-installer = インストーラをスケジュールできませんでした: { $error }
core-system-this-copy-is-not-an-appimage = このコピーは AppImage ではありません。
core-system-could-not-find-gitcrafts-application-bundle = GitCraft のアプリケーションバンドルが見つかりませんでした。
core-system-could-not-locate-windows-powershell = Windows PowerShell を見つけることができませんでした。
core-system-could-not-find-the-installed-gitcraft = GitCraftが見つかりません。
core-system-could-not-start-gitcraft-again = GitCraft を再起動できませんでした: { $error }
core-system-the-update-is-not-an-appimage = アップデートは AppImage ではありません。
core-system-the-appimage-has-no-folder = AppImage にフォルダがありません。
core-system-could-not-write-the-update-next = AppImage の隣に更新を書き込めませんでした: { $error }
core-system-could-not-replace-the-appimage = AppImage を置き換えることはできませんでした: { $error }
core-system-could-not-find-a-package-manager = 更新をインストールするパッケージマネージャが見つかりませんでした。
core-system-could-not-find-pkexec = 管理者権限を要求するpkexecが見つかりません。パッケージマネージャーでアップデートしてください。
core-system-could-not-ask-for-administrator-permission = 管理者の権限を要求できませんでした: { $error }
core-system-the-package-installer-failed = パッケージインストーラが失敗しました: { $error }
core-system-the-package-installer-exited-with = パッケージインストーラはコード { $code } で終了しました。
core-system-the-application-has-no-folder = アプリケーションにフォルダがありません。
core-system-could-not-unpack-the-update-next = GitCraft の隣の更新を解凍できませんでした: { $error }
core-system-could-not-unpack-the-update = 更新を解凍できませんでした: { $error }
core-system-the-update-holds-no-application = アップデートにアプリケーションがありません。
core-system-could-not-move-the-current-gitcraft = 現在のGitCraftを移動できませんでした。: { $error }
core-system-could-not-install-the-update = 更新をインストールできませんでした: { $error }
core-system-cannot-watch = { $directory } を監視できません: { $error }
core-system-workspace = ワークスペース
core-system-could-not-write-the-workspace = ワークスペースに書き込めませんでした: { $error }
core-system-the-workspace-file-is-larger-than = ワークスペースファイルが 1 MiB 以上です。
core-system-could-not-read-the-workspace = ワークスペースを読み込めませんでした: { $error }
core-system-this-is-not-a-gitcraft-workspace = これは GitCraft ワークスペースファイルではありません。
core-system-imported-workspace = インポートされたワークスペース
core-system-the-workspace-file-is-larger-than-2 = ワークスペースファイルが 8 MiB 以上です。
core-system-could-not-read-the-workspace-folders = ワークスペースフォルダを読み込めませんでした: { $error }
core-system-folder-path-is-missing = フォルダのパスがありません
core-system-a-block-comment-in-the-workspace = ワークスペースのブロックコメントが不完全です。
core-system-this-linked-worktree-is-no-longer = このリンクされたワークツリーは登録されていません。
core-system-choose-a-worktree-folder-and-enter = ワークツリーフォルダを選択し、有効なブランチ名を入力してください。
core-system-the-folder-already-has-a-worktree = フォルダ { $path } にはすでにワークツリーがあります。
core-system-is-already-checked-out-at = { $branch }は既に{ $path }でチェックアウト
core-system-the-folder-already-contains-files-choose = フォルダ { $path } には既にファイルが含まれています。空のフォルダか新しいフォルダを選択してください。
core-system-could-not-use = { $path } を使用できませんでした。{ $error }
core-system-enter-a-valid-name-for-the = 新しいブランチの有効な名前を入力してください。
core-system-the-branch-already-exists-choose-the = { $branch } 番のブランチは既に存在します。既存のブランチを選択するか、新しい名前を入力してください。
core-system-the-worktree-is-locked-disconnected-or = ワークツリーがロックされているか、切断されているか、または移動しました。更新して再度確認してください。
core-system-could-not-remove-the-stale-worktree = 古いワークツリーの登録を削除できませんでした。{ $error }
core-system-the-worktree-registry-is-outside-the = ワークツリーレジストリがリポジトリの外にあります。
core-system-the-worktree-is-locked-or-its = ワークツリーがロックされているか、Gitリンクが変更されました。
core-system-the-worktree-registration-is-ambiguous-or = ワークツリーの登録が曖昧であるか、リダイレクトされています。
core-system-gits-registration-for-this-folder-could = このフォルダのGitの登録が見つかりませんでした。
core-system-the-worktree-was-reconnected-or-locked = ワークツリーが再接続されたか、ロックされました。更新してもう一度お試しください。
core-system-runtime-directory-not-private = ランタイムディレクトリ{ $path }は現在のユーザが所有し、権限0700を持つ必要があります。
core-system-storage-directory-changed = ストレージディレクトリ { $path } が変更されました。そのディレクトリーに保存する前に GitCraft を再起動してください。
core-system-storage-entry-not-file = ストレージエントリ{ $path }は通常のファイルではありません。
core-system-storage-entry-not-owned = ストレージエントリ { $path } は現在のユーザーに属している必要があり、他のユーザーによって書き込みが許可されていません。
core-system-storage-record-invalid = { $path } のストレージメタデータは無効または互換性がありません。続行する前に修復してください。
core-system-storage-lock-not-owned = ストレージロック { $path } は現在のユーザーに属している必要があります。
core-system-storage-directory-not-owned = ストレージディレクトリ{ $path }は現在のユーザのものでなければなりません。
core-system-migration-conflict = { $path } に記録された移行はこのプロファイルと衝突しています。元の場所に復元するか、手動で不完全なプロファイルを復元してください。
core-system-migration-no-readable-preferences = 選択されたレガシープロファイルには読み取り可能な設定やバックアップがありません。GitCraftを開始する前に設定を復元してください。
core-system-sample-path-not-utf8 = データフォルダ { $path } はGitCraftがGitに渡せない文字を含んでいるため、サンプルプロジェクトを作成できません。
core-system-formatter-executable = 絶対パスを使用して実行可能なフォーマッタを選択してください。
core-system-formatter-input-limit = 外部フォーマッタは最大1 MiBのファイルをサポートします。
core-system-formatter-failed = 外部フォーマッタが失敗しました。{ $error }
core-system-formatter-invalid = フォーマットは空かつ無効な UTF-8 テキストを返しました。
core-system-formatter-output-limit = フォーマット機が出力限界を超えた。
core-system-duplicate-job = この Git 操作は既に実行中です。
