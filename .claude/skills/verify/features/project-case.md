# 프로젝트 사례 상세

홈 사례 카드를 누르면 열리는 사례 본문. 목차·결과 지표·화면 캡처를 가진다.

## Sub-features

- 본문 `article "KPI. 제약 영업 운영 플랫폼"`
- 목차 `navigation "KPI. · 제약 영업 운영 플랫폼 목차"`
- 화면 확대 버튼 `button "종합 현황 화면 확대"`
- `DisclosureTriangle "공개용 화면 안내"`

## How to get to it (user POV)

홈 `/` 의 `region "대표 사례"` 에서 카드를 누르거나 `/projects/kpi` 를 직접 연다.

## Driving it with agent-browser

```bash
export GLOBAL_RULES_BROWSER_OFFLOAD=0; B=http://127.0.0.1:3007; S=rh-verify-$$
agent-browser --session $S open $B/
agent-browser --session $S find role link click --name "KPI. · 제약 영업 운영 플랫폼 사례 보기"
agent-browser --session $S get url   # → $B/projects/kpi
agent-browser --session $S snapshot -i -c | head -30
agent-browser --session $S find role link click --name "11개 1차 메뉴와 업무 범위"
agent-browser --session $S screenshot "$EV/projects-kpi.png"
agent-browser --session $S close
```

## Gotchas

- 끝 상태: 주소 `/projects/kpi`, `h1` "KPI. 제약 영업 운영 플랫폼", `h2` "내가 맡은 일", 목차 링크 7개("ERP 전환 뒤의 업무 공백" … "검증과 업무 자동화의 결과").
- 목차를 누르면 주소 끝에 `#kpi-section-3` 같은 앵커가 붙는다(2026-12-01 증명: "11개 1차 메뉴와 업무 범위" → `#kpi-section-3`).
- `대표 사례로` 링크로 홈에 돌아온다. 본문 원본은 `data/projects/`·`data/work-history.ts`.
