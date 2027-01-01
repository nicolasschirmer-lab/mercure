#!/usr/bin/env bash
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
sql(){ psql -X -v ON_ERROR_STOP=1 -At "$@"; }
sql <<'SQL'
INSERT INTO finops_budget VALUES ('race-budget','EUR',100),('race-replay','EUR',100);
INSERT INTO finops_approval(approval_id,request_id,project_id,action,sponsor_id,currency,maximum_micros,approved_at,expires_at) VALUES
('race-a','race-q1','race-budget','api','fixture','EUR',70,now(),now()+interval '1 hour'),
('race-b','race-q2','race-budget','api','fixture','EUR',70,now(),now()+interval '1 hour'),
('race-c','race-q3','race-replay','api','fixture','EUR',30,now(),now()+interval '1 hour');
SQL
race(){
 local first="$1" second="$2" expected="$3" a=0 b=0
 sql -c "$first" >"$tmp/a" 2>&1 & local pa=$!
 sql -c "$second" >"$tmp/b" 2>&1 & local pb=$!
 wait "$pa" || a=$?
 wait "$pb" || b=$?
 if [[ "$a" == 0 && "$b" != 0 ]]; then grep -F "$expected" "$tmp/b"
 elif [[ "$b" == 0 && "$a" != 0 ]]; then grep -F "$expected" "$tmp/a"
 else cat "$tmp/a" "$tmp/b"; return 1; fi
}
race "SELECT finops_reserve('race-r1','race-a','race-q1','race-budget','EUR','api',70)" "SELECT finops_reserve('race-r2','race-b','race-q2','race-budget','EUR','api',70)" "Budget exceeded"
race "SELECT finops_reserve('race-r3','race-c','race-q3','race-replay','EUR','api',30)" "SELECT finops_reserve('race-r4','race-c','race-q3','race-replay','EUR','api',30)" "Approval already consumed"
[[ "$(sql -c "SELECT count(*) FROM finops_reservation WHERE project_id IN ('race-budget','race-replay')")" == 2 ]]
