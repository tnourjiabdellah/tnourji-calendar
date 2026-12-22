#!/bin/sh
# Opens the installed app on a virtual screen and checks that its window really runs.
# Usage: xvfb-run -a dbus-run-session -- tests/smoke.sh
set -u
export GSK_RENDERER=cairo LIBGL_ALWAYS_SOFTWARE=1
log=$(mktemp)
tnourji-calendar >"$log" 2>&1 &
app=$!
sleep 20
ok=1
kill -0 "$app" 2>/dev/null || { echo "FAIL: the app closed by itself"; ok=0; }
pgrep -f WebKitWebProcess >/dev/null || { echo "FAIL: the page did not start"; ok=0; }
kill "$app" 2>/dev/null
cat "$log"
[ "$ok" = 1 ] && echo "OK: the app opened and stayed open"
[ "$ok" = 1 ]
