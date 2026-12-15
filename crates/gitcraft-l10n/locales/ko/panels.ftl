panels-ai-notes = AI 노트 ({ $count })
panels-local-branches = 로컬 브랜치
panels-remotes = 원격 저장소
panels-worktrees = 작업 트리
panels-stashes = 스태시
panels-patches = 패치
panels-pull-requests = 풀 리퀘스트
panels-issues = 이슈
panels-teams-and-conflict-prevention = 팀 및 충돌 방지
panels-tags = 태그
panels-submodules = 하위 모듈
panels-sidebar-sections = 사이드바 섹션
panels-choose-which-sections-appear-and-set = 나타나는 섹션을 선택하고 순서를 설정합니다. 활성 경고는 섹터를 다시 가져올 수 있습니다.

panels-move-section =
    { $direction ->
        [up] { $section } 위로 이동
       *[down] { $section } 아래로 이동
    }

panels-reset-to-default = 기본값으로 초기화
panels-done = 완료
panels-collapse-panel-ctrl-j = 패널 접기 (Ctrl+J)
panels-agents = 에이전트
panels-list = 목록
panels-loading = 불러오는 중…
panels-viewing = 보기
panels-customize-sidebar-sections = 사이드바 섹션 사용자 정의
panels-filter-ctrl-alt-f = 필터 (Ctrl + Alt + f)
panels-clean-up-local-branches = 로컬 브랜치 정리
panels-local-heading = 로컬
panels-add-a-remote = 원격 장치 추가
panels-remote-heading = 원격
panels-fetch = 가져오기 { $remote }
panels-remote-details-for = { $remote }에 대한 원격 세부 사항
panels-open-remote = 원격 열기: { $remote }
panels-hide-all-remote-branches = 모든 { $remote } 브랜치 숨기기
panels-show-all-remote-branches = 모든 { $remote } 브랜치 표시
panels-remove = { $remote } 제거
panels-add-a-new-worktree = 새 작업 트리 추가
panels-worktrees-heading = 작업 트리
panels-main-worktree = main 작업 트리
panels-open-worktree = 작업 트리 열기
panels-lock-worktree = 작업 트리 잠금
panels-unlock-worktree = 작업 트리 잠금 해제
panels-remove-worktree = 작업 트리 제거
panels-remove-worktree-and-delete-branch = 작업 트리 제거 및 브랜치 삭제…
panels-gitflow-settings = Gitflow 설정
panels-start-feature = 기능 시작
panels-start-hotfix = 핫픽스 시작
panels-start-release = 릴리스 시작

panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] 이 기능을 종료하려면 오른쪽 클릭
        [release] 이 릴리스를 완료하려면 마우스 오른쪽 단추로 클릭하십시오
       *[hotfix] 이 핫픽스를 완료하려면 마우스 오른쪽 단추로 클릭하십시오.
    }

