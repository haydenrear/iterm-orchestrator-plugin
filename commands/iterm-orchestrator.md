---
description: Ask the iTerm orchestrator about every terminal, or hand it a task (nudge, remind, recover).
argument-hint: <question or instruction>
---

Use the `iterm-orchestrator` MCP tools (list_panes, list_sessions, read_screen, read_transcript, send_to_pane,
nudge, remind, notify, recover) to handle this request about the other terminals:

$ARGUMENTS

Rules: cite panes by name; never type into a pane that is working or that the user touched in
the last two minutes (send_to_pane refuses, do not pass force); `recover iterm`/`recover mac`
only if the user explicitly asked here. Reply in a few short lines.
