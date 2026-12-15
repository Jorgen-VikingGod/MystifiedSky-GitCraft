commands-select-a-commit-before-creating-a = 태그를 만들기 전에 커밋을 선택합니다.
commands-git-signs-all-tags = Git은 모든 태그에 서명한다
commands-git-signs-annotated-tags = Git은 주석이 있는 태그에 서명합니다
commands-git-tag-signing-is-off = Git 태그 서명이 꺼져 있습니다
commands-gits-default-key = Git의 기본 키

commands-commit-signing-on-open =
    { $sha }번 커밋
    { $summary }

    열린 상태에서 서명 · { $signing }

commands-the-local-branch-is-no-longer = { $name }번 지역 브랜치은 더 이상 사용할 수 없습니다.
commands-has-no-upstream-branch-configured = { $name }에는 업스트림 브랜치가 구성되어 있지 않습니다.
commands-the-upstream-is-missing-locally-fetch = 업스트림 { $upstream }이 로컬에 없습니다. 원격 저장소를 가져오거나 브랜치의 업스트림을 업데이트하십시오.
commands-unresolved-gitlink-conflict = 해결되지 않은 gitlink 충돌
commands-no-checkout = 체크아웃 안 함
commands-checkout-has-local-changes = 체크아웃에 로컬 변경 사항이 있습니다
commands-checkout-is-clean = 체크아웃 상태 양호
commands-checkout-status-unavailable = 체크아웃 상태 정보 없음

commands-path-configured-url-recorded-in-parent =
    경로 { $file }
    설정된 URL { $url }

    부모 HEAD에 { $recorded }로 기록됨
    부모 인덱스에 스테이징됨 { $staged }
    체크아웃됨 { $checked_out }
    { $status }

commands-submodule-details = 하위 모듈 자세히 보기
commands-leave-empty-to-inspect-only = 검토용으로 비워두기
commands-new-remote-url = 새 원격 URL
commands-close = 닫기
commands-review-url-change = URL 변경 검토
commands-git-will-also-synchronize-the-remote = Git은 이 레지스트리에 있는 서브모듈의 원격 URL도 동기화한다.
commands-git-will-use-the-new-url = Git은 다음에 서브모듈을 초기화할 때 새 URL을 사용한다.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    현재
    { $url }

    새로 만들기
    { $new_url }

    { $sync }
    기록된 리비전과 작업 파일은 그대로 유지됩니다.

commands-review-submodule-url-change = 하위 모듈 URL 변경 검토
commands-update-url = URL 업데이트
commands-copied-to-clipboard = 클립보드에 복사됨

commands-name-already-exists =
    { $kind ->
        [branch] 브랜치 { $name }가 이미 존재합니다.
       *[tag] 태그 { $name }가 이미 존재합니다.
    }

