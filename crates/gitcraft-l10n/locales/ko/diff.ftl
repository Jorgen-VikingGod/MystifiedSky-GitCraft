diff-unstaged = 스테이징되지 않음
diff-staged = 스테이징됨
diff-working-folder = 작업 폴더
diff-copy-previous-path = 이전 경로 복사
diff-previous-path = 이전 경로
diff-copy-current-path = 현재 경로 복사
diff-current-path = 현재 경로
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB
diff-size-bytes = { $count } 바이트
diff-cached-locally = 로컬에 캐시됨
diff-download-required = 다운로드 필요
diff-git-lfs-status-unavailable = Git LFS 상태를 확인할 수 없습니다
diff-git-lfs-object = Git LFS 개체
diff-object = 객체 { $oid }
diff-object-2 = { $old }호 → { $oid }호
diff-install-or-enable-git-lfs-to = 저장된 객체를 복구하려면 Git LFS를 설치하거나 활성화하세요
diff-the-working-file-contains-a-pointer = 작업 파일에 포인터가 있습니다. 복원하기 전에 개체를 다운로드하십시오.
diff-gitcraft-could-not-verify-this-pointer = GitCraft가 이 포인터를 스테이징 및 커밋된 파일과 확인하지 못했습니다. 해당 버전 및 Git LFS 확장 프로그램을 확인하십시오.
diff-restore-the-working-file-to-replace = 작업 파일을 복원하여 포인터를 캐시된 내용으로 대체합니다.
diff-download-this-revisions-object-to-the = 이 리비전의 개체를 로컬 캐시로 다운로드합니다.
diff-the-object-is-available-in-the = 이 개체는 이 리비전의 캐시에 있습니다.
diff-download-object = 개체 다운로드
diff-restore-working-file = 작업 파일 복원
diff-reveal-working-file = 작업 파일 보기
diff-file-exceeds-the-preview-limit = 파일이 { $limit } 미리보기 한도를 초과합니다
diff-binary-file = 바이너리 파일
diff-after = 후
diff-before = 이전
diff-load-preview-up-to-20-mib = 미리보기 로드(최대 20 MiB)
diff-the-file-no-longer-matches-the = 파일이 더 이상 인코딩 미리보기와 일치하지 않습니다. 저장하기 전에 형식을 다시 검토하십시오.
diff-encoding = 인코딩
diff-keep-current-encoding = 현재 인코딩 유지
diff-utf-8-with-bom = BOM 포함 UTF-8
diff-line-endings = 줄 끝
diff-keep-normal-save-behavior = 일반 저장 동작 유지
diff-convert-all-to-lf = 모두 LF로 변환
diff-convert-all-to-crlf = 모두 CRLF로 변환

diff-only-the-line-endings-changed =
    줄 끝만 변경되었습니다. 모든 줄은 변경되지 않은 것으로 표시됩니다.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF 및 LF 혼합
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF 및 LF 혼합
    }

diff-preview = 미리 보기
diff-review-file-format = 파일 형식 검토
diff-file-format-preview-unavailable = 파일 형식 미리보기를 사용할 수 없습니다

diff-file-format-summary =
    { $file }

    저장소 디코더 · { $decoder }
    새 편집기 줄 · { $editor_endings }

    디스크에 저장됨
    { $original_encoding } · { $original_lines } · { $original_bytes ->
       *[other] { $original_bytes }바이트
    }

    저장 후
    { $output_encoding } · { $output_lines } · { $output_bytes ->
       *[other] { $output_bytes }바이트
    }

