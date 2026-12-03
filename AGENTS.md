# ref-hub

포트폴리오 + 프로젝트 레퍼런스 사이트(ref.dvsharp.com, 공개). 공개 포트폴리오는 AX 하나가 기본(`/`)이다(2026-11-18 영업관리 트랙을 AX에 합침, re-hub #46). 지원처별 첫 화면은 하위 주소로 둔다(`/pharma` 제약 영업관리·영업기획, `/fde` FDE·현장 배포, `/it` AI 네이티브 개발·코드 품질, 오너 2026-12-02·12-03. AX 홈은 현업 업무 전환, FDE는 고객 현장 구축·인계, IT는 AI 코딩 결과의 운영 품질 검증으로 겹치지 않게 나눈다). 하위 주소는 사례 16개를 함께 쓰고 첫 화면 문구·성과 숫자·대표 사례 순서만 다르며, 원본은 `data/selected-portfolio/portfolio-ax.json`의 `audiences`다. 사례 사실의 원본은 `data/work-history.ts`·`data/ax-cases/`다. 하위 경로는 프로젝트별 Nextra 매뉴얼이다. DB는 없다.

운영 화면은 이 저장소를 Rust로 옮긴 `~/GitHub/re-hub`가 낸다(2026-11-16 전환). 이 저장소는 문구·자료·이미지의 원본이다. 공개 주소는 2026-11-18부터 yurielk82.github.io다(오너 결정). re-hub가 방문자 화면을 정적 사본으로 떠서 그 저장소에 올리고, ref.dvsharp.com은 로그인·편집·이력서·공고만 맡으며 익명 방문자를 사본으로 넘긴다(re-hub `AGENTS.md`).

- 공고 모음(`/jobs`)·이력서(`/resume`)·홈페이지 편집(`/edit`)은 로그인 전용이다. 홈페이지 문구는 `/edit`에서 수정·저장하며, 저장소 밖 `RESUME_DATA_DIR/portfolio/`의 수정본을 코드 기본값에 덮어 적용한다. 공개 홈페이지는 요청마다 수정본을 읽으므로 재배포 없이 반영된다. 공용 Supabase(`sb.dvsharp.com`)의 Google 로그인을 거쳐 허용 목록(`JOBS_ALLOWED_EMAILS`) 계정만 들어오고, 서버가 페이지마다 다시 확인한다(`auth.ts`, `app/auth/`, `proxy.ts`). Google 콘솔은 건드리지 않고 Supabase 허용 주소에 `/auth/callback`만 둔다. 공고는 하루 한 번 사람인에서 받아 저장소 밖 파일에 둔다. API 키가 있으면 API, 없으면 공개 검색 화면을 읽는다(`scripts/collect-jobs.ts`, `lib/jobs/`). 이력서는 사람인·잡코리아·리멤버·원티드에 칸별로 붙여 넣는 원본이며(사이트마다 칸이 달라 버전을 따로 쌓는다, `?p=jobkorea`·`?p=remember`·`?p=wanted`. 리멤버·원티드는 제출용 파일이 없다), 개인 정보라 버전별 JSON 파일로 저장소 밖에만 둔다(`lib/resume/`, 저장은 새 버전으로만). 사람인 '파일로 이력서 만들기'용으로 버전마다 이력서·경력기술서·자기소개서 DOCX를 내려받는다(`/resume/download`, `lib/resume/document.ts`). 서버 설정·비밀 파일은 `ops/systemd/README.md`.

지원 이력은 저장소 밖 `RESUME_DATA_DIR/applications/tracker.csv` 한 곳에 쌓는다(개인 정보라 이 공개 저장소에 두지 않는다). 접수를 확인한 지원은 그 자리에서 한 줄 더한다. 열과 상태 값은 `job-application-kr` 스킬의 `templates/tracker.csv`·`scripts/tracker.py`를 따르고, 뒤에 `지원일·경로·근거·서류결과·전형` 열을 둔다. 이력서 버전 저장·지원서 임시저장은 접수가 아니다. 서류 결과(합격·불합격·대기)와 그 뒤 전형(인적성·역량검사·면접 일정과 결과)이 나오면 그때마다 `서류결과`·`전형`·`상태`를 고친다. 어떤 이력서·직무가 서류를 통과하는지 비교하는 근거라 결과를 빠뜨리지 않는다. 결과는 플랫폼 지원현황(사람인·잡코리아·리멤버·원티드)과 Gmail(사람인 입사지원 완료·열람·불합격 메일, 그리팅·나인하이어 결과·일정 메일)에서 대조하고 근거 열에 대조일을 적는다. 같은 공고에 두 경로로 낸 지원은 한 행에만 진행을 적고 다른 행의 `서류결과`를 `중복`으로 둔다. 마감일이 지났거나 공고가 접수마감·종료됐는데 결과 통지가 없는 지원은 `서류결과`·`상태`를 불합격으로 두고, 근거에 불합격 간주와 확인일을 적는다(오너 2026-12-03). 그 뒤 연락이 오면 다시 고친다. 상시·채용 시 마감 공고와 마감일을 모르는 지원은 대기로 둔다. 2026-12-03 원장이 없어 지원한 직무를 세션 기록에서 찾아야 했다.

## 문서 흐름

- csoweb·kpis-dsr-api·ev-motor-reliability 매뉴얼은 각 저장소의 `docs/manual/`이 원본이다. 그 저장소에서 고친 뒤 여기서 `git submodule update --remote repos/<project>` → `pnpm run sync`(`scripts/sync-docs.mjs`가 `content/<project>/`로 복사)한다.
- `content/pharmkpi/`·`content/corerx/`·`content/edi-verification/`·`content/har-eval/`·`content/claude-code-system/`은 이 저장소에서 직접 편집한다.
- 탐색 항목을 바꾸면 같은 폴더의 `_meta.tsx`도 함께 고친다. studiogo는 숨김이다(submodule만 보존).
- 매뉴얼은 공개 문서다. 비밀 값·포트·서버 경로·서비스 유닛 이름·사내망 접근 방식·거래처·직원 이름·금액을 싣지 않는다. 운영 화면은 re-hub가 순수 마크다운만 그리므로 JSX 컴포넌트·HTML 태그를 쓰지 않는다.
- 운영에 내려면 이 저장소 병합 뒤 `content/`를 re-hub `content/`로 복사하고 re-hub에서 `python3 tools/docs/pagemap.py`로 탐색 지도를 다시 만든다. 매뉴얼 목록(`/docs`)의 설명은 `data/manuals.ts`와 re-hub `data/manuals.json`에 같이 있다.
- 포트폴리오 사례 문구의 원본은 `data/work-history.ts`다. 해당 저장소(README·`docs/plans`·git log)와 `~/GitHub/wiki`에서 날짜·커밋 근거가 있는 사실만 쓰고 현재 운영 상태(운영·중지·이관)를 함께 적는다. 거래처명·직원 이름·금액은 싣지 않는다.

## 빌드 함정

- 확인용 빌드는 `WORKSPACE_VERIFY_BUILD=1`로 돌려 `.next-verify`에 쓴다. 이 변수가 빠지면 운영 `.next`를 덮어 `.next/standalone`이 지워지고 사이트 CSS·JS가 500이 된다(2026-10-07 사고). 빌드 전후로 운영 `.next/BUILD_ID` 시각을 비교한다.
- 빌드는 `package.json` `build`처럼 `--disable-wasm-trap-handler`와 `--max-old-space-size=4096`을 유지한다. 빼면 `WebAssembly.Instance(): Out of memory`가 난다.
- 원본은 없는 `/_next/static/*` 요청에 1년 캐시가 붙은 404를 낸다(Nextra catch-all이 받음). 배포 중 옛 청크 404가 Cloudflare에 1년 캐시된 사고(2026-08-30) 뒤로 `next.config.mjs`의 `deploymentId`가 자산 URL에 `?dpl=`을 붙인다. 404 TTL 자체는 Nginx/Cloudflare 소관이라 바꾸려면 별도 승인이 필요하다.

<!-- BEGIN:nextjs-agent-rules -->

## This is NOT the Next.js you know

This version has breaking changes — APIs, conventions, and file structure may all differ from your training data. Read the relevant guide in `node_modules/next/dist/docs/` (resolved from this file's directory; in monorepos the `next` package may not be visible from the repo root) before writing any code. Heed deprecation notices.

This block is written and re-added by `next dev` — verify at `node_modules/next/dist/server/lib/generate-agent-files.js`. Removing it from a diff only re-creates the uncommitted change; committing it with your work keeps the tree clean.

<!-- END:nextjs-agent-rules -->

## Agent skills

### Issue tracker

GitHub 이슈(`gh`). See `docs/agents/issue-tracker.md`.

### Triage labels

기본 다섯 라벨(`needs-triage`·`needs-info`·`ready-for-agent`·`ready-for-human`·`wontfix`). See `docs/agents/triage-labels.md`.

### Domain docs

단일 맥락(`GLOSSARY.md` + `docs/adr/`). See `docs/agents/domain.md`.
