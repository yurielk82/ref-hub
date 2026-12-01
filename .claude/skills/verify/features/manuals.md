# 문서 목록·프로젝트 매뉴얼

`/docs` 가 매뉴얼 목록이고, 프로젝트별 Nextra 매뉴얼이 `/pharmkpi`·`/csoweb` 등에 있다.

## Sub-features

- `/docs` 목록(`h1` "문서", 카드별 `프로젝트 상세`)
- 매뉴얼 왼쪽 메뉴(`소개`, `사용자 매뉴얼`, `운영자 매뉴얼`)와 `combobox "문서 검색..."`

## How to get to it (user POV)

`/docs` 를 열어 항목을 누르거나 `/pharmkpi` 를 직접 연다.

## Driving it with agent-browser

```bash
export GLOBAL_RULES_BROWSER_OFFLOAD=0; B=http://127.0.0.1:3007; S=rh-verify-$$
agent-browser --session $S open $B/pharmkpi
agent-browser --session $S snapshot -i -c | head -30
agent-browser --session $S find role link click --name "종합 현황과 월간 KPI 보기"
agent-browser --session $S get url
agent-browser --session $S close
```

## Gotchas

- 끝 상태: 왼쪽 메뉴 링크가 보이고, 클릭 뒤 주소가 `/pharmkpi/...` 하위로 바뀌며 본문 제목이 나온다.
- 매뉴얼 원본은 `content/<프로젝트>/`. csoweb·kpis-dsr-api·ev-motor-reliability 는 submodule 복사본이다.
- 이 서버의 매뉴얼은 마지막 배포 시점 기준이라 병합 직후 문구는 배포 전엔 안 보인다.