diff-preview-file-format = 미리보기 파일 형식
diff-save-reviewed-format = 검토된 형식 저장
diff-the-editor-changed-review-the-file = 편집기가 변경되었습니다. 파일 형식을 다시 확인하십시오.
diff-saved = { $name } 저장됨
diff-save-this-file-as-utf-8 = 이 파일을 UTF-8로 저장하시겠습니까?
diff-the-current-encoding-cannot-represent-every = 현재 인코딩으로 모든 문자를 표현할 수 없습니다. 원본 파일은 변경되지 않습니다. 텍스트를 보존하기 위해 이 파일을 바이트 순서 마크가 있는 UTF-8로 변환하시겠습니까?
diff-save-as-utf-8 = UTF-8로 저장
diff-some-bytes-could-not-be-decoded = 일부 바이트를 디코딩할 수 없습니다. 편집 전에 올바른 저장소 인코딩을 선택하세요.
diff-back-to-commit-details-esc = 커밋 세부 정보로 돌아가기 (Esc)
diff-back-to-comparison-esc = 비교 보기로 돌아가기 (Esc)
diff-back-to-working-changes-esc = 작업 중인 변경 사항으로 돌아가기 (Esc)
diff-unstage-file = 파일 스테이징 해제
diff-stage-file = 파일 스테이징
diff-binary = 바이너리
diff-previous-change = 이전 변경 사항
diff-next-change = 다음 변경 사항
diff-previous-change-shortcut = 이전 변경 사항 ({ $shortcut })
diff-next-change-shortcut = 다음 변경 사항 ({ $shortcut })
diff-diff-view = 차이 보기
diff-file-view = 파일 보기
diff-hunk-view = 청크 보기
diff-inline-view = 인라인 보기
diff-split-view = 스플릿 보기
diff-diff-display-settings = 차이 표시 설정
diff-display = 디스플레이
diff-word-wrap = 워드랩
diff-moved-to-line = { $line }번 줄로 이동
diff-moved-from-line = { $line }번 줄에서 이동
diff-collapse-unchanged-lines = 변경되지 않은 줄 접기
diff-show-hidden-unchanged-lines = 변경되지 않은 { $count }줄 보기
diff-diff-options = 차이 옵션
diff-whitespace = 공백
diff-show-all-whitespace-changes = 모든 공백 변경 사항 표시
diff-ignore-whitespace-at-line-ends = 줄 끝 공백 무시하기
diff-ignore-changes-in-indentation-and-spacing = 들여쓰기와 간격 변경 무시하기
diff-ignore-all-whitespace = 모든 공백 무시하기
diff-line-matching = 줄 일치
diff-algorithm-git-default = Git 기본값
diff-algorithm-myers = 마이어스
diff-algorithm-minimal = 최소
diff-algorithm-patience = 참을성
diff-algorithm-histogram = 히스토그램
diff-context-lines = 컨텍스트 라인
diff-reset-diff-options = Diff 옵션 초기화
diff-preview-the-markdown = Markdown 미리보기
diff-show-the-markdown-code = Markdown 코드 보기
diff-find-in-file = 파일에서 찾기
diff-lfs-locked-by-you = LFS가 잠겨있습니다
diff-another-user = 다른 사용자
diff-lfs-locked-by = LFS 로 잠겨 { $owner }
diff-could-not-verify-lfs-lock = LFS 잠금 확인 불가
diff-checking-lfs-lock = LFS 잠금 확인 중…
diff-lfs-read-only = LFS 읽기 전용
diff-lock-file = 파일 잠그기
diff-edit-in-working-directory = 작업 디렉터리에서 편집하기
diff-edit-this-file = 이 파일 편집
diff-edit-the-working-folder-copy-of = 이 파일의 작업 폴더 복사본 편집
diff-save-changes = 변경 사항 저장
diff-save-ctrl-s = 저장 (Ctrl+S)
diff-cancel = 취소
diff-review-format = 검토 형식…
diff-blame = 블레임
diff-history = 기록
diff-open-the-current-file-in-your = 설정된 편집기에서 현재 파일을 엽니다
diff-open-working-copy = 작업 사본 열기
diff-this-file-does-not-exist-in = 이 파일은 작업 디렉토리에 존재하지 않습니다.
diff-loading = 불러오는 중…
diff-this-diff-exceeded-the-hunk-limit = 이 diff는 덩어리 제한을 초과했습니다. 파일 수준 작업과 함께 전체 비교를 표시합니다.
diff-find-in-modified = 수정된 내용 찾기
diff-find-in-original = 원본에서 찾기
diff-comparing = 비교 중…
diff-loading-diff = diff 로딩…
diff-no-text-changes-to-show = 표시할 텍스트 변경 사항이 없습니다.
diff-show-unchanged-lines-above = 위의 변경되지 않은 { $count }줄 더 보기
diff-show-unchanged-lines-below = 변경되지 않은 { $count }개의 줄 더 보기
diff-stage-hunk = 청크 스테이징
diff-stage-lines = { $count }줄 스테이징
diff-discard-hunk = 청크 버리기
diff-discard-lines = { $count }줄 버리기
diff-stash-hunk = 청크 스태시
diff-stash-selected-lines = 선택된 줄 스태시
diff-unstage-hunk = 청크 스테이징 해제
diff-unstage-lines = { $count }줄 스테이징 해제
diff-stash-lines = { $count }줄 스태시
diff-select-all-changes-in-hunk = Hunk의 모든 변경 사항 선택
diff-clear-line-selection = 선택 영역 지우기
diff-copy-lines = { $count }줄 복사
diff-copy-hunk = 청크 복사
diff-revert-hunk-in-working-tree = 작업 트리에서 청크 되돌리기
diff-revert-lines-in-working-tree = 작업 트리에서 { $count }줄 되돌리기
diff-apply-the-inverse-of-this-hunk = 이 덩어리의 역을 작업 디렉터리에 적용하기
diff-discard-lines-confirm = { $count }줄 버리시겠습니까?
diff-discard-this-hunk = 이 청크 버릴까요?
diff-discard = 변경 사항 버리기
diff-these-changes-are-removed-from-the = 이러한 변경 사항은 작업 폴더에서 제거됩니다. 실행 취소 를 눌러 다시 가져올 수 있습니다.

