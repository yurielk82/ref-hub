# 영업관리 포트폴리오 홈

제약사 영업관리 지원용 첫 화면. 사례·소개·이력·기술·기록·이메일 섹션이 한 페이지에 있다.

## Sub-features

- 상단 메뉴 `navigation "포트폴리오 메뉴"`
- 대표 사례 카드(`region "대표 사례"`)와 `region "함께 만든 업무와 도구"`
- 다크 모드 버튼 `button "어두운 화면으로 전환"`

## How to get to it (user POV)

`/` 를 연다. 메뉴의 `사례`·`소개·이력`·`기술`·`기록`을 누르면 같은 페이지 안 구역으로 이동한다. `/about`·`/projects` 는 `/#about`·`/#work` 로 307 된다.

## Driving it with agent-browser

```bash
export GLOBAL_RULES_BROWSER_OFFLOAD=0; B=http://127.0.0.1:3007; S=rh-verify-$$
agent-browser --session $S open $B/
agent-browser --session $S snapshot -i -c
agent-browser --session $S find role link click --name "소개·이력"
agent-browser --session $S get url   # → $B/#about
agent-browser --session $S close
```

## Gotchas

- 끝 상태: `h1` "엑셀로 모으고 맞추던 영업 보고를 자동화했습니다", `h2` "대표 사례"·"함께 만든 업무와 도구"·"주요 업무 변화"·"소개·이력"이 보인다.
- 문구 원본은 `data/work-history.ts`·`data/selected-portfolio/`. `/edit` 수정본이 있으면 코드 기본값과 다를 수 있다.
- 메뉴가 `/ax` 로 가는 링크는 없다(트랙끼리 링크하지 않는다).
