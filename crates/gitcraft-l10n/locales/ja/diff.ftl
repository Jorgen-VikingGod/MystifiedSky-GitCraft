diff-unstaged = 未ステージ
diff-staged = ステージ済み
diff-working-folder = ワーキングフォルダ
diff-copy-previous-path = 前のパスをコピー
diff-previous-path = 前のパス
diff-copy-current-path = 現在のパスをコピー
diff-current-path = 現在のパス
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB
diff-size-bytes = { $count }バイト
diff-cached-locally = ローカルにキャッシュ済み
diff-download-required = ダウンロードが必要です
diff-git-lfs-status-unavailable = Git LFS ステータスが利用できません
diff-git-lfs-object = Git LFS オブジェクト
diff-object = オブジェクト { $oid }
diff-object-2 = オブジェクト { $old } → { $oid }
diff-install-or-enable-git-lfs-to = 保存されたオブジェクトを回復するには Git LFS をインストールまたは有効にします。
diff-the-working-file-contains-a-pointer = 作業中のファイルにはポインタが含まれています。復元する前にオブジェクトをダウンロードしてください。
diff-gitcraft-could-not-verify-this-pointer = GitCraftはこのポインタをステージ済みおよびコミットされたファイルに対して検証できませんでした。それらのバージョンとGit LFS拡張機能を確認してください。
diff-restore-the-working-file-to-replace = 作業中のファイルを復元し、ポインタをキャッシュされた内容に置き換えます。
diff-download-this-revisions-object-to-the = このリビジョンのオブジェクトをローカルキャッシュにダウンロードします。
diff-the-object-is-available-in-the = これは、このリビジョンのキャッシュにオブジェクトが存在するということです。
diff-download-object = ダウンロードオブジェクト
diff-restore-working-file = 作業中のファイルを復元
diff-reveal-working-file = 作業中のファイルを表示
diff-file-exceeds-the-preview-limit = ファイルはプレビューの制限 { $limit } を超えています
diff-binary-file = バイナリファイル
diff-after = アフター
diff-before = 前へ
diff-load-preview-up-to-20-mib = プレビューを読み込む (最大 20 MiB)
diff-the-file-no-longer-matches-the = ファイルがエンコーディングプレビューと一致しません。保存する前にフォーマットを再度確認してください。
diff-encoding = エンコーディング
diff-keep-current-encoding = 現在のエンコーディングを保持
diff-utf-8-with-bom = BOM を含む UTF-8
diff-line-endings = 改行コード
diff-keep-normal-save-behavior = 通常の保存挙動を維持
diff-convert-all-to-lf = すべて LF に変換
diff-convert-all-to-crlf = すべて CRLF に変換

diff-only-the-line-endings-changed =
    改行コードのみが変更されました。各行は変更なしとして表示されます。
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF と LF の混在
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF と LF の混在
    }

diff-preview = プレビュー
diff-review-file-format = ファイルフォーマットを見直す
diff-file-format-preview-unavailable = ファイル形式のプレビューが利用できません

diff-file-format-summary =
    { $file }

    リポジトリデコーダ · { $decoder }
    新しいエディタ行 · { $editor_endings }

    ディスク上
    { $original_encoding } · { $original_lines } · { $original_bytes ->
       *[other] { $original_bytes }バイト
    }

    保存後
    { $output_encoding } · { $output_lines } · { $output_bytes ->
       *[other] { $output_bytes }バイト
    }

