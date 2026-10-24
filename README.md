# iterm-orchestrator-plugin

skill-manager plugin for the [iTerm orchestrator](https://github.com/haydenrear/iterm-orchestrator).
Installing it:

1. clones and `cargo build --release`s `iterm-orchestrator`, installs `iterm-orchestrator` into the
   skill-manager bin dir and materialises `~/.iterm-orchestrator` (`skill-scripts/install-iterm-orchestrator.sh`;
   `ITERM_ORCHESTRATOR_SOURCE=/path/to/checkout` builds from a local tree),
2. installs the `iterm-orchestrator-contact` skill (reference),
3. registers hooks in every Claude Code session: `SessionStart` runs `iterm-orchestrator ensure` so the
   daemon is always up, and every event is relayed with `iterm-orchestrator hook claude`,
4. exposes the `iterm-orchestrator` MCP server and the `/iterm-orchestrator` command.

```sh
skill-manager install github:haydenrear/iterm-orchestrator-plugin
iterm-orchestrator install --load          # launchd agent so the daemon also starts at login
iterm-orchestrator agent                   # talk to the orchestrator
```

The always-on agent: the daemon runs one session every 3 hours (`prompts/periodic_check.md`: reopen what a
restart took, ask about inactive sessions, harvest self-improvement findings, chase dangling PRs
and issues, review disk) and one at 21:00 (`prompts/daily_rundown.md`: per-project reviews, the
wiki, the rundown). Each is a Remote Control session you can continue from the Claude app. Register projects with `iterm-orchestrator project add <path>`.
launchd keeps the daemon alive across crashes and reboots; the SessionStart hook covers the case
where launchd was never loaded.

Layout of `~/.iterm-orchestrator` is documented in `iterm-orchestrator/src/config.rs`.
