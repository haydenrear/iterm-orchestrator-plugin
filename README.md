# orc-plugin

skill-manager plugin for the [iTerm orchestrator](https://github.com/haydenrear/iterm-orchestrator).
Installing it:

1. clones and `cargo build --release`s `iterm-orchestrator`, installs `orc` into the
   skill-manager bin dir and materialises `~/.orc` (`skill-scripts/install-orc.sh`;
   `ORC_SOURCE=/path/to/checkout` builds from a local tree),
2. installs the `orc-contact` skill (reference),
3. registers hooks in every Claude Code session: `SessionStart` runs `orc ensure` so the
   daemon is always up, and every event is relayed with `orc hook claude`,
4. exposes the `orc` MCP server and the `/orc` command.

```sh
skill-manager install github:haydenrear/orc-plugin
orc install --load          # launchd agent so the daemon also starts at login
orc agent                   # talk to the orchestrator
```

Schedule: the daemon runs the orchestrator agent every `agent.every_mins` (default 30) with
`~/.orc/prompts/scheduled_review.md`. launchd keeps the daemon alive across crashes and
reboots; the SessionStart hook covers the case where launchd was never loaded.

Layout of `~/.orc` is documented in `iterm-orchestrator/src/config.rs`.