diff-preview-file-format = プレビューファイル形式
diff-save-reviewed-format = 改訂されたフォーマットを保存
diff-the-editor-changed-review-the-file = エディタが変更されました。ファイルフォーマットを再確認してください。
diff-saved = { $name } を保存しました
diff-save-this-file-as-utf-8 = このファイルを UTF-8 で保存しますか？
diff-the-current-encoding-cannot-represent-every = 現在のエンコーディングではすべての文字を表現できません。元のファイルは変更されていません。テキストをバイトオーダーマーク付きのUTF-8に変換して保持しますか？
diff-save-as-utf-8 = UTF-8 で保存
diff-some-bytes-could-not-be-decoded = いくつかのバイトを復号できませんでした。編集する前に正しいリポジトリエンコーディングを選択してください。
diff-back-to-commit-details-esc = コミットの詳細に戻る（Esc）
diff-back-to-comparison-esc = 比較に戻る (Esc)
diff-back-to-working-changes-esc = 作業中の変更に戻る (Esc)
diff-unstage-file = ファイルのステージを解除
diff-stage-file = ファイルをステージ
diff-binary = バイナリ
diff-previous-change = 前の変更
diff-next-change = 次の変更
diff-previous-change-shortcut = 前の変更 ({ $shortcut })
diff-next-change-shortcut = 次の変更 ({ $shortcut })
diff-diff-view = Diff ビュー
diff-file-view = ファイルビュー
diff-hunk-view = 変更箇所表示
diff-inline-view = インラインビュー
diff-split-view = スプリットビュー
diff-diff-display-settings = Diff 表示の設定
diff-display = ディスプレイ
diff-word-wrap = 折り返し
diff-moved-to-line = 行 { $line } に移動
diff-moved-from-line = 行 { $line } から移動
diff-collapse-unchanged-lines = 変更されていない行を折り畳む
diff-show-hidden-unchanged-lines = 変更されていない { $count } 行を表示
diff-diff-options = Diff オプション
diff-whitespace = スペース
diff-show-all-whitespace-changes = すべての空白の変更を表示
diff-ignore-whitespace-at-line-ends = 行末の空白を無視する(I)
diff-ignore-changes-in-indentation-and-spacing = 字下げと間隔の変更を無視
diff-ignore-all-whitespace = すべての空白を無視
diff-line-matching = 線マッチング
diff-algorithm-git-default = Git デフォルト
diff-algorithm-myers = マイヤーズ
diff-algorithm-minimal = 最小限
diff-algorithm-patience = 忍耐
diff-algorithm-histogram = ヒストグラム
diff-context-lines = 文脈行
diff-reset-diff-options = Diff オプションをリセット
diff-preview-the-markdown = Markdown のプレビュー
diff-show-the-markdown-code = Markdown コードを表示
diff-find-in-file = ファイル内で検索
diff-lfs-locked-by-you = あなたがロックした LFS
diff-another-user = 別のユーザーが
diff-lfs-locked-by = { $owner }によるLFSロック
diff-could-not-verify-lfs-lock = LFS ロックを検証できませんでした
diff-checking-lfs-lock = LFS ロックをチェック…
diff-lfs-read-only = LFS 読み取り専用
diff-lock-file = ファイルをロック
diff-edit-in-working-directory = ワーキングディレクトリで編集
diff-edit-this-file = このファイルを編集
diff-edit-the-working-folder-copy-of = このファイルのワーキングフォルダのコピーを編集
diff-save-changes = 変更を保存
diff-save-ctrl-s = 保存 (Ctrl+S)
diff-cancel = キャンセル
diff-review-format = レビューフォーマット…
diff-blame = ブレーム
diff-history = 履歴
diff-open-the-current-file-in-your = 現在のファイルを設定されたエディタで開きます
diff-open-working-copy = 作業コピーを開く
diff-this-file-does-not-exist-in = このファイルは作業ディレクトリに存在しません。
diff-loading = 読み込み中…
diff-this-diff-exceeded-the-hunk-limit = この diff はハンクの制限を超えています。ファイルレベルのアクションでの比較を表示しています。
diff-find-in-modified = 変更されたファイル内を検索
diff-find-in-original = オリジナルで検索
diff-comparing = 比較中…
diff-loading-diff = diff を読み込み中…
diff-no-text-changes-to-show = 表示するテキストの変更はありません。
diff-show-unchanged-lines-above = 上に{ $count }行の変更されていない行を表示
diff-show-unchanged-lines-below = { $count } 行目の未変更行を表示
diff-stage-hunk = ハンクをステージ
diff-stage-lines = ステージ{ $count }線
diff-discard-hunk = 変更箇所を破棄
diff-discard-lines = { $count } 行の変更を破棄
diff-stash-hunk = ハンクをスタッシュ
diff-stash-selected-lines = 選択した行をスタッシュ
diff-unstage-hunk = ハンクをアンステージ
diff-unstage-lines = アンステージ{ $count }ラインズ
diff-stash-lines = { $count }行をスタッシュ
diff-select-all-changes-in-hunk = ハンクのすべての変更を選択
diff-clear-line-selection = 線選択をクリア
diff-copy-lines = { $count } 行をコピー
diff-copy-hunk = ハングをコピー
diff-revert-hunk-in-working-tree = ワーキングツリーのハンクをリバート
diff-revert-lines-in-working-tree = ワーキングツリーの { $count } 行を戻す
diff-apply-the-inverse-of-this-hunk = このハンクの逆を作業ディレクトリに適用
diff-discard-lines-confirm = { $count } 行の変更を破棄しますか？
diff-discard-this-hunk = このハングを破棄しますか？
diff-discard = 破棄
diff-these-changes-are-removed-from-the = これらの変更は作業フォルダから削除されます。 元に戻すで取り消すことができます。

diff-fold-line =
    { $action ->
        [unfold] 行 { $line } を展開
       *[fold] 行 { $line } を折りたたむ
    }

