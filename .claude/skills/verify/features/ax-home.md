# AX 포트폴리오 홈

업무 자동화·AX 직무용 첫 화면. 같은 사실을 다른 관점으로 보여 준다.

## Sub-features

- `h1` "반복은 시스템에, 판단은 사람에게"
- 도입 카드 3개와 `region "대표 사례"`
- `DisclosureTriangle "인용 보기"`

## How to get to it (user POV)

`/ax` 를 연다.

## Driving it with agent-browser

```bash
export GLOBAL_RULES_BROWSER_OFFLOAD=0; B=http://127.0.0.1:3007; S=rh-verify-$$
agent-browser --session $S open $B/ax
agent-browser --session $S snapshot -i -c | head -30
agent-browser --session $S find role link click --name "KPI. · 제약 영업 운영 플랫폼 사례 보기"
agent-browser --session $S get url
agent-browser --session $S close
```

## Gotchas

- 끝 상태: 네비게이션 이름 "포트폴리오 메뉴", `h1` 위 문구, 대표 사례 카드 링크가 보인다.
- `/docs` 의 상단 메뉴는 "AX 포트폴리오 메뉴"(작업·경력·연락)로 다르다.
- 사례 링크의 도착 주소가 `/projects/<slug>` 인지 `get url` 로 확인한다(`ax-cases` 쪽 slug가 다를 수 있다).
