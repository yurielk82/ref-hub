# 오너 로그인 경계

`/jobs`·`/resume`·`/edit` 은 로그인 전용이다. 익명 방문자는 홈의 로그인 화면으로 돌아간다.

## Sub-features

- 307 리다이렉트: `/jobs`→`/?manage=jobs`, `/resume`→`/?manage=resume`, `/edit`→`/?manage=login&next=%2F%3Fedit%3D1`
- 로그인 화면 `h2` "오너 로그인", `button "Google 계정으로 로그인"`
- `/api/me` → `{"canViewJobs":false}`

## How to get to it (user POV)

로그인 없이 `/jobs` 등을 연다.

## Driving it with agent-browser

```bash
export GLOBAL_RULES_BROWSER_OFFLOAD=0; B=http://127.0.0.1:3007; S=rh-verify-$$
curl -s -o /dev/null -w "%{http_code} %{redirect_url}\n" $B/jobs
agent-browser --session $S open "$B/?manage=login&next=%2F"
agent-browser --session $S snapshot -i -c | grep -E "오너 로그인|Google"
agent-browser --session $S close
```

## Gotchas

- 끝 상태: 307 과 로그인 화면. Google 로그인 버튼은 누르지 않는다.
- **오너 계정 필요**: 로그인 뒤 공고 모음·이력서 버전·DOCX 내려받기·`/edit` 저장은 이 스킬로 증명하지 못한다(비밀번호 로그인 없음, 허용 목록 Google 계정만). 개인 정보와 저장 동작이 있어 열지 않는다.