diff-go-to-sticky-line = 行 { $line } に移動
diff-fold-all = 全て折りたたむ
diff-unfold-all = 全て展開
diff-side-by-side = サイドバイサイド
# A picture comparison that slides the after picture over the before one behind a divider.
diff-swipe = スワイプ
# A picture comparison that fades the after picture over the before one.
diff-onion-skin = オニオンスキン
# A picture comparison that highlights the pixels the two versions disagree on.
diff-difference = 差分
# The Image pane of a picture change, beside File and Diff.
diff-image-view = 画像
# What a screen reader calls the swipe divider, and how to move and pan it.
diff-swipe-position = スワイプ位置
diff-swipe-how-to = ドラッグで仕切りを移動し、Shift を押しながらドラッグしてパンするか、フォーカスを当てて矢印キーで操作します。
# Why the Swipe, Onion skin and Difference modes are off when one version of the picture is missing.
diff-needs-both-versions = 両方のバージョンが必要です
diff-fit = フィット
diff-actual-size = 実際のサイズ
diff-show-one-image-pixel-per-screen = スクリーンピクセルごとに画像ピクセ尔を表示
diff-linked-zoom = リンクされたズーム
diff-after-opacity = 不透明度の後
diff-drag-to-pan-both-images = 両画像をパノラマにドラッグ
diff-drag-to-pan = ドラッグで移動
# How large a difference per colour channel still counts as unchanged in Difference mode.
diff-image-sensitivity = 感度
diff-image-sensitivity-tip = ピクセルがどれだけ違えば変更とみなすかの基準です。低いほど厳密です。
# Shown while the two versions of a picture are compared off the interface thread.
diff-comparing-images = 画像を比較中…
# How much of the picture changed: $count pixels of $percent per cent.
diff-image-pixels-changed = { $count } ピクセルが変更されました（{ $percent } %）
diff-images-identical = 画像は同一です。
diff-image-different-sizes = 画像のサイズが異なります。重なり部分の外側の領域は変更とみなされます。
diff-image-compared-reduced = 縮小したサイズで比較しています。
diff-could-not-compare-images = これらの画像を比較できませんでした：{ $error }
# Shown when a picture's pixels are too many to compare pixel by pixel.
diff-image-too-large = { $width } × { $height } ピクセルは大きすぎて描画できません
diff-no-image = 画像なし
diff-loading-image = 画像を読み込み中…
diff-could-not-preview-this-image = この画像のプレビューを行えませんでした
diff-json-syntax-error = JSON 構文エラー。{ $error }
diff-synchronize-scrolling = スクロール同期
diff-resize-comparison-panes = 比較パネルのサイズを変更
diff-original = オリジナル
diff-modified = 変更済み
diff-cursor-undo = カーソル元に戻す
diff-cursor-redo = カーソルやり直し
diff-copy-with-syntax-highlighting = 構文強調表示を使ってコピー
diff-previous = 前の
diff-previous-match-shift-enter = 前の試合 (Shift+Enter)
diff-next = 次の
diff-next-match-enter = 次のマッチ (Enter)
diff-match-case = 大文字小文字を一致
diff-word = ワード
diff-match-whole-word = 単語全体を一致
diff-use-regular-expression = 正規表現を使う
diff-invalid-regular-expression = 無効な正規表現
diff-no-matches = 一致なし
diff-close-find = 検索を閉じる
diff-go-to-line-hint = 行(1-{ $lines })または行:列
diff-enter-a-line-from-1-to = 1 から { $lines } 行を入力
diff-close-go-to-line = 閉じる 行に移動
diff-open-a-text-file-to-go-to = 行に移動するテキストファイルを開きます
diff-replace = 置換
diff-show-replacement-controls = 置換コントロールを表示
diff-replace-with = 置換する
diff-replace-match = 置換を一致
diff-replace-all = すべて置換
diff-the-result-would-be-larger-than = 結果は8 MiB以上になるため、何も置き換えなかった。
diff-copy = コピー
diff-select-all = すべて選択
diff-diff-overview = Diff 概要
diff-minimap = ミニマップ
diff-minimap-status = 左側は、緑が追加、青が編集、赤が削除を示します。右側の2つのレーンは、ステージ済み変更が先、未ステージ変更が後を示します。
diff-gutter-staged = ステージ済み変更。右クリックでそのハングをステージ解除します。
diff-gutter-unstaged = 未ステージの変更。ハングアクションは右クリック。
diff-gutter-hunk = 差分ブロック { $number }
diff-more-unicode-characters-in-this-file = このファイルに Unicode 文字が追加されています。最初の 1,000 個のマッチを表示しています。
diff-invisible-unicode-character-u = ユニコードの暗号 U+{ $code }
diff-unicode-character-u-resembles = ユニコード U+{ $code } は { $other } に似ている
diff-unicode-character-u-resembles-u = Unicode文字 U+{ $code } は U+{ $other } に似ています。
diff-outline = アウトライン
diff-filter-symbols = フィルタ宣言とヘッダ
diff-outline-empty = 一致する宣言やヘッダがありません。
diff-outline-limit = 最初の{ $count }エントリからの結果を表示しています。
diff-outline-entry = { $line }  { $label }
diff-search-every-line = すべての線
diff-search-deletions = 削除された行
diff-search-additions = 追加された行
diff-search-context = 変更のない行
diff-inline-blame = インラインBlame
diff-inline-blame-paused = このファイルに未保存の編集があるため、インラインblameは一時停止します。
diff-inline-blame-stale = Blame はもはやこのファイルに一致しません。 差分を更新してもう一度試してください。
diff-json-compare = JSON 値を比較
diff-json-invalid = 両バージョンとも有効な JSON を含む必要があります。これらの変更を見るには、テキスト diff を使用してください。
diff-json-same = 解析された JSON 値は一致します。テキスト diff で重複キーや数値精度の違いを確認してください。
diff-json-shortened = 残りの変更を見るためにテキスト diff を開きます。

