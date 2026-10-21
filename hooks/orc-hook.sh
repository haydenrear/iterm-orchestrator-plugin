#!/bin/sh
# Relay the Claude Code hook payload (stdin) to the orc daemon. Never blocks or fails the agent.
# Skip inside the orchestrator agent itself (it runs from ~/.orc) so it does not watch itself.
case "${PWD:-}" in "${ORC_HOME:-$HOME/.orc}"*) exit 0 ;; esac
ORC="$(command -v orc 2>/dev/null || echo "$HOME/.skill-manager/bin/cli/orc")"
[ -x "$ORC" ] || exit 0
exec "$ORC" hook "${1:-claude}" 2>/dev/null || exit 0
