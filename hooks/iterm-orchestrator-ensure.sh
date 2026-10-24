#!/bin/sh
# SessionStart: make sure the iterm-orchestrator daemon is up (launchd kickstart, else detached start).
case "${PWD:-}" in "${ITERM_ORCHESTRATOR_HOME:-$HOME/.iterm-orchestrator}"*) exit 0 ;; esac
BIN="$(command -v iterm-orchestrator 2>/dev/null || echo "$HOME/.skill-manager/bin/cli/iterm-orchestrator")"
[ -x "$BIN" ] || exit 0
"$BIN" ensure >/dev/null 2>&1 </dev/null || true
exit 0
