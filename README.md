# Oxagen plugin for Cursor

Set up [Oxagen](https://oxagen.sh) from Cursor, then work with it in the agent chat: read and propose steering records, pick up work items, build cloud sandbox environments, and talk to stella, Oxagen's in-app agent.

- **Docs:** <https://docs.oxagen.sh/docs/getting-started>
- **App:** <https://app.oxagen.sh>
- **Issues:** <https://github.com/macanderson/cursor-plugin/issues>

## Install

The plugin is not in Cursor's public marketplace yet. Install it from a team marketplace or as a local plugin:

- **From a team marketplace.** A Cursor admin opens **Dashboard → Plugins & MCPs**, chooses **New marketplace**, then **Import from a repository**, and pastes `https://github.com/macanderson/cursor-plugin`. Members then install Oxagen from **Customize**.
- **As a local plugin.** Clone this repository into Cursor's local plugin folder, then run **Developer: Reload Window**. On Enterprise plans, an admin must turn on **Allow local plugin imports** first.

  ```bash
  git clone https://github.com/macanderson/cursor-plugin ~/.cursor/plugins/local/oxagen
  ```

Then, in the agent chat, run:

```text
/oxagen-enroll
```

`/oxagen-enroll` installs the `oxagen` CLI if it is missing (it asks first), has you sign in, and enrolls Cursor on this machine with `oxagen agent enroll --harness cursor`. Reload the window afterwards. Cursor's MCP settings then list `oxagen`, and `/oxagen-doctor` checks that steering answers.

## How it fits with enrollment

Enrollment, not this plugin, connects Cursor to Oxagen. `oxagen agent enroll --harness cursor` writes Oxagen's MCP server into Cursor's `mcp.json` and the hooks that record each run and load the workspace's steering into its `hooks.json`. That folder is `~/.cursor` unless `CURSOR_CONFIG_DIR` names another, or `XDG_CONFIG_HOME` is set on Linux, where it is `$XDG_CONFIG_HOME/cursor`. The setup check reads every one of them, because the folder the CLI resolved at enroll time is not always the one a session resolves later. Enrollment owns them because:

- **Steering answers only through the enrolled server.** The hosted server at `mcp.oxagen.sh` serves Oxagen's other tools, but its steering calls refuse with `no_wrapped_run`.
- **Enrollment wraps every harness the same way.** Claude Code, Codex, Cursor and Stella all get the same server and hooks, and `oxagen agent status` checks them.
- **A second server would only get in the way.** If the plugin shipped a server too, you would get two `oxagen` servers with the same tools, and the agent could call the one that serves no steering.

So the plugin ships no MCP server and no recording hooks. It ships skills that teach Cursor's agent how Oxagen works, two commands, and one session start check. On a machine where Cursor is not enrolled yet, that check tells the agent to offer setup. Once Cursor is enrolled, it prints nothing.

## Commands

| Command | What it does |
|---|---|
| `/oxagen-enroll` | Installs the CLI, signs in, picks the workspace, enrolls Cursor on this machine, and checks the result |
| `/oxagen-doctor` | Checks the CLI, the sign-in, the enrollment, the MCP server and steering, and says how to fix each failure |

For everything else, ask in words, such as "which steering records apply to this repository?" The skills and Oxagen's tools do the work. If your Cursor version doesn't list plugin commands, ask the agent to set up Oxagen in words: the `oxagen-setup` skill is a skill, not a command, and the agent reaches for it on its own.

## Skills

| Skill | Loads when |
|---|---|
| `oxagen` | Oxagen, stella, steering, work items or sandboxes come up, or Oxagen's tools are in the session |
| `oxagen-setup` | You set up Oxagen, or its tools are missing or failing |
| `steering-records` | You draft, edit or review a steering record, or `oxagen check` fails |
| `sandbox-templates` | You build or fix a cloud environment's template |

The skills under `skills/` and `hooks/session-start` are copied from the [Oxagen plugin for Claude Code](https://github.com/macanderson/claude-code-plugin) by its `scripts/sync-cursor-plugin.sh`, which arrives with that repository's pull request #8: until #8 merges, the script exists only on that branch.  The `oxagen` skill also lists Claude Code's `/oxagen:` commands, under a heading that says they are for Claude Code. Cursor doesn't have them.

## Layout

```text
.cursor-plugin/
  plugin.json         the plugin manifest
  marketplace.json    the marketplace listing, with this one plugin
commands/             /oxagen-enroll and /oxagen-doctor
skills/               the skills above, copied from claude-code-plugin
hooks/
  hooks.json          registers the sessionStart check
  cursor-session-start      names cursor as the harness, and notes 0.x leftovers
  cursor-session-start.cmd  the same on Windows, through Git Bash. With no bash
                            on PATH it says so on stderr and the session loses
                            the hint, nothing else
  session-start       prints a setup hint when Cursor is not enrolled, copied from claude-code-plugin
scripts/
  validate-template.mjs  Cursor's plugin template validator
```

## Upgrading from 0.x

1.0 replaces the plugin for Oxagen's earlier knowledge-graph product. That product's `mcp.oxagen.ai` server, the `OXAGEN_MCP_TOKEN` variable, the `.cursor/rules/` files, and `scripts/install.sh` are gone. The setup check also names any 0.x rule file it still finds in the project, so a marketplace install that never showed you this page still tells you.

The old installer copied files into each project instead of installing a plugin. In each project where you ran it:

1. Delete `.cursor/rules/using-oxagen.mdc`, `.cursor/rules/oxagen-tool-reference.mdc`, `.cursor/rules/oxagen-dogfooding.mdc`, `.cursor/rules/oxagen-commands.mdc` and `.cursor/hooks/session-start`.
2. Remove the `oxagen` server from the project's `.cursor/mcp.json`, and the session-start entry from its `.cursor/hooks.json`. Delete each file outright if the installer created it and the `oxagen` entry was the only one in it. If the installer replaced a file you had, your version is beside it as `mcp.json.bak.<date>_<time>` or `hooks.json.bak.<date>_<time>`.
3. Unset `OXAGEN_MCP_TOKEN` and remove its export from your shell profile.

Then install the new plugin (see [Install](#install)) and run `/oxagen-enroll`.

## License

[MIT](./LICENSE) · © 2026 Oxagen, Inc.
