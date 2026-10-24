#!/bin/sh
# Relay the Claude Code hook payload (stdin) to the iterm-orchestrator daemon. Never blocks or fails the agent.
# Skip inside the orchestrator agent itself (it runs from ~/.iterm-orchestrator) so it does not watch itself.
case "${PWD:-}" in "${ITERM_ORCHESTRATOR_HOME:-$HOME/.iterm-orchestrator}"*) exit 0 ;; esac
BIN="$(command -v iterm-orchestrator 2>/dev/null || echo "$HOME/.skill-manager/bin/cli/iterm-orchestrator")"
[ -x "$BIN" ] || exit 0
exec "$BIN" hook "${1:-claude}" 2>/dev/null || exit 0