diff-fold-line =
    { $action ->
        [unfold] { $line }번 줄 펼쳐
       *[fold] 접는 라인 { $line }
    }

diff-go-to-sticky-line = { $line }번 줄로 가기
diff-fold-all = 전체 접기
diff-unfold-all = 전체 펼치기
diff-side-by-side = 나란히
# A picture comparison that slides the after picture over the before one behind a divider.
diff-swipe = 스와이프
# A picture comparison that fades the after picture over the before one.
diff-onion-skin = 어니언 스킨
# A picture comparison that highlights the pixels the two versions disagree on.
diff-difference = 차이
# The Image pane of a picture change, beside File and Diff.
diff-image-view = 이미지
# What a screen reader calls the swipe divider, and how to move and pan it.
diff-swipe-position = 스와이프 위치
diff-swipe-how-to = 구분선을 드래그하여 이동하고, Shift를 누른 채 드래그하여 화면을 이동하거나, 포커스를 맞춘 후 방향 키를 사용하세요.
# Why the Swipe, Onion skin and Difference modes are off when one version of the picture is missing.
diff-needs-both-versions = 두 버전 모두 필요
diff-fit = 맞춤
diff-actual-size = 실제 크기
diff-show-one-image-pixel-per-screen = 화면 픽셀당 하나의 이미지 픽셀 보이기
diff-linked-zoom = 연결된 확대/축소
diff-after-opacity = 불투명도 후
diff-drag-to-pan-both-images = 두 이미지 모두 이동하여 보기
diff-drag-to-pan = 드래그하여 이동
# How large a difference per colour channel still counts as unchanged in Difference mode.
diff-image-sensitivity = 민감도
diff-image-sensitivity-tip = 픽셀이 얼마나 달라야 변경으로 간주하는지를 결정합니다. 낮을수록 엄격합니다.
# Shown while the two versions of a picture are compared off the interface thread.
diff-comparing-images = 이미지 비교 중…
# How much of the picture changed: $count pixels of $percent per cent.
diff-image-pixels-changed = 변경된 픽셀 { $count }개 ({ $percent } %)
diff-images-identical = 두 이미지가 동일합니다.
diff-image-different-sizes = 두 이미지의 크기가 다릅니다. 겹치는 영역 밖은 변경된 것으로 간주됩니다.
diff-image-compared-reduced = 축소된 크기로 비교했습니다.
diff-could-not-compare-images = 이 이미지들을 비교할 수 없습니다: { $error }
# Shown when a picture's pixels are too many to compare pixel by pixel.
diff-image-too-large = { $width } × { $height }픽셀은 너무 커서 렌더링할 수 없습니다
diff-no-image = 이미지 없음
diff-loading-image = 이미지 읽는 중…
diff-could-not-preview-this-image = 이 이미지를 미리 볼 수 없습니다
diff-json-syntax-error = JSON 구문 오류. { $error }
diff-synchronize-scrolling = 스크롤 동기화
diff-resize-comparison-panes = 비교 창 크기 조정
diff-original = 원본
diff-modified = 수정됨
diff-cursor-undo = 커서 실행 취소
diff-cursor-redo = 커서 다시 실행
diff-copy-with-syntax-highlighting = 구문 강조 표시로 복사
diff-previous = 이전
diff-previous-match-shift-enter = 이전 일치 (Shift+Enter)
diff-next = 다음
diff-next-match-enter = 다음 일치 (Enter)
diff-match-case = 대소문자 일치
diff-word = 단어
diff-match-whole-word = 전체 단어 일치
diff-use-regular-expression = 정규 표현식 사용
diff-invalid-regular-expression = 잘못된 정규 표현식
diff-no-matches = 일치하는 항목 없음
diff-close-find = 찾기 닫기
diff-go-to-line-hint = 행 (1-{ $lines }) 또는 행:열
diff-enter-a-line-from-1-to = 1 에서 { $lines } 까지의 줄을 입력하십시오
diff-close-go-to-line = 닫기 줄로 이동
diff-open-a-text-file-to-go-to = 텍스트 파일을 열어 줄로 이동
diff-replace = 대체
diff-show-replacement-controls = 대체 컨트롤 보이기
diff-replace-with = 다음으로 바꾸기
diff-replace-match = 일치 항목 대체
diff-replace-all = 모두 바꾸기
diff-the-result-would-be-larger-than = 결과는 8 MiB 이상이 될 것이기 때문에 아무것도 대체되지 않았다.
diff-copy = 복사
diff-select-all = 모두 선택
diff-diff-overview = diff 개요
diff-minimap = 미니맵
diff-minimap-status = 왼쪽에는 녹색으로 추가된 변경사항, 파란색으로 편집된 변화, 빨간색으로 삭제된 변환이 표시됩니다. 오른쪽의 두 줄은 먼저 스테이지된 변동을 보여주고, 그 다음에 스테이징되지 않은 변경 사항을 보여줍니다.
diff-gutter-staged = 스테이징된 변경 사항. 마우스 오른쪽 버튼을 클릭하여 해당 덩어리를 스테이징 해제합니다.
diff-gutter-unstaged = 스테이징되지 않은 변경 사항. 덩어리 작업에 대해 마우스 오른쪽 버튼을 클릭합니다.
diff-gutter-hunk = 변경 블록 { $number }
diff-more-unicode-characters-in-this-file = 이 파일에 더 많은 유니코드 문자가 있습니다. 첫 1, 000개의 일치를 보여줍니다.
diff-invisible-unicode-character-u = 보이지 않는 유니코드 문자 U+{ $code }
diff-unicode-character-u-resembles = 유니코드 문자 U+{ $code }은 { $other }와 비슷하다.
diff-unicode-character-u-resembles-u = 유니코드 문자 U+{ $code }는 U+{ $other }와 유사합니다.
diff-outline = 윤곽선
diff-filter-symbols = 필터 선언과 헤더
diff-outline-empty = 일치하는 선언이나 헤더가 없습니다.
diff-outline-limit = 첫 { $count }개 항목의 결과를 보여주고 있습니다.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = 전체 줄
diff-search-deletions = 제거된 줄
diff-search-additions = 추가된 줄
diff-search-context = 변경되지 않은 줄
diff-inline-blame = 인라인 블레임
diff-inline-blame-paused = 이 파일에 저장되지 않은 편집이 있는 동안 인라인 blame은 일시 중지됩니다.
diff-inline-blame-stale = Blame이 이 파일과 일치하지 않습니다. diff를 새로고침하여 다시 시도하세요.
diff-json-compare = JSON 값 비교
diff-json-invalid = 두 버전 모두 유효한 JSON을 포함해야 합니다. 텍스트 diff를 사용하여 이러한 변경 사항을 검토하십시오.
diff-json-same = 분석된 JSON 값이 일치합니다. 텍스트 diff에서 중복 키와 숫자 정확도의 차이를 확인합니다.
diff-json-shortened = ... 나머지 변경 사항을 검토하려면 텍스트 diff를 여세요.