diff-json-result =
    各パスは以前の値 (-) と新しい値 (+) を表示します。配列は位置を使用します。重複キーは最後の値を使用します

    { $changes }

diff-external-update = ファイルは GitCraft 外部で変更されたか、または検証できませんでした。保存する前にディスクのバージョンを確認してください。
diff-copy-unsaved = 保存されていないテキストをコピー
diff-reload-working = ディスクから再読み込み
diff-format-buffer = 外部ツールでフォーマット
diff-formatter-error = フォーマットに失敗しました
diff-formatter-unchanged = フォーマットは同じテキストを返しました。
diff-formatter-title = フォーマットされたテキストのプレビュー
diff-formatter-review = フォーマットされたテキストを確認します。適用すると草稿が変更されます。ファイルに書き込むには別に保存してください。
diff-formatter-apply = 草稿に適用
diff-formatter-final-newline = 最終改行あり
diff-formatter-no-final-newline = 最終改行なし
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = 現在の行末数：{ $details }
diff-formatter-endings-after = フォーマットされた行末数: { $details }
diff-ignore-blank-lines = 空白行の変更を無視する(I)
diff-character-marks = 単語内の変更された文字を強調表示
diff-recovery-found = GitCraftがこのファイルについて未保存のドラフトを見つけました。復元するとファイルはディスク上で変更されません。
diff-recovery-restore = 草稿を復元
diff-recovery-remove = 保存された草稿を削除
diff-recovery-unavailable = ドラフトバックアップは利用できません。別のウィンドウがこのファイルを編集しているか、バックアップが書き込まれませんでした。
diff-recovery-conflict = ディスク上のファイルが変更されました。この草稿を閉じる前に、下のテキストをコピーしてください。GitCraft はディスクのバージョンを保持します。
diff-recovery-loading = 未保存の草稿をチェック…
diff-recovery-cleanup = GitCraft はバックアップを削除できませんでした。ファイルを再開して保存された草稿を見るか、もう一度削除してください。
diff-recovery-retry = 草稿バックアップを再試み
diff-structure-title = { $file } の構造変更
diff-structure-limit = バージョンごとに最大1 MiBのファイルを比較します。
diff-compare-toml = TOML 値を比較
diff-compare-json-lines = JSON 行を比較
diff-compare-blocks = 宣言の比較
diff-json-lines-invalid = 両方のファイルの一行にはJSON値が1つ含まれている必要があります。

diff-json-lines-result =
    最初のパス番号はレコードインデックスで、ゼロから始まります。以前の値は-、新しい値は+を使用します。重複したキーは最後の値を使用します。

    { $changes }

diff-toml-limit = TOML エントリが多すぎるか、パスが長すぎます。代わりに text diff を使用してください。
diff-toml-invalid = 両バージョンとも有効な TOML を含む必要があります。
diff-toml-same = 解析された TOML 値は一致します。コメントとキー順序は無視されます。

diff-toml-result =
    各パスは以前の値(-)と新しい値(+)を表示します。配列インデックスはゼロから始まります。

    { $changes }

diff-structure-source-limit = バージョンあたり最大20,000行、1行あたり最大2,000バイトまで比較します。
diff-structure-no-blocks = 名前付きブロックが認識されませんでした。テキスト差分を確認してください。
diff-structure-order = 宣言の順序が変更されました。
diff-structure-other = 認識ブロックの外側のテキストまたはレイアウトが変更されました。
diff-structure-same-blocks = 認識された宣言は一致します。詳細はテキストの diff を参照してください。

diff-structure-blocks =
    変更された宣言の前の(-)行と新しい(+)行の範囲。この概要は、宣言行に開き波括弧がある名前付きブロックを認識します。フォーマットを含めてテキストを比較します。

    { $changes }

diff-hunk-only-line-endings =
    改行コードのみが変更されました。
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF と LF の混在
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF と LF の混在
    }
