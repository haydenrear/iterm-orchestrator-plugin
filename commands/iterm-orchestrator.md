---
description: Ask the iTerm orchestrator about every terminal, session and project, or hand it a task (reopen, close, harvest, follow up a PR, spawn an agent, remind, recover).
argument-hint: <question or instruction>
---

Use the `iterm-orchestrator` MCP tools to handle this request about the other terminals, sessions and projects:

$ARGUMENTS

Start from `agenda` when the request is open-ended. Rules: cite sessions by project and name, PRs
by number; never type into a pane that is working or that the user touched in the last two
minutes (send_to_pane refuses; do not pass force); record a closure decision only when the user
gave it here; `recover iterm`/`recover mac` only if the user explicitly asked here. Reply in a few
short lines.