commands-create-branch-2 = 브랜치 만들기
commands-create-branch-here = 여기에 브랜치 만들기
commands-branch-name = 브랜치 이름
commands-create-annotated-tag = 주석이 있는 태그 만들기
commands-create-tag-2 = 태그 만들기
commands-reading-the-target-commit-and-tag = 대상 커밋 및 태그 서명 설정 읽기…
commands-annotation-message = 주석 메시지
commands-annotation-message-optional = 주석 메시지 (선택 사항)
commands-tag-name = 태그 이름
commands-enter-an-annotation-message = 주석 메시지를 입력합니다.
commands-new-branch-name = 새 브랜치 이름
commands-rename = { $name } 이름 변경
commands-rename-2 = 이름 바꾸기
commands-create-branch-from-stash = stash에서 브랜치 만들기
commands-stash-changes-and-keep-staged = 스테이징된 변경 사항을 유지하고 스태시에 저장
commands-stash-untracked-files-only-2 = 추적되지 않는 파일만 스태시에 저장
commands-stash-changes = 변경 사항 스태시
commands-stash-title-optional = 스태시 제목 (선택 사항)
commands-set-an-upstream-branch-before-pulling = 풀(pull)하기 전에 업스트림 브랜치를 설정하십시오.
commands-choose-the-remote-branch-this-local = 이 로컬 브랜치가 가져올 원격 브랜치를 선택하십시오.
commands-choose-upstream = 업스트림 선택
commands-set-an-upstream-branch = 원격 브랜치를 설정하시겠습니까?
commands-compare-with-upstream = 업스트림과 비교
commands-reading-the-local-and-upstream-branch = 로컬 및 업스트림 브랜치 팁 읽기…
commands-fetch-a-remote-to-list-its = 원격 저장소를 가져와 브랜치 목록을 확인합니다.
commands-stop-tracking = 추적 중지
commands-remote-branch-2 = 원격 브랜치
commands-choose-an-upstream-for = { $branch }번 업스트림 선택
commands-authors = 작성자
commands-name-or-email-one-per-line = 이름 또는 이메일, 줄당 하나
commands-committer-date-from-utc = 커밋 날짜부터 (UTC)
commands-committer-date-through-utc = 커밋 날짜 (UTC)
commands-file-or-folder-path = 파일 또는 폴더 경로
commands-changes-containing = 포함하는 변경 사항
commands-added-or-removed-lines-matching-a = 정규 표현식과 일치하는 줄을 추가하거나 제거했습니다.
commands-added-or-removed-text = 추가 또는 제거된 텍스트
commands-content-search = 콘텐츠 검색
commands-filter-commit-history = 커밋 기록 필터
commands-search-the-selected-branches-across-their = 선택한 브랜치의 전체 기록을 검색합니다. 각 줄에 한 명의 저자를 입력하여 검색하십시오.
commands-save-filter = 필터 저장…
commands-enter-at-least-one-history-filter = 저장하기 전에 최소한 하나의 기록 필터를 입력하십시오.
commands-saved-filters = 저장된 필터…
commands-apply-filters = 필터 적용
commands-filter-name = 필터 이름
commands-save-and-apply = 저장하고 적용
commands-save-history-filter = 기록 저장 필터
commands-enter-a-filter-name-of-1 = 1~80자의 필터 이름을 입력합니다.
commands-that-name-already-exists-choose-another = 이름이 이미 존재합니다. 다른 이름을 선택하거나 저장된 필터를 제거하십시오.
commands-saved-filter = 저장된 필터
commands-filters-are-saved-for-this-repository = 필터는 이 저장소에 저장됩니다.
commands-saved-history-filters = 저장된 기록 필터
commands-delete-saved-filter = 저장된 필터 삭제
commands-apply-filter = 필터 적용
commands-remote-details = 원격 세부사항 · { $name }
commands-reading-remote-destinations = 원격 대상 읽기 중…
commands-fetch = 가져오기
commands-tracking-branches = 브랜치 추적
commands-no-local-branches-track-this-remote = 로컬 브랜치가 이 원격을 추적하지 않습니다.
commands-current = 현재
commands-tracks = 트랙
commands-missing-locally = 로컬에 누락됨
commands-edit-remote = 원격 편집
commands-fetch-url = 가져오기 URL
commands-name = 이름
commands-push-url = 푸시 URL
commands-use-gits-configured-default = Git의 설정된 기본값 사용
commands-save = 저장
commands-enter-a-fetch-url = fetch URL 입력
commands-remove = { $name } 삭제?
commands-remove-2 = 제거
commands-the-remote-and-its-remote-tracking = 리모트 브랜치와 리모터 추적 브랜쳐는 이 저장소에서 제거된다. 서버에는 아무것도 변경되지 않는다.
commands-create-a-new-branch-from = { $start }에서 새 브랜치 생성
commands-create-this-as-a-new-branch = 체크아웃된 커밋에서 새 브랜치로 만들기
commands-folder-for-the-worktree = 작업 트리 폴더
commands-branch = 브랜치
commands-existing-branch-or-a-new-branch = 기존 브랜치 또는 새로운 브랜칭 이름
commands-a-worktree-is-a-second-working = 작업 트리는 동일한 저장소의 두 번째 작업 폴더로, 자체 브랜치가 체크아웃됩니다.
commands-create-worktree = 작업 트리 생성
commands-checking-the-folder-and-branch = 폴더와 브랜치 확인하기…
commands-worktree-already-exists = 작업 트리가 이미 존재합니다
commands-edit-details = 세부 정보 편집
commands-open-worktree = 작업 트리 열기
commands-lock = 잠그기
commands-lock-worktree = 작업 트리 잠금
commands-message-optional = 메시지 (선택 사항):
commands-checking-the-folder-and-its-git = 폴더와 Git 상태 확인하기…
commands-review-worktree-removal = 작업 트리 제거 검토
commands-could-not-check-worktree = 작업 트리 확인 불가

commands-this-worktree-is-locked-unlock-it =
    이 작업 트리는 잠겨 있습니다. 제거하기 전에 작업 트리 메뉴에서 잠금을 해제하십시오.

    { $path }

commands-worktree-is-locked = 작업 트리가 잠겨 있습니다

commands-the-worktree-folder-is-missing-only =
    작업 트리 폴더가 누락되었습니다. 오래된 등록 정보만 제거됩니다.

    { $path }

commands-the-git-link-is-missing-the =
    Git 링크가 누락되었습니다. 폴더와 파일은 유지됩니다.

    { $path }

commands-unresolved-conflicts = { " " }· 해결되지 않은 갈등

commands-staged-unstaged-untracked-deleting-these-changes =
    스테이징됨 { $staged } · 스테이징되지 않음 { $unstaged } · 추적되지 않음 { $untracked }{ $conflicts }

    이 변경 사항을 삭제하려면 별도의 강제 제거 확인이 필요합니다.

commands-no-staged-unstaged-or-untracked-changes = 스테이징되거나, 스테이징되지 않거나, 추적되지 않은 변경 사항이 없습니다. 폴더와 해당 파일(무시된 파일 포함)이 삭제됩니다.
commands-remove-registration = 등록 삭제
commands-remove-worktree = 작업 트리 제거
commands-remove-worktree-2 = 작업 트리 제거하시겠습니까?

commands-the-branch-will-be-kept =
    { $intro }

    브랜치는 유지됩니다.

commands-also-delete-the-branch = 브랜치 { $branch }도 함께 삭제합니다
commands-also-delete-from-the-remote = 리모트에서 { $upstream }도 삭제하세요
commands-save-or-discard-open-editor-changes = 제거하기 전에 작업 트리 내 열려 있는 편집기 변경 사항을 저장하거나 버리십시오.

commands-local-branch-will-also-be-deleted =
    { "" }

    { $branch } 지역 브랜치도 삭제됩니다.

commands-remote-branch-will-also-be-deleted = { " " }원격 브랜치 { $remote_branch }도 함께 삭제됩니다.

