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
- 로그인은 운영을 내는 re-hub의 검증 로그인 경로를 쓴다(vl-rust 작업 뒤 증명). 이 저장소(Next)에는 비밀번호 로그인이 없다. 로그인 뒤 이력서·`/edit` 저장·DOCX는 개인 정보와 저장 동작이 있어 읽기만 하고 저장·내려받기·제출은 누르지 않는다.
