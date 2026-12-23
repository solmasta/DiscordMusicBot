#!/bin/sh
# Every simulated test, four at a time; prints any failure and a one-line total.
cd "$(dirname "$0")" || exit 1
out=$(mktemp -d)
ls *_test.py | xargs -P 4 -I{} sh -c 'timeout 300 python3 {} > '"$out"'/{}.log 2>&1 || echo "{} exit code $?" >> '"$out"'/bad'
for f in "$out"/*.log; do grep "^FAIL\|Traceback\|^LUA\|Error:" "$f" | sed "s|^|$(basename "$f" .log): |"; done
[ -f "$out/bad" ] && cat "$out/bad"
echo "$(ls *_test.py | wc -l) test files, $(cat "$out"/*.log | grep -c '^PASS') checks passed, $(cat "$out"/*.log | grep -c '^FAIL') failed"
rm -rf "$out"