commands-this-worktree-has-local-changes-force =
    이 작업 트리에는 로컬 변경 사항이 있습니다. 강제 제거는 폴더와 다음 위치의 모든 파일을 영구적으로 삭제합니다:

    { $path }

    이 폴더의 스테이징된 변경 사항, 스테이징되지 않은 변경 사항, 추적되지 않은 파일 및 무시된 파일이 손실됩니다. 계속하기 전에 보존하려는 모든 것을 커밋하거나 백업하십시오.{ $branches }

commands-force-remove = 강제 삭제
commands-force-remove-worktree = 작업 트리 강제 제거?
commands-path = 경로
commands-remote-url = 원격 URL
commands-reading-revisions-and-working-tree = 리비전 읽기 및 작업 트리…
commands-initialize-gitflow = Gitflow 초기화
commands-update-gitflow-config = Gitflow 설정 업데이트
commands-main-master = Main/Master
commands-develop = 개발
commands-feature-prefix = 기능 접두사
commands-release-prefix = 릴리스 접두사
commands-hotfix-prefix = 핫픽스 접두사
commands-version-tag-prefix = 버전 태그 접두사
commands-changing-these-prefixes-will-cause-any = 이 접두사를 바꾸면 다른 접두 사가 있는 기존 브랜치는 Gitflow에서 무시하게 된다.

commands-gitflow-name =
    { $kind ->
        [feature] 기능 이름
        [release] 릴리스 버전
       *[hotfix] 핫픽스 버전
    }

commands-gitflow-start =
    { $kind ->
        [feature] 기능 시작
        [release] 릴리스 시작
       *[hotfix] 핫픽스 시작
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] 기능 완료· { $name }
        [release] 릴리스 완료· { $name }
       *[hotfix] 핫픽스 완료· { $name }
    }

commands-delete-branch = 브랜치 삭제
commands-tag-message = 태그 메시지
commands-tag-message-2 = 태그 메시지
commands-review-finish = 검토 완료
commands-gitflow-finish-unavailable = Gitflow 완료 불가
commands-review-gitflow-finish = 검토 Gitflow 완료 · { $name }

commands-source =
    소스· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    이전에는 { $branch }로 합병되었다.

commands-merge-into =
    { "" }

    { $branch }로 병합
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] 기능 완료
        [release] 릴리스 완료
       *[hotfix] 핫픽스 완료
    }

commands-reuse-tag-at =
    { "" }
    태그 { $tag }에서 { $existing }를 재사용

commands-create-annotated-tag-on-the-merge =
    { "" }
    병합 결과에 주석이 있는 태그 { $tag }을 생성합니다.

commands-delete-the-source-branch-after-the =
    { "" }

    merge가 성공한 후 source 브랜치를 삭제한다.

commands-keep-the-source-branch =
    { "" }

    소스 브랜치를 유지하세요.

