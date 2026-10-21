#!/bin/sh
# SessionStart: make sure the orc daemon is up (launchd kickstart, else detached start).
case "${PWD:-}" in "${ORC_HOME:-$HOME/.orc}"*) exit 0 ;; esac
ORC="$(command -v orc 2>/dev/null || echo "$HOME/.skill-manager/bin/cli/orc")"
[ -x "$ORC" ] || exit 0
"$ORC" ensure >/dev/null 2>&1 </dev/null || true
exit 0