panels-finish = { $branch } 완료
panels-stop-tracking = 추적 중지 { $pattern }
panels-another-user = 다른 사용자
panels-you = 너
panels-locked-by = { $owner }에 의해 잠겨
panels-unlock = 잠금 해제 { $file }
panels-force-unlock = 강제 잠금 해제
panels-force-unlock-2 = 강제로 잠금 해제
panels-force-unlock-this-file = 이 파일을 강제로 잠금 해제하시겠습니까?
panels-remove-the-git-lfs-lock-on = { $file }에서 Git LFS 잠금을 제거하시겠습니까?
panels-could-not-verify-git-lfs-locks = Git LFS 잠금 확인에 실패했습니다.
panels-no-patterns-tracked-yet-right-click = 아직 패턴 추적이 없습니다. 파일을 마우스 오른쪽 단추로 클릭하여 LFS로 종류를 추적합니다.
panels-stashes-heading = 스태시
panels-patches-heading = 패치
panels-save-uncommitted-changes-as-a-patch = 커밋되지 않은 변경사항을 패치로 저장하기…
panels-apply-a-patch-file = 패치 파일 적용하기…
panels-share-a-private-patch = 개인 패치 공유하기…
panels-teams-heading = 팀즈
panels-checking-for-conflicts = 충돌 확인 중…
panels-conflict-prevention-is-off-for-this = 이 저장소의 충돌 방지 기능이 비활성화되어 있습니다.
panels-merge-target = 대상 병합 { $target }
panels-last-checked = 마지막으로 확인됨 { $time }
panels-no-conflicts-in-the-committed-changes = 커밋된 변경 사항에 충돌이 없습니다.
panels-potential-conflicts-in-committed-changes-pick = 커밋된 변경사항에서 잠재적인 충돌. 두 팁을 비교할 파일을 선택하십시오.
panels-compare = 비교
panels-compare-with = { $file }과 { $target }를 비교하세요
panels-compare-2 = 비교 { $file }
panels-tags-heading = 태그
panels-add-submodule = 하위 모듈 추가
panels-submodules-heading = 하위 모듈
panels-this-submodule-is-in-sync-with = 이 하위 모듈은 저장소와 동기화되어 있습니다.
panels-this-submodule-is-out-of-sync = 이 서브모듈이 저장소와 동기화되지 않았습니다.
panels-your-submodule-directory-has-not-been = 서브모듈 디렉터리가 초기화되지 않았습니다.
panels-this-submodule-has-a-conflict = 이 서브모듈에 충돌이 있습니다.
panels-inspect-submodule = 서브모듈 검사
panels-open-submodule = 하위 모듈 열기: { $path }
panels-initialize = { $path } 초기화
panels-update = 업데이트 { $path }
panels-delete-this-submodule = 이 하위 모듈 삭제
panels-remove-2 = 제거
panels-remove-local-changes-must-be-committed = { $path }를 제거하시겠습니까? 로컬 변경 사항은 먼저 커밋, 스태시 또는 백업해야 합니다.
panels-remove-this-submodule = 이 서브모듈 제거하시겠습니까?
panels-upstream-gone = 업스트림 없음
panels-hide-in-the-graph = 그래프에서 숨기기
panels-show-in-the-graph = 그래프에 보이기
panels-the-upstream-branch-no-longer-exists = 원격 브랜치 { $upstream }가 로컬에 더 이상 존재하지 않습니다. pruning으로 가져오거나 새 원격 브랜치를 설정하세요.
panels-checked-out = 체크아웃됨
panels-double-click-to-open-its-worktree = 더블 클릭하여 작업 트리 열기
panels-double-click-to-check-out-and = 로컬 브랜치가 뒤에 있으면 체크아웃하고 빠르게 전진하려면 두 번 클릭
panels-double-click-to-checkout = 더블 클릭하여 체크아웃

panels-hide-all =
    { $what ->
        [local] 모든 로컬 브랜치 숨기기
        [remote] 모든 원격 제어기 숨기기
       *[tag] 모든 태그 숨기기
    }

panels-show-all =
    { $what ->
        [local] 모든 로컬 브랜치 표시
        [remote] 모든 원격 표시
       *[tag] 모든 태그 보기
    }

panels-local = 로컬
panels-remote = 원격
panels-pull-requests-2 = 풀 리퀘스트
panels-teams = 팀즈
panels-expand-panel-ctrl-j = 패널 확장 (Ctrl+J)
panels-focus-section = 포커스 { $section } 섹션
panels-restore-sidebar-sections = 사이드바 섹션 복원하기
panels-no-matching-files = 일치하는 파일이 없습니다.
panels-this-folder-is-empty = 이 폴더는 비어 있습니다.
panels-loading-files = 파일 읽어오는 중…
panels-all-changes = 모든 변경 사항
panels-tracked-changes-only = 추적된 변경 사항만
panels-keep-staged-changes = 스테이징된 변경 사항 유지
panels-untracked-files-only = 추적되지 않는 파일만
panels-include-staged-unstaged-and-untracked-files = 스테이지된 파일, 스테이징되지 않은 파일 및 추적되지 않는 파일을 포함합니다.
panels-new-untracked-files-stay-in-the = 새 추적되지 않은 파일은 작업 폴더에 남아 있습니다.
panels-stash-changes-and-new-files-while = 스테이징된 변경 사항은 유지하면서 변경 사항과 새 파일을 스태시합니다.
panels-leave-tracked-edits-and-the-index = 추적된 편집과 색인을 그대로 두십시오.

panels-a-file-with-staged-and-unstaged =
    { "" }
    스테이지된 변경사항과 스테이징되지 않은 변경 사항이 있는 파일은 두 개의 계수에 모두 나타납니다.

panels-discard-summary =
    { $count ->
       *[other] 영향을 받는 파일 { $count }개
    }

    스테이징됨  { $staged }
    스테이징되지 않음  { $unstaged }
    추적되지 않음  { $untracked }{ $overlap }

    작업에서 Undo 또는 discard backup을 사용하여 파일을 복구합니다.

