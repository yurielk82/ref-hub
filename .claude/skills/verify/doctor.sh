#!/usr/bin/env bash
# ref-hub 3007 인스턴스를 읽기 전용으로 점검한다. 문제가 있으면 1.
set -u
B=${REF_HUB_BASE:-http://127.0.0.1:3007}
PORT=${B##*:}; PORT=${PORT%%/*}
rc=0
pid=$(ss -ltnp 2>/dev/null | awk -v p=":$PORT" '$4 ~ p"$" {print $0}' | grep -o 'pid=[0-9]*' | head -1 | cut -d= -f2)
if [ -z "$pid" ]; then echo "FAIL 포트 $PORT 소유 프로세스 없음"; exit 1; fi
echo "포트 $PORT pid=$pid 릴리스=$(readlink "/proc/$pid/cwd" 2>/dev/null)"
chk() { # 경로 기대코드
  code=$(curl -s -o /dev/null -w '%{http_code}' --max-time 15 "$B$1")
  if [ "$code" = "$2" ]; then echo "ok   $1 $code"; else echo "FAIL $1 $code (기대 $2)"; rc=1; fi
}
for p in / /ax /docs /projects/kpi /pharmkpi; do chk "$p" 200; done
for p in /jobs /resume /edit; do chk "$p" 307; done
me=$(curl -s --max-time 10 "$B/api/me")
if [ "$me" = '{"canViewJobs":false}' ]; then echo "ok   /api/me $me"; else echo "FAIL /api/me $me"; rc=1; fi
exit $rc
