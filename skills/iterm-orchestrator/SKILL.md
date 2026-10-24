---
name: iterm-orchestrator
description: Use when the user asks about other terminals, agent sessions, projects or worktrees on this Mac; wants a synopsis, a session reopened or closed, self-improvement findings collected, a PR or issue followed up, an agent spawned in a worktree, a reminder left, or Docker, iTerm2 or the machine recovered.
skill-imports: []
---

# iterm-orchestrator

The last lever over every agent session on this Mac. A daemon (home `~/.iterm-orchestrator`)
keeps the facts: every iTerm2 pane, a state machine per session, sessions linked to projects
deduped by GitHub repository (worktrees and clones subsumed), every transcript per project, the
agenda. An always-on agent runs one session every 3 hours and one at 21:00 (Remote Control: continue it from the Claude app) to make sure nothing is forgotten:
sessions lost to a restart, closure decisions, self-improvement harvests, PRs without review,
issues not opened, dangling dependencies. From any Claude Code session the `iterm-orchestrator`
MCP server gives you the same tools; from a shell, the `iterm-orchestrator` CLI.

## Tools (MCP) and the CLI equivalent

| Need | MCP tool | CLI |
|---|---|---|
| what needs attention | `agenda` | `iterm-orchestrator agenda` |
| what is happening | `list_panes`, `list_sessions`, `read_transcript` | `iterm-orchestrator synopsis` / `status` |
| projects | `list_projects`, `get_project`, `register_project` | `iterm-orchestrator projects`, `project add <path>` |
| a project's history | `project_transcripts`, `search_project` | (agent) |
| PRs and issues | `list_prs`, `get_pr`, `list_issues`, `open_issue` (deduped by title) | `gh` |
| resume after a restart | `reopen_session` | `iterm-orchestrator reopen <session>` / `--restarted` |
| close a session (user's decision) | `decide_session` | `iterm-orchestrator decide <session> close\|close_skip\|keep` |
| ask a session, in a fork | `query_session` | (agent) |
| record a harvest | `record_harvest` | (agent) |
| start an agent in a worktree | `spawn_agent` | (agent) |
| type into a pane | `send_to_pane`, `nudge` | `iterm-orchestrator send`, `nudge` |
| track a new session action | `register_action` | add `~/.iterm-orchestrator/actions/<name>.toml` |
| reach the user | `notify`, `send_report` | `iterm-orchestrator notify` |
| reminder | `remind` | `iterm-orchestrator remind "..." --in 2h` |
| recovery | `recover` | `iterm-orchestrator recover docker\|iterm\|mac --yes` |
| run a schedule now | | `iterm-orchestrator run check\|daily`, `attach`, `doctor`, `disk` |

## Rules

- The user takes precedence: `send_to_pane` and `nudge` refuse a busy pane or one the user
  touched in the last two minutes. No `force` unless the user asked for that send.
- Never close a session for the user: `decide_session` records *their* answer.
- `recover iterm` / `recover mac` close every pane: only with `yes` after the user asked.
- Self-improvement is per project: dedupe findings and issues by project; record harvests so a
  session is never asked twice.

## The always-on agent

`iterm-orchestrator agent` opens it interactively (cwd `~/.iterm-orchestrator`, instructions in
`CLAUDE.md`). The daemon runs it on the `[[schedule]]` entries in `config.toml`: every 3 hours
(`prompts/periodic_check.md`, including a disk review) and daily at 21:00
(`prompts/daily_rundown.md`: per-project reviews, the wiki, the rundown). Each run is a Remote
Control session you can continue from the Claude app; `iterm-orchestrator attach` takes it over. Its long-term memory is the git repository
`~/.iterm-orchestrator/self-improvement/` (cross-project wiki, per-project findings, daily rundowns).