panels-resolve-the-files-to-keep-the = 다시 적용된 변경 사항을 유지하기 위해 파일을 해결합니다.
panels-stash-pop-stopped-on-conflicts = 충돌 시 stash pop 중지
panels-stash-apply-stopped-on-conflicts = 충돌 시 stash apply 중지
panels-resolve-the-files-on-the-new = 새 브랜치의 파일을 해결합니다.
panels-stash-branch-stopped-on-conflicts = 충돌 시 stash branch 중지
panels-pull-completed-with-autostash-conflicts = 자동 스태시 충돌로 pull 완료
panels-the-upstream-changes-are-on-the = 업스트림 변경사항은 브랜치에 있다. Git이 다시 적용한 로컬 변경 사항을 해결한다.
panels-other-conflicts-remain = 다른 충돌이 남아 있음
panels-stash-conflicts-resolved = stash 충돌 해결됨

panels-recovery-summary =
    { $scope ->
        [stash] 스태시된 경로 · { $unresolved } 해결되지 않음 · { $staged } 스테이징됨 · { $unstaged } 스테이징되지 않음
       *[conflict] 충돌 경로 · { $unresolved } 해결되지 않음 · { $staged } 스테이징됨 · { $unstaged } 스테이징되지 않음
    }

panels-retained-stash = 보관된 스태시 · { $sha }· { $message }
panels-check-stashes-for-the-copy-git = 충돌 후 Git이 저장한 복사본을 스태시에서 확인합니다.
panels-the-original-stash-is-absent-from = 원래 스태시는 현재 스태시 목록에 없습니다.
panels-review-resolved-stash-paths = 커밋 또는 스태시 삭제 전에 { $count }개의 해결된 경로 및 기타 재적용된 변경 사항을 검토하세요.
panels-review-stash = 스태시 검토
panels-dismiss = 닫기
panels-partially-staged = 부분적으로 스테이징됨
panels-partially-staged-2 = { $path } (부분적으로 스테이징됨)

panels-partially-staged-this-file-has-staged =
    { "" }
    부분적으로 스테이징됨 · 이 파일에는 스테이징된 변경 사항과 스테이징되지 않은 변경 사항이 있습니다.

panels-collapse-all = 모두 접기
panels-expand-all = 모두 펼치기
panels-file-changes-in-working-directory = 작업 디렉토리에 { $count }개의 파일 변경
panels-view-changes = 변경 사항 보기
panels-back-to-history = 역사로 돌아가기
panels-move-to-bottom = 맨 아래로 이동
panels-move-to-right = 오른쪽으로 이동
panels-recompose-with-ai = AI로 재구성
panels-sorted-by-path-click-to-sort = 경로별로 정렬 (상태별로 정리하려면 클릭)
panels-sorted-by-status-click-to-sort = 상태별로 정렬 (경로별로 정리하려면 클릭)
panels-path = 경로
panels-tree = 트리
panels-resolve-the-conflicts-or-abort-the = 변경 사항을 버리기 전에 충돌을 해결하거나 작업을 중단하세요.
panels-checking-discard = 버릴 변경 사항 확인…
panels-review-discard = 검토 버리기
panels-discard-all = 모두 버리기
panels-discard-all-changes = 모든 변경 사항을 버리시겠습니까?
panels-cannot-preview-discard = 미리 보기를 버릴 수 없음
panels-check-again = 다시 확인
panels-close = 닫기
panels-pulled-branch = 풀된 브랜치
panels-stashed-local-changes = 로컬 변경 사항 스태시됨
panels-current-changes = 현재 변경 사항
panels-stashed-changes = 스태시에 저장한 변경 사항
panels-discard-all-changes-2 = 모든 변경 사항 버리기
panels-file-changes-on-branch = { $count } 파일 변경
panels-compose-commits-with-ai = AI로 커밋 작성
panels-conflicts-in-progress = 충돌 진행 중
panels-file-conflicts-were-found = { $count }개의 파일 충돌이 발견되었습니다
panels-conflicted-files = 충돌하는 파일 ({ $count })
panels-mark-all-resolved = 모두 해결됨으로 표시
panels-current = 현재
panels-incoming = 들어오는 변경 사항
panels-take-current = 현재 버전 사용 ({ $branch })
panels-take-incoming = 들어오는 버전 사용 ({ $branch })
panels-open-in-the-merge-tool = 병합 도구에서 열기
panels-mark-resolved = 해결됨 표시
panels-filter-changed-files = 변경된 파일 필터링
panels-clear = 지우기
panels-files-shown-of-total = { $label } ({ $total }개 중 { $shown }번째)
panels-unstaged-files = 스테이징되지 않은 파일
panels-stage-all-including-hidden = 필터로 숨겨진 파일 포함 모든 변경 사항을 스테이징하세요.
panels-stage-all = 모두 스테이징
panels-stage-all-changes = 모두 스테이징
panels-no-unstaged-changes = 스테이징되지 않은 변경 사항 없음
panels-no-unstaged-files-match-the-filter = 필터와 일치하는 스테이징되지 않은 파일 없음
panels-working-directory-clean = 작업 디렉토리 정리됨
panels-stage-file = 파일 스테이징
panels-staged-files = 스테이징된 파일
panels-unstage-all-including-hidden = 필터로 숨겨진 파일 포함 모든 변경 사항을 스테이징 해제하세요.
panels-unstage-all = 모두 스테이징 해제
panels-unstage-all-changes = 모두 스테이징 해제
panels-unstage-file = 파일 스테이징 해제
panels-no-staged-files-match-the-filter = 필터와 일치하는 스테이징된 파일 없음
panels-commit = 커밋
panels-patch = 패치
panels-stash = 스태시
panels-amend-previous-commit-option = 이전 커밋 수정
panels-generate-a-commit-message-with-ai = AI로 커밋 메시지 생성
panels-review-ai-context = AI 컨텍스트 검토…
panels-could-not-generate-a-commit-message = 커밋 메시지를 생성할 수 없습니다. { $error }
panels-copy-error = 복사 오류
panels-ai-settings = AI 설정
panels-share-your-uncommitted-changes-as-a = 브랜치를 푸시하지 않고 커밋되지 않은 변경 사항을 .patch 파일로 공유하세요. 추적되지 않은 파일은 먼저 스테이징해야 합니다. GitCraft 또는 git apply로 누구나 적용할 수 있습니다.
panels-stash-title = 스태시 제목
panels-name-the-stash-with-ai = AI로 스태시 이름 지정
panels-commit-options = 커밋 옵션
panels-compose-with-ai = AI로 구성
panels-split-your-changes-into-focused-commits = AI를 사용하여 변경 사항을 집중된 커밋으로 분할하세요.
panels-explain-the-working-changes-with-ai = AI로 작업 변화 설명
panels-unavailable = 사용 불가
panels-git-default-key = Git 기본 키
panels-off = 꺼짐
panels-author = 작성자 · { $author }
panels-this-amend-keeps-as-the-author = 이 변경은 저자로서 { $author }을 유지합니다.
panels-signing = 서명 · { $signing }

