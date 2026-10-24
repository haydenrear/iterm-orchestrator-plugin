---
name: iterm-orchestrator
description: Use when the user asks about other terminals or agent sessions on this Mac, wants a message sent to one, a reminder left with the orchestrator, a session reviewed or compacted, or Docker, iTerm2 or the machine recovered.
skill-imports: []
---

# iterm-orchestrator

The iTerm orchestrator runs as a daemon over every iTerm2 pane (home `~/.iterm-orchestrator`). From any
Claude Code session the `iterm-orchestrator` MCP server gives you its tools; from a shell the `iterm-orchestrator` CLI does
the same. Everything you do through them is logged to the ledger and to the session records in
`~/.iterm-orchestrator/sessions/`.

## Tools (MCP) and the CLI equivalent

| Need | MCP tool | CLI |
|---|---|---|
| what is every pane doing | `list_panes` | `iterm-orchestrator status` |
| a pane's screen | `read_screen` | `iterm-orchestrator status --json` |
| the session state machine | `list_sessions`, `get_session` | `iterm-orchestrator sessions`, `iterm-orchestrator session <id>` |
| a session's conversation | `read_transcript` | (agent only) |
| type into a pane | `send_to_pane` | `iterm-orchestrator send <pane> "..."` |
| type a named prompt | `nudge` | `iterm-orchestrator nudge <pane> <prompt>` |
| record an action outcome | `set_session_action` | (agent only) |
| reach the user | `notify` | `iterm-orchestrator notify` |
| reminder | `remind` | `iterm-orchestrator remind "..." --in 2h` / `--when pane-idle:<pane>` |
| compaction | `close_pane` | `iterm-orchestrator close <pane>` |
| recovery | `recover` | `iterm-orchestrator recover docker\|iterm\|mac --yes` |
| memory | `read_memory`, `write_memory` | `$EDITOR ~/.iterm-orchestrator/memory.md` |

Pane references: id prefix, 1-based index from `list_panes`, or a name fragment.

## Rules

- The user takes precedence. `send_to_pane` refuses a busy pane or one the user touched in the
  last two minutes. Do not pass `force` unless the user asked for that specific send.
- `recover iterm` and `recover mac` close every pane. Only with `yes` after the user asked.
- Record what you did on the session (`set_session_action`) so the next run does not repeat it.

## The orchestrator agent

`iterm-orchestrator agent` opens the orchestrator's own Claude Code session (cwd `~/.iterm-orchestrator`, standing
instructions in `~/.iterm-orchestrator/CLAUDE.md`, persistent session id in `~/.iterm-orchestrator/agent/`). The daemon runs
`iterm-orchestrator agent --once` on a schedule (`agent.every_mins`) with `~/.iterm-orchestrator/prompts/scheduled_review.md`.
Actions in `~/.iterm-orchestrator/actions/*.toml` with `mode = "agent"` hand their decision to it.