diff-json-result =
    각 경로는 이전 값 (-) 과 새로운 값 (+) 을 보여줍니다. 배열은 position 을 사용합니다. 중복된 키는 마지막 값을 사용합니다

    { $changes }

diff-external-update = 파일이 GitCraft 외부에서 변경되었거나 확인할 수 없습니다. 저장하기 전에 디스크 버전을 확인하세요.
diff-copy-unsaved = 저장되지 않은 텍스트 복사
diff-reload-working = 디스크에서 다시 불러오기
diff-format-buffer = 외부 도구로 포맷하기
diff-formatter-error = 포맷 실패
diff-formatter-unchanged = 포맷터는 동일한 텍스트를 반환했습니다.
diff-formatter-title = 포맷된 텍스트 미리보기
diff-formatter-review = 포맷된 텍스트를 검토합니다. 초안을 변경하면 별도로 저장하여 파일을 씁니다.
diff-formatter-apply = 초안에 적용
diff-formatter-final-newline = 최종 줄바꿈 있음
diff-formatter-no-final-newline = 최종 줄바꿈 없음
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = 현재 줄 끝: { $details }
diff-formatter-endings-after = 포맷된 줄 끝: { $details }
diff-ignore-blank-lines = 빈 줄의 변경 사항 무시하기
diff-character-marks = 단어 내의 변경된 문자 강조
diff-recovery-found = GitCraft에서 이 파일의 저장되지 않은 초안을 찾았습니다. 복원하면 파일은 디스크에 변경되지 않은 상태로 유지됩니다.
diff-recovery-restore = 초안 복원
diff-recovery-remove = 저장된 초안 삭제
diff-recovery-unavailable = 초안 백업을 사용할 수 없습니다. 다른 창에서 이 파일을 편집 중이거나 백업이 작성되지 않았을 수 있습니다.
diff-recovery-conflict = 디스크의 파일이 변경되었습니다. 이 초안을 닫기 전에 아래 텍스트를 복사하세요. GitCraft는 디스크 버전을 유지합니다.
diff-recovery-loading = 저장되지 않은 초안 검사…
diff-recovery-cleanup = GitCraft가 백업을 제거할 수 없습니다. 파일을 다시 열어 저장된 초안을 검토하거나 다시 삭제해 보세요.
diff-recovery-retry = 초안 백업 다시 시도하기
diff-structure-title = { $file }의 구조 변경
diff-structure-limit = 버전당 최대 1 MiB의 파일을 비교합니다.
diff-compare-toml = TOML 값 비교
diff-compare-json-lines = JSON 라인 비교
diff-compare-blocks = 선언 비교
diff-json-lines-invalid = 두 파일의 각 줄에는 하나의 JSON 값이 포함되어야 합니다.

