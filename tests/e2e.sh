#!/usr/bin/env bash
# Smoke test of the running site on an empty database: it answers, serves the app and keeps sync closed.
# Usage: tests/e2e.sh http://127.0.0.1:8099   (run by scripts/check.sh)
B="${1:-http://127.0.0.1:8009}"
pass=0; fail=0
ok(){ if [ "$2" = "$3" ]; then pass=$((pass+1)); else fail=$((fail+1)); echo "FAIL: $1 (got $2, want $3)"; fi; }
code(){ curl -s -o /dev/null -w '%{http_code}' --max-time 20 "$@"; }

# Static files are served by the web server, not by index.php: here they must exist, the deploy asks the live site.
for file in panel.html sw.js manifest.webmanifest manifest.json assets/app.css assets/app.js assets/panel.js assets/background.js; do
    ok "public/$file" "$([ -s "public/$file" ] && echo built || echo missing)" built
done
for path in / /api/health /api/auth/me; do
    ok "GET $path" "$(code "$B$path")" 200
done
# The web side is only the sync server: a short page, the app itself is the extension.
ok "home shows the about page" "$(curl -s "$B/" | grep -c '<h1>Tab Shelf</h1>')" 1
ok "database ok" "$(curl -s "$B/api/health" | grep -o '"database":"ok"')" '"database":"ok"'
ok "unknown page" "$(code "$B/nope")" 404
ok "sync needs sign-in" "$(code -H 'Content-Type: application/json' -d '{}' "$B/api/sync")" 401
echo "passed=$pass failed=$fail"; [ "$fail" = 0 ]
