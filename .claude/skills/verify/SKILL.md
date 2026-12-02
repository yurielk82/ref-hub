---
name: verify
description: ref-hub 포트폴리오 사이트(/ 영업관리 트랙, /ax 업무 자동화 트랙, /projects 사례, /docs·프로젝트 매뉴얼, 오너 로그인 경계)를 사용자처럼 열어 문구·화면 변경이 실제로 보이는지 증명한다. 이미 떠 있는 서버 http://127.0.0.1:3007 을 agent-browser 로 읽기 전용으로 연다. 사례 문구·메뉴·매뉴얼 변경을 병합한 뒤, "화면에서 확인했다"를 말하기 전에 쓴다.
---

# ref-hub 화면 검증

공개 방문자 화면은 지금 `~/GitHub/re-hub`(Rust)가 정적 사본으로 낸다. 이 스킬은 이 저장소(Next.js)가 포트 3007에 띄운 인스턴스를 연다. 그래서 병합 직후 화면이 아니라 **마지막으로 배포된 릴리스**를 본다. 변경이 안 보이면 먼저 배포 여부(`doctor.sh` 의 릴리스 경로)를 의심한다.

작업 트리에서 `next dev`·`next build`를 띄우지 않는다. `WORKSPACE_VERIFY_BUILD=1` 없이 빌드하면 운영 `.next` 가 지워진다(`AGENTS.md` 「빌드 함정」). 서버를 재시작·배포하지 않는다.

## 띄우기

띄우지 않는다. `http://127.0.0.1:3007`(`bin/projects.tsv` 의 ref-hub 행, next-standalone)이 떠 있으면 그대로 쓴다. 꺼져 있으면 증명 불가로 보고하고 끝낸다.

## 사전 점검

```bash
bash .claude/skills/verify/doctor.sh      # 3007 미응답·공개 경로 비정상이면 1
```

포트 소유 프로세스와 그 릴리스 폴더, `/`·`/ax`·`/docs`·`/projects/kpi` 의 HTTP 코드, 로그인 전용 경로(`/jobs`·`/resume`·`/edit`)가 로그인 화면(`?manage=`)으로 307 되는지, `/api/me` 가 `{"canViewJobs":false}` 인지를 본다. 모두 읽기 요청이다.

## 조작

```bash
export GLOBAL_RULES_BROWSER_OFFLOAD=0     # PC 브라우저 경로가 막힌 날이 있어 서버에서 연다
B=http://127.0.0.1:3007; S=rh-verify-$$
agent-browser --session $S open $B/
agent-browser --session $S snapshot -i -c
agent-browser --session $S find role link click --name "KPI. · 제약 영업 운영 플랫폼 사례 보기"
agent-browser --session $S get url          # → $B/projects/kpi
agent-browser --session $S screenshot "$EV/projects-kpi.png"
```

- 메뉴는 `navigation "포트폴리오 메뉴"`(사례·소개·이력·기술·기록·이메일), 본문은 `region`/`article` 이름과 `h1`/`h2` 제목으로 찾는다. 주소창이 `/about`·`/projects` 에서 `/#about`·`/#work` 로 307 되는 것은 정상이다.
- 오너 로그인(`Google 계정으로 로그인` 버튼)은 **누르지 않는다**. ref.dvsharp.com 의 로그인은 이 저장소(Next)가 아니라 re-hub Rust 서버가 낸다. 로그인 뒤 화면은 re-hub 의 검증 로그인(읽기 전용 역할)으로 증명한다: `~/GitHub/re-hub` 의 `.claude/skills/verify/drive-reader.sh`. 검증 계정은 오너가 아니라 보기만 하므로 이 스킬은 로그인 전 경계까지만 증명하고, 저장·내려받기는 증명하지 않는다.
- `/edit` 저장, 이력서·공고 화면은 개인 정보·저장 동작이 있어 열지 않는다.

## 증거

- `~/.cache/ref-hub-verify/<날짜-시각>-<기능>/` 에 스크린샷, 연 주소, 확인한 snapshot 줄을 남긴다(`EV=` 로 지정). 정리해도 지우지 않는다.
- 클릭한 동작과 그 뒤 상태(주소, `h1`, 목차 링크)를 같이 남긴다. 마지막 화면 한 장만으로는 부족하다.
- 문구를 확인했다고 말하려면 원본(`data/work-history.ts`, `data/projects/`, `content/`)의 같은 문장과 맞춘다.

## 정리

```bash
agent-browser --session $S close
```

시작한 세션만 닫는다. 이름으로 프로세스를 끄지 않는다. 증거 폴더는 지우지 않는다.

## 기능 지도

`features/README.md` 에 기능별 경로·이름표·끝 상태가 있다.