diff-json-lines-result =
    첫 번째 경로 번호는 0부터 시작하는 기록 인덱스입니다. 이전 값은 -를 사용하고 새 값은 +를 사용합니다. 중복 키는 마지막 값을 사용합니다.

    { $changes }

diff-toml-limit = TOML 항목이 너무 많거나 경로가 너무 길습니다. 대신 텍스트 차이를 사용하십시오.
diff-toml-invalid = 두 버전 모두 유효한 TOML을 포함해야 합니다.
diff-toml-same = 분석된 TOML 값이 일치합니다. 주석과 키 순서는 무시됩니다.

diff-toml-result =
    각 경로는 이전 값(-)과 새 값(+)을 표시합니다. 배열 인덱스는 0부터 시작합니다.

    { $changes }

diff-structure-source-limit = 버전당 최대 20000줄, 한 줄당 최대 2000바이트까지 비교할 수 있습니다.
diff-structure-no-blocks = 이름이 지정된 블록이 없습니다. 텍스트 차이를 확인하십시오.
diff-structure-order = 선언의 순서가 바뀌었습니다.
diff-structure-other = 인식된 블록 외부의 텍스트 또는 레이아웃이 변경되었습니다.
diff-structure-same-blocks = 인식된 선언이 일치합니다. 자세한 내용은 텍스트 diff를 참조하십시오.

diff-structure-blocks =
    이전 (-) 과 새로운 (+) 선 변경 선언의 범위입니다. 이 요약은 선언 줄에 괄호가 있는 이름 붙여진 블록을 인식합니다. 서식을 포함한 텍스트를 비교합니다.

    { $changes }

diff-hunk-only-line-endings =
    줄 끝만 변경되었습니다.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF 및 LF 혼합
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF 및 LF 혼합
    }