panels-effective-git-signing-configuration-for-this =
    이 작업 트리(worktree)에 대한 유효한 Git 서명 구성
    { $signing }

panels-reading-git-identity = Git 정체성 읽기…
panels-push-after-committing = 커밋 후 푸시
panels-co-authors = 공동 저자:
panels-adds-a-co-authored-by-line = 각 참여자에 대해 Co-authored-by 줄을 추가합니다(여러 명은 쉼표로 구분).
panels-name-email = 이름 <email>, …
panels-skip-git-hooks = Git 훅 건너뛰기
panels-add-a-signed-off-by-trailer = Git ID를 사용하여 Signed-off-by 트레일러 추가하기
panels-sign-off-dco = 개발자 원산지 증명 추가 (DCO, Signed-off-by)
panels-amend-message-only = 메시지 수정만
panels-staged-unstaged-stay = { $staged } 스테이징됨 · { $unstaged } 스테이징되지 않음 유지
panels-commit-includes-the-staged-changes-unstaged = 커밋은 스테이지된 변경사항을 포함합니다. 스테이징되지 않은 편집과 추적되지 않는 파일은 작업 폴더에 남아 있습니다.
panels-scope = 범위
panels-waiting-for-git = Git을 기다리는 중
panels-no-tracked-changes-for-a-patch = 패치에 대한 추적 변경 사항 없음
panels-save-patch = 패치 저장
panels-no-changes-in-this-scope = 이 범위에 변경 사항 없음
panels-stash-changes-to-files = { $count }개 파일 변경 사항 스태시
panels-resolve-conflicts-to-commit = 커밋할 { $count }개의 충돌 해결
panels-commit-and-merge = 커밋 및 병합
panels-no-changes-to-commit = 커밋할 변경 사항 없음
panels-stage-files-to-commit = 커밋할 파일 스테이징
panels-type-a-message-to-commit = 커밋할 메시지를 입력하십시오
panels-amend-previous-commit = 이전 커밋 수정
panels-amend-previous-commit-and-push = 이전 커밋 수정 및 푸시
panels-commit-changes-to-files = { $count }개 파일에 변경사항 커밋
panels-commit-changes-to-files-and-push = { $count }개 파일에 변경사항을 커밋하고 푸시
panels-wait-for-the-running-commit-to = 다시 커밋하기 전에 실행 중인 커밋이 끝날 때까지 기다립니다.
panels-resolve-and-stage-every-conflicted-file = 커밋하기 전에 모든 충돌 파일에 대해 해결하고 스테이징하세요.
panels-amend-a-published-commit = 게시된 커밋 수정?
panels-this-commit-is-already-on-its = 이 커밋은 이미 업스트림 브랜치에 있다. 수정하면 ID가 바뀌고 강제 푸시가 필요할 수 있다.
panels-amend-commit = 커밋 수정
panels-filter-visible-files = 보이는 파일 필터링
panels-retry-folder-load = 폴더 다시 로드
panels-submodule-at = { $commit }번 항목의 하위 모듈
panels-this-path-contains-bytes-outside-utf = 이 경로는 UTF-8 외부의 바이트를 포함하고 있으므로 열 수 없습니다.
panels-loading-commit = 커밋 읽어오는 중…
panels-commit-label = 커밋:
panels-copy-commit-sha = 커밋 샤 복사
panels-close-esc = 닫기 (Esc)
panels-explain-this-commit-with-ai = AI로 이 커밋을 설명하세요
panels-verified-signature = 검증된 서명
panels-bad-signature = 서명 오류
panels-valid-signature-unknown-trust = 유효한 서명, 알 수 없는 신뢰
panels-expired-signature = 만료된 서명
panels-signature-key-expired = 서명 키 만료됨
panels-signature-key-revoked = 서명 키가 취소됨
panels-signature-could-not-be-checked = 서명 확인에 실패했습니다.
panels-authored-date = { $date } 작성자
panels-based-on = 기반
panels-parent = 부모
panels-more-parents = +{ $count } 더 보기
panels-compare-with-2 = 다음과 비교하기
panels-parent-2 = 부모 { $number } · { $sha }
panels-delete-reviewed-stash = 검토된 스태시 삭제
panels-delete-the-saved-copy-after-reviewing = 파일을 검토 한 후 저장된 사본을 삭제하십시오.
panels-resolve-the-conflicts-first = 먼저 충돌을 해결하십시오
panels-modified-count = { $count } 수정됨
panels-added-count = + { $count } 추가됨
panels-deleted-count = − { $count } 삭제됨
panels-files = 파일
panels-include-unchanged-files = 변경되지 않은 파일 포함
panels-browse-every-file-in-this-commit = 변경하지 않은 파일 포함, 이 커밋의 모든 파일을 확인하세요.
panels-loading-files-2 = 파일 읽어오는 중…
panels-no-file-changes-to-show = 표시할 파일 변경 사항이 없습니다.
panels-the-stash-or-conflict-state-changed = 스태시 또는 충돌 상태가 변경되었습니다. 삭제하기 전에 다시 검토하세요.
panels-delete-the-saved-stash-after-reviewing = 다시 적용된 파일을 검토 한 후 저장된 stash { $sha } ({ $message })을 삭제하시겠습니까?
panels-delete-reviewed-stash-2 = 검토된 스태시 삭제?
panels-delete-stash = 스태시 삭제
panels-resolve-the-current-conflicts-before-deleting = 저장된 스태시를 삭제하기 전에 현재 충돌을 해결하세요.
panels-compare-with-upstream = 업스트림과 비교
panels-viewing-diff-between-a-commit-and = 커밋과 WIP의 차이 보기
panels-combined-changes = 결합된 변경 사항
panels-viewing-diff-between-2-commits = 2개 커밋 간의 diff 보기
panels-close-comparison-esc = 비교 닫기 (Esc)
panels-from = 에서
panels-to = 대상
panels-working-directory = 작업 디렉터리
panels-copy = 복사 { $sha }
panels-the-upstream-is-a-local-branch = 업스트림은 로컬 브랜치입니다.
panels-comparison-uses-a-snapshot-of-fetch = 비교는 { $remote }의 스냅샷을 사용합니다. 요청 시점의 가져오기 상태: { $status }
panels-swap-endpoints = 엔드포인트 교체
panels-files-changed = { $count } 파일이 변경되었습니다
panels-clear-selection-esc = 선택 부분 지우기 (Esc)
panels-selected-commit-actions = 선택한 커밋 작업
panels-interactive-rebase = 대화식 리베이스
panels-drop-commits = { $count }개 커밋 삭제
panels-commits-selected = { $count }개의 커밋이 선택되었습니다
panels-select-consecutive-commits-to-see-their = 연속적인 커밋을 선택하여 그들의 결합된 변경사항을 보세요.
panels-commit-summary = 커밋 요약
panels-description = 설명
panels-no-spelling-suggestions = 맞춤법 제안 없음