commands-optimize-local-git-data-rebuild-the = 로컬 Git 데이터를 최적화하고, 커밋 그래프를 재구성하거나, 오래된 원격 추적 브랜치를 정리합니다.
commands-run-garbage-collection = 쓰레기 수집 실행
commands-run-git-garbage-collection = Git 쓰레기 수집을 실행하시겠습니까?
commands-git-may-remove-unreachable-objects-according = Git은 구성된 만료 기간에 따라 도달할 수 없는 객체를 제거할 수 있습니다. 이름이 지정된 브랜치, 태그 및 스태시 항목은 계속 사용 가능합니다.
commands-run-maintenance = 유지보수 실행
commands-write-commit-graph = 커밋 그래프 쓰기
commands-fetch-and-prune-remotes = 원격 저장소 가져오기 및 정리
commands-add-a-remote-before-fetching-history = 기록을 가져오기 전에 원격을 추가합니다.
commands-fetch-500-more-commits = 500개 더 많은 커밋 가져오기
commands-fetch-all-history = 전체 기록 가져오기
commands-download-filtered-objects = 필터링된 개체 다운로드
commands-this-repository-already-has-complete-history = 이 저장소에는 이미 전체 기록이 있습니다.
commands-choose-how-much-to-download-full = 다운로드할 양을 선택합니다. 전체 기록 또는 필터링된 개체는 크기가 큽니다.
commands-no-discarded-changes-to-recover = 복구할 변경 사항 없음.
commands-backup = 백업
commands-recover-discarded-changes = 버린 변경 사항 복구
commands-restores-the-files-and-staging-from = 이 백업에서 파일 및 스테이징 상태를 복원합니다. 현재 변경 사항과 겹칠 경우 Git이 복원을 거부하거나 충돌을 보고할 수 있습니다.
commands-restore = 복원
commands-after = 후
commands-before = 이전
commands-compare = 비교
commands-compare-two-versions-of-a-series = 리베이스 전후와 같은 일련의 커밋의 두 버전을 비교합니다.
commands-no-commits-to-compare = 비교할 커밋이 없습니다.
commands-compare-commit-ranges-2 = 커밋 범위 비교: { $before } → { $after }
commands-search-the-last-200-entries = 마지막 200개 항목 검색
commands-pattern-for-example-psd-or-assets = 패턴(예: *.psd 또는 assets/**)
commands-track = 트랙
commands-track-with-git-lfs = Git LFS로 추적하기
commands-checking-the-local-cache = 로컬 캐시 확인…
commands-git-lfs-cache = Git LFS 캐시
commands-git-lfs-found-no-cached-objects = Git LFS에서 정리할 수 있는 캐시된 객체를 찾지 못했습니다.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
       *[other] Git LFS에서 { $size }의 캐시된 객체 { $count }개를 찾았습니다.
    }
    이전 수정 사항은 이 파일들을 다시 다운로드해야 할 수 있습니다.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote }에 Git LFS 배치 엔드포인트가 없어 이 백업을 확인할 수 없습니다. 캐시는 여기에서 검토할 수 있습니다.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    캐시를 지우기 전에 Git LFS는 모든 후보가 { $remote }에 백업되었는지 확인합니다. 확인에 실패하면 정리 작업이 중지됩니다.

commands-review-git-lfs-cache-cleanup-2 = Git LFS 캐시 정리 검토
commands-verify-and-prune = 확인 및 정리
commands-more-actions = 추가 작업
commands-reset-to-this-commit = 이 커밋에 { $branch }을 재설정
commands-soft-keep-all-changes = 소프트 - 모든 변경 사항을 유지
commands-mixed-keep-working-copy-but-reset = 혼합 - 작업 복사본을 유지하지만 인덱스를 재설정
commands-hard-discard-all-changes = 힘든 - 모든 변경 사항을 버립니다
commands-reset-to-this-commit-2 = 이 커밋에 { $branch }을 재설정하시겠습니까?
commands-hard-reset-throws-away-all-uncommitted = 하드 리셋은 커밋하지 않은 변경 사항을 모두 버립니다. 실행 취소로 브랜치를 이전 위치로 되돌릴 수 있지만 버린 변경 사항은 복원할 수 없습니다.
commands-reset-hard = 하드 리셋
commands-fast-forward-to = { $branch }를 { $to }로 패스트 포워드
commands-merge-into-2 = { $branch }를 { $into }로 병합
commands-rebase-onto = { $branch }을 { $onto }로 리베이스
commands-push-2 = 푸시 { $branch }
commands-move-to-without-a-merge-commit = { $branch }을 { $to }로 옮기는 merge 커밋 없이.
commands-merge-into-git-fast-forwards-when = { $branch }를 { $into }로 병합합니다. 가능한 경우 Git이 패스트 포워드를 수행합니다.
commands-replay-s-commits-on-top-of = { $branch }의 커밋을 { $onto } 위에 다시 실행합니다.
commands-send-to-its-configured-push-destination = { $branch }을 구성된 푸시 대상으로 보내
commands-runs-in = { " " }{ $worktree }에서 실행 중입니다.
commands-checks-out-in-this-worktree = { " " }이 작업 트리에서 { $branch }를 체크아웃합니다.
commands-updates-the-current-worktree = { " " }현재 작업 트리 업데이트
commands-one-of-the-selected-refs-is = 선택한 참고문헌 중 하나가 더 이상 사용할 수 없습니다.
commands-one-of-the-selected-branches-changed = 선택한 브랜치 중 하나가 변경되었습니다. 현재 브랜쳐를 검토한 다음 다시 시도하십시오.
commands-check-out-or-first-to-merge = 먼저 { $target } 또는 { $source }를 체크아웃하여 병합하거나 리베이스하십시오.
commands-start-a-pull-request-from-into = { $source }에서 { $into }로 풀 리퀘스트를 시작합니다
commands-open-the-pull-request-form-with = 이 브랜치들을 선택한 채로 pull request 양식을 엽니다.
commands-branch-actions-2 = 브랜치 동작…
commands-checkout-2 = { $name } 체크아웃
commands-open-worktree-for = { $name }을 위한 작업 트리 열기
commands-squash-merge-into = { $branch }를 { $into }로 스쿼시 병합
commands-interactive-rebase-onto = 대화식 { $branch }에서 { $onto }로 리베이스
commands-push-3 = 푸시 { $name }
commands-compare-with-upstream-2 = 업스트림과 비교 · { $upstream }
commands-pull-fast-forward-only = { $name } 끌기(빠른 앞으로만)
commands-start-a-pull-request-from = { $name }에서 풀 리퀘스트 생성
commands-the-hosting-service = 호스팅 서비스
commands-view-pull-request-on = { $host }에서 풀 리퀘스트 #{ $number } 보기
commands-copy-link-for-pull-request = 풀 리퀘스트 #{ $number } 링크 복사
commands-explain-branch-changes-preview = AI로 브랜치 변경 사항 설명(미리 보기)
commands-set-upstream-now-deleted = 설정 업스트림 (지금은 { $upstream }, 삭제됨)
commands-set-upstream-now = Upstream 설정 ({ $upstream })
commands-create-worktree-from = { $name }에서 작업 트리 생성
commands-rename-commit = 커밋 이름 바꾸기
commands-create-tag-here = 여기에 태그 만들기
commands-remove-worktree-and-delete = 작업 트리 제거 및 { $name } 삭제…
commands-delete = 삭제 { $name }
commands-delete-2 = { $n } 삭제?
commands-delete-3 = 삭제
commands-the-branch-label-is-removed-you = 브랜치 레이블이 제거됩니다. 실행 취소 를 눌러 실행 복귀할 수 있습니다.
commands-delete-and = { $branch } 및 { $upstream } 삭제…
commands-delete-and-2 = { $branch }번과 { $upstream }번을 삭제하시겠습니까?
commands-the-local-branch-is-removed-undo = 로컬 브랜치가 제거되고 ({ app-undo } 를 클릭하면 복원됨) 모든 사람에게 원격 서버에서 { $upstream }이 삭제됩니다.
commands-delete-both = 모두 삭제
commands-delete-from-the-remote = 리모컨에서 { $branch }을 삭제하시겠습니까?
commands-this-removes-the-branch-on-the = 이렇게 하면 모든 사람에게 원격 서버의 브랜치가 제거됩니다.
commands-hide-in-the-graph = 그래프에서 숨기기
commands-show-in-the-graph = 그래프에 보이기
commands-solo = 솔로
commands-stop-soloing-this-branch = 이 브랜치의 솔로 작업 중지
commands-pin-to-left = 왼쪽으로 고정
commands-unpin-from-left = 왼쪽에서 고정 해제
commands-stop-soloing-all-branches = 모든 브랜치 솔로를 중지
commands-copy-branch-name = 브랜치 이름 복사
commands-copy-commit-sha = 커밋 샤 복사
commands-copy-link-to-branch = 링크를 브랜치로 복사
commands-checkout-the-commit-at = { $name }의 커밋 체크아웃
commands-stop-solo = 솔로 중지
commands-show-annotation = 주석 보기
commands-this-tag-has-no-annotation = 이 태그는 주석이 없습니다.
commands-push-to-remote = { $name }을 원격으로 푸시
commands-delete-from-remote = 원격에서 { $name } 삭제
commands-delete-from = { $remote }에서 { $tag }을 삭제하시겠습니까?
commands-delete-remote-tag = 원격 태그 삭제
commands-this-deletes-the-tag-on-the = 이렇게 하면 모든 사람의 원격 태그가 삭제됩니다. 로컬 태그는 유지됩니다.
commands-delete-locally = { $name } 로컬에서 삭제
commands-copy-tag-name = 태그 이름 복사
commands-copy-link-to-this-tag = 이 태그에 링크 복사
commands-cherry-pick-commit = 커밋 체리픽
commands-revert-commit = 커밋 되돌리기
commands-relative-to-parent = 부모 { $number } 기준: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action }은 { $number }와 관련이 있나요?
commands-cherry-pick-merge-against-parent = 부모 { $number }({ $parent })과 비교하여 병합의 변경사항을 적용합니다.
commands-revert-merge-against-parent = 부모 { $number } ({ $parent })와 비교하여 병합 변경 사항 취소.
commands-cherry-pick = 체리픽
commands-revert = 리버트
commands-bisect = 바이섹트
commands-mark-this-commit-good = 이 커밋을 좋음으로 표시
commands-mark-this-commit-bad = 이 커밋을 잘못된 것으로 표시
commands-skip-this-commit = 이 커밋을 건너뛰기
commands-start-bisect-here-bad = 여기서 바이섹트 시작 (나쁨)
commands-known-good-commit-branch-or-tag = 정상으로 확인된 커밋, 브랜치 또는 태그
commands-start-bisect = 바이섹트 시작
commands-squash-commits = Squash { $count }개의 커밋
commands-cherry-pick-commits = { $count }개 커밋 체리픽
commands-checkout-branch = 브랜치 체크아웃
commands-checkout-this-commit-detached-head = 이 커밋(분리된 HEAD) 체크아웃
commands-this-commit = 이 커밋
commands-create-worktree-from-2 = 작업 트리 생성 기준
commands-create-annotated-tag-here = 여기에 주석이 있는 태그를 만듭니다
commands-copy-commit-message = 커밋 메시지 복사
commands-copy-link-to-this-commit = 이 커밋의 링크 복사
commands-create-fixup-commit-for-this-commit = 이 커밋에 대한 fixup 커밋 만들기
commands-commit-the-currently-staged-changes-as = 현재 스테이징된 변경 사항을 "{ $summary }"에 대한 수정 사항으로 커밋하시겠습니까?
commands-create-fixup = 피처업 생성
commands-create-fixup-commit = 수정 커밋 만들기
commands-rebase-onto-this-commit = 이 커밋에 { $branch }을 리베이스
commands-edit-commit-history = 커밋 기록 편집
commands-create-patch-from-commit = 커밋에서 패치 만들기
commands-share-a-private-patch = 개인 패치 공유하기
commands-push-and-start-a-pull-request = { $branch }를 푸시하고 풀 리퀘스트 시작
commands-compare-commit-against-working-directory = 작업 디렉토리와 커밋을 비교하기
commands-copy-branch-name-2 = 브랜치 이름 복사: { $name }
commands-pin-to-left-2 = 왼쪽으로 고정: { $name }
commands-unpin-from-left-2 = 왼쪽에서 { $name } 핀 풀기
commands-solo-2 = 솔로: { $name }
commands-select-a-commit-on-the-checked = 체크아웃된 브랜치의 커밋 선택
commands-interactive-rebase-children-of = { $sha }의 대화형 리베이스 { $count }개 항목
commands-interactive-rebase-from-here = 여기서 { $branch }에 대해 인터랙티브 리베이스
commands-recompose-commits-with-ai = AI로 여기서 { $count }개의 커밋을 재구성
commands-squash-into-the-commit-below = 아래 커밋으로 스쿼시
commands-drop-commit = 커밋 삭제
commands-move-commit-up = 커밋을 위로 이동
commands-move-commit-down = 커밋을 아래로 이동
commands-apply-stash = 스태시 적용
commands-create-branch-from-stash-2 = stash에서 브랜치 만들기…
commands-edit-stash-message = 스태시 메시지 편집
commands-stash-message = 스태시 메시지
commands-delete-stash = 스태시 삭제
commands-delete-this-stash = 이 스태시 삭제?
commands-copy-stash-sha = 스태시 sha 복사
commands-apply-stashed-file = 스태시된 파일 적용
commands-restore-file-from-this-commit = 이 커밋에서 파일 복원하기
commands-replace-in-the-working-folder-with = 작업 폴더의 { $file }을 { $sha }의 버전으로 바꾸시겠습니까? 현재 변경사항은 백업으로 보관되며 작업에서 복원할 수 있습니다.
commands-restore-this-file = 이 파일 복원?
commands-unstage = 스테이징 해제
commands-stage = 스테이징
commands-stash-file = 파일 스태시
commands-discard-changes = 변경 사항 버리기
commands-discard-unstaged-changes-to-the-rename = { $file }의 스테이징되지 않은 변경 사항을 버리시겠습니까? 이름 변경은 스테이징된 상태로 유지됩니다. 되돌릴 수 있습니다.
commands-discard-all-changes-to-you-can = { $file }에 대한 모든 변경 사항을 버리시겠습니까? 실행 취소할 수 있습니다.
commands-discard = 변경 사항 버리기
commands-discard-changes-2 = 변경 사항을 버리시겠습니까?
commands-ignore-this-file = 이 파일 무시하기
commands-ignore-all-files-in = "{ $folder }" 에 있는 모든 파일 무시하기
commands-ignore-all-files-with-extension = 확장자 { $extension }이 있는 모든 파일 무시하기
commands-ignore = 무시
commands-ignore-and-stop-tracking = 추적 무시 및 중지
commands-track-files-with-git-lfs = Git LFS로 { $extension }개 파일 추적
commands-create-patch-from-file-changes = 파일 변경 사항으로 패치 생성
commands-delete-file = 파일 삭제
commands-delete-file-2 = 파일 삭제
commands-delete-this-file = 이 파일 삭제?
commands-permanently-delete-from-the-working-directory = 작업 디렉터리에서 { $file }을(를) 영구적으로 삭제하시겠습니까? 스테이징되지 않았거나 추적되지 않는 내용은 사라집니다. 스테이징된 변경 사항은 유지됩니다.
commands-lock-file = 파일 잠그기
commands-unlock-file = 파일 잠금 해제
commands-track-this-extension-and-require-a = 이 확장 기능을 추적하고 잠금을 요청하기
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = 외부 차이점 도구로 열기
commands-open-in-external-merge-tool = 외부 병합 도구로 열기
commands-copy-file-path = 파일 경로 복사
commands-stage-files = { $count }개 파일 스테이징
commands-unstage-files = { $count }개 파일 스테이징 해제
commands-stash-files = { $count }개 파일 스태시
commands-discard-changes-to-files = { $count }개 파일의 변경 사항 버리기
commands-discard-all-changes-to-files = { $count } 파일에 대한 모든 변경 사항을 버리시겠습니까? 실행 취소를 할 수 있습니다.
commands-delete-files = { $count }개 파일 삭제
commands-delete-these-files = 이 파일들을 삭제하시겠습니까?
commands-permanently-delete-files = 작업 디렉토리에서 { $count } 파일을 영구적으로 삭제하시겠습니까?
commands-delete-files-2 = 파일 삭제
commands-copy-file-paths = 파일 경로 복사
commands-copy-file-contents-to-clipboard = 파일 내용을 클립보드로 복사
commands-open-in = { $editor }에서 열기
commands-open-file-in-default-program = 기본 프로그램에서 파일 열기
commands-file-history-2 = 파일 기록
commands-containing-folder-history = 폴더 기록이 포함되어 있음
commands-repo-actions = 저장소 작업
commands-navigation = 탐색
commands-command-palette = 명령 팔레트
commands-ui = UI
commands-fetch-all = 모두 가져오기
commands-pull = 풀
commands-push = 푸시
commands-create-branch = 브랜치 만들기
commands-checkout = 체크아웃
commands-switch-branch = 브랜치 전환
commands-branch-actions = 브랜치 동작
commands-merge-rebase-fast-forward-compare-branches = merge rebase 빠른 앞으로 비교 브랜치 드래그 드롭
commands-create-tag = 태그 만들기
commands-stash = 스태시
commands-stash-and-keep-staged-changes = 스테이징된 변경 사항을 유지하고 스태시에 저장
commands-stash-untracked-files-only = 추적되지 않는 파일만 스태시에 저장
commands-pop-stash = Stash pop
commands-stage-all-changes = 모두 스테이징
commands-unstage-all-changes = 모두 스테이징 해제
commands-discard-all-changes = 모든 변경 사항 버리기
commands-reset-hard-all = 모든 것을 초기화
commands-undo = 실행 취소
commands-redo = 다시 실행
commands-focus-commit-message = 커밋 메시지 초점
commands-view-working-directory-changes-wip = 작업 디렉터리 변경 보기 wip
commands-search-commits = 커밋 검색
commands-review-commit-ai-context = 검토 커밋 AI 컨텍스트
commands-file-history = 파일 기록
commands-history = 기록
commands-blame = 블레임
commands-open-repo-in-vs-code = VS Code에서 저장소 열기
commands-command-line-console = 명령줄 콘솔
commands-open-external-terminal = 외부 터미널 열기
commands-folder-explorer-finder = 폴더 탐색기 찾기
commands-open-in-file-manager = 파일 관리자에서 열기
commands-open-in-external-diff-merge-tool = 외부 차이/병합 도구로 열기
commands-configure-gitflow = Gitflow 구성
commands-configure-lfs = lfs 구성
commands-initialize-lfs-on-this-repo = 이 저장소에서 LFS 초기화
commands-prune-lfs-storage = lfs 저장소 정리
commands-review-git-lfs-cache-cleanup = Git LFS 캐시 정리 검토
commands-configure-commit-signing = 커밋 서명 설정
commands-gpg-ssh-accounts-identity = gpg ssh 계정 정체성
commands-add-remote = 원격 저장소 추가
commands-set-upstream = 업스트림 설정
commands-add-a-new-worktree = 새 작업 트리 추가
commands-add-submodule = 하위 모듈 추가
commands-compare-commit-ranges = 커밋 범위 비교
commands-repository-maintenance = 저장소 유지보수
commands-go-to-head = HEAD로 이동
commands-go-to-line = 줄로 이동
commands-next-change = 다음 변경 사항
commands-previous-change = 이전 변경 사항
commands-fetch-more-repository-history = 저장소 기록 더 가져오기
commands-recover-commits-from-reflog = reflog에서 커밋 복구
commands-clean-up-local-branches = 로컬 브랜치 정리
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab 비트 벅 에이저 지라 트렐로 연결
commands-integrations = 서비스 연동
commands-sparse-checkout = 희소 체크아웃
commands-new-tab = 새 탭
commands-close-tab = 탭 닫기
commands-reopen-closed-tab = 닫힌 탭 다시 열기
commands-open-tabs-list = 탭 목록 열기
commands-jump-to-the-next-open-tab = 다음 열린 탭으로 이동
commands-jump-to-the-previous-open-tab = 이전 탭으로 이동
commands-move-tab-left = 탭을 왼쪽으로 이동
commands-reorder-rearrange = 재정렬
commands-move-tab-right = 탭을 오른쪽으로 이동
commands-select-tab-1 = 탭 1 선택
commands-select-tab-2 = 탭 2 선택
commands-select-tab-3 = 탭 3 선택
commands-select-tab-4 = 탭 4로 이동
commands-select-tab-5 = 탭 5로 이동
commands-select-tab-6 = 탭 6로 이동
commands-select-tab-7 = 탭 7로 이동
commands-select-tab-8 = 탭 8로 이동
commands-select-tab-9 = 탭 9로 이동
commands-open-repo = 저장소 열기
commands-search-for-a-repository-to-open = 열 폴더 검색
commands-clone-repo = 저장소 복제
commands-init-repo = 저장소 만들기
commands-initialize-create = 초기화 생성
commands-open-workspaces = 작업 공간 열기
commands-manage-workspaces = 작업 공간 관리
commands-workspace-group-repositories-create-delete-expor = 작업 공간 그룹 저장소 생성 삭제 내보내기
commands-open-repo-management = 오픈 저장소 관리
commands-repositories-favorites-recent-fetch-all-pull = 저장소 즐겨찾기 최근 가져오기 모두 가져오기
commands-open-favorite-repo-1 = 즐겨찾기 저장소 1 열기
commands-open-favorite-repo-2 = 즐겨찾기 저장소 2 열기
commands-open-favorite-repo-3 = 즐겨찾기 저장소 3 열기
commands-open-favorite-repo-4 = 즐겨찾기 저장소 4 열기
commands-open-favorite-repo-5 = 즐겨찾기 저장소 5 열기
commands-open-favorite-repo-6 = 즐겨찾기 저장소 6 열기
commands-open-favorite-repo-7 = 즐겨찾기 저장소 7 열기
commands-open-favorite-repo-8 = 즐겨찾기 저장소 8 열기
commands-open-favorite-repo-9 = 즐겨찾기 저장소 9 열기
commands-toggle-command-palette = 명령 팔레트 토글
commands-toggle-left-panel = 왼쪽 패널 토글
commands-toggle-commit-details-panel = 커밋 세부 정보 패널 켜기/ 끄기
commands-in-app-terminal-command-line-console = 앱 내 터미널 명령줄 콘솔
commands-toggle-terminal-panel = 터미널 패널 켜기/ 끄기
commands-new-terminal-tab = 새 터미널 탭
commands-close-terminal-tab = 터미널 탭 닫기
commands-next-terminal-tab = 다음 터미널 탭
commands-previous-terminal-tab = 이전 터미널 탭
commands-select-terminal-tab-1 = 터미널 탭 1 선택
commands-select-terminal-tab-2 = 터미널 탭 2 선택
commands-select-terminal-tab-3 = 터미널 탭 3 선택
commands-select-terminal-tab-4 = 터미널 탭 4 선택
commands-select-terminal-tab-5 = 터미널 탭 5 선택
commands-select-terminal-tab-6 = 터미널 탭 6 선택
commands-select-terminal-tab-7 = 터미널 탭 7 선택
commands-select-terminal-tab-8 = 터미널 탭 8 선택
commands-select-terminal-tab-9 = 터미널 탭 9 선택
commands-increase-zoom = 확대
commands-decrease-zoom = 축소
commands-reset-zoom = 확대/ 축소 초기화
commands-toggle-toolbar-labels = 도구 모음 레이블 토글
commands-toggle-menus-in-title-bar = 제목 표시줄의 메뉴 토글
commands-switch-theme = 테마 전환
commands-switch-to-profile = 프로필로 전환
commands-keyboard-shortcuts = 키보드 단축키
commands-preferences-options = 환경설정 옵션
commands-settings = 설정
commands-activity-log = 활동 로그
commands-logs = 로그
commands-filter-the-left-panel = 왼쪽 패널 필터링
commands-toggle-full-screen = 전체 화면 전환
commands-global = 전역
commands-repository = 저장소
commands-terminal = 터미널
commands-open-a-repository-first = 저장소를 먼저 엽니다
commands-open-a-files-changes-first = 파일의 변경 사항을 먼저 열기
commands-external-comparison-of-saved-commits-ranges = 저장된 커밋, 범위 및 스태시의 외부 비교는 사용할 수 없습니다. 이 선택에 대한 인앱 diff를 사용하십시오.
commands-there-is-no-favorite-repository = 즐겨찾기 저장소 { $number }가 없습니다.
commands-editor-ide = { $group } 편집기 아이디어
commands-open-repo-in = { $name }에서 저장소 열기
commands-local-branch = 로컬 브랜치
commands-remote-branch = 원격 브랜치
commands-tag = 태그
commands-current-choice = 현재
commands-workspace = 작업 공간
commands-workspace-repositories = { $count }개 저장소
commands-local = 로컬
commands-remote = 원격
commands-branches = 브랜치
commands-tags = 태그
commands-files = 파일
commands-search-for-commands-and-actions-e = 명령 및 작업 검색(예: 저장소 열기)
commands-search-for-a-branch-to-checkout = 체크아웃할 브랜치 검색
commands-choose-the-source-branch = 소스 브랜치 선택
commands-choose-the-target-branch-or-tag = 대상 브랜치 또는 태그 선택
commands-search-for-a-file-to-view = 파일 검색하여 기록/blame 보기
commands-search-for-a-file-to-view-2 = 누가 무엇을 했는지 확인하려면 파일을 검색합니다 (즉, blame).
commands-search-for-a-theme-to-switch = 전환할 테마 찾기
commands-search-for-a-profile-to-switch = 전환할 프로필 검색
commands-search-for-a-workspace-to-open = 열 작업 공간 검색
commands-loading-files = 파일 읽어오는 중…
commands-no-matches = 일치하는 항목 없음
commands-filter-shortcuts-f = 필터 단축키 ({ $menu } + F)
commands-preview-default-for = { $command }에 대한 기본 미리보기
commands-reset = 초기화
commands-press-keys = 키 누르기…
commands-click-then-press-the-new-keys = 클릭 후 새 키 누르기 (Esc 취소, Backspace 삭제)
commands-same-scope-conflict = 동일한 범위 충돌
commands-context-overlap = 컨텍스트 오버랩
commands-available-throughout-gitcraft-including-its-text = 텍스트 필드를 포함하여 GitCraft 전반에서 사용 가능합니다.
commands-available-throughout-gitcraft-when-a-text = 텍스트 필드가 포커스가 되어 있지 않을 때 GitCraft 전반에서 사용 가능합니다.
commands-requires-an-open-repository-editor-shortcuts = 열린 저장소가 필요합니다. 편집기 단축키는 패널이 키를 처리할 때 우선 순위를 가집니다.
commands-controls-the-built-in-terminal-for = 활성 저장소에 대한 내장 터미널을 제어합니다.

commands-also-assigned-to =
    { $scope }
    { $hint }

    또한 할당됨
    { $others }

commands-no-shortcut = 단축키 없음
commands-default = 기본값 · { $shortcut }
commands-restore-default = 기본값 복원
commands-cancel = 취소
commands-default-also-assigned-to = 기본값은 { $overlaps }에도 할당됩니다.
commands-built-in = 내장
commands-select-a-graph-row = 그래프 행 선택
commands-stage-or-unstage-the-file-in = diff의 파일 스테이징 또는 스테이징 해제
commands-save-file-edits = 파일 편집 저장
commands-custom-shortcuts-need-ctrl-alt-or = 사용자 지정 단축키는 Ctrl, Alt 또는 플랫폼 수정자(또는 F 키)가 필요합니다.
commands-arrow-keys-or-j-k = ↑ / ↓ 또는 J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = 처음 또는 마지막으로 로드된 그래프 행 선택
commands-clear-the-graph-selection-or-close = 그래프 선택 취소 또는 활성 보기 닫기
commands-commit-from-the-summary-or-description = 요약 또는 설명에서 커밋

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    { $file }에 적용될 변경사항 (+ 줄을 복원, - 줄을 제거)

    { $changes }

commands-discard-preview-limited = 미리 보기가 짧아졌습니다. 선택 영역 전체를 포함합니다.
commands-select-the-line-in-the-file-editor = 파일 편집기에서 줄을 선택한 다음 다음을 선택합니다.
commands-insert-a-line-below-or-above-in-the = 파일 편집기에서 아래 또는 위에 줄 삽입
commands-indent-or-outdent-lines-in-the-file = 파일 편집기에서 줄 들여쓰기 또는 빼내기
commands-expand-or-shrink-the-selection-in-the = 파일 편집기에서 선택 부분 확장 또는 축소

commands-discard-inverse-with-mode =
    { $file }에서 이 라인을 버리는 것은 또한 다음 파일 모드 변경을 되돌린다.
    { $mode }

    복원할 줄 (+) 또는 제거할 줄 (-)
    { $changes }
