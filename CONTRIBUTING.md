# Contributing

This repository is the Oxagen plugin for Cursor. Changes here ship to everyone who installs it.

## Where each file comes from

| Path | Source |
|---|---|
| `skills/` | Copied from [oxageninc/claude-code-plugin](https://github.com/oxageninc/claude-code-plugin). Do not edit it here |
| `hooks/session-start` | Copied from claude-code-plugin. Do not edit it here |
| `.cursor-plugin/`, `hooks/hooks.json`, `hooks/cursor-session-start*`, `commands/` | This repository |
| `scripts/validate-template.mjs` | Cursor's plugin template, [cursor/plugin-template](https://github.com/cursor/plugin-template), unchanged |

To change a skill or the hook, change it in claude-code-plugin and merge it there. Then copy it here from a checkout of claude-code-plugin:

```bash
/path/to/claude-code-plugin/scripts/sync-cursor-plugin.sh "$(pwd)"
```

Open a pull request with the result, and name the claude-code-plugin commit the script prints. `--check` compares the copies without changing anything.

**The script replaces `skills/` whole.** It deletes whatever is there and copies claude-code-plugin's `skills/` in its place, so a skill added only here is lost on the next sync with nothing to warn you. A Cursor-only skill needs a home the script does not touch, or it belongs upstream.

## Rules for this plugin

- **Ship no MCP server and no recording or steering hooks.** Enrollment writes both into Cursor's config folder, which it resolves rather than assuming — `$CURSOR_CONFIG_DIR`, else `$XDG_CONFIG_HOME/cursor` on Linux, else `~/.cursor`. The `oxagen-setup` skill's harness table holds the resolution. A copy here duplicates the tools and the run records. The sessionStart hook only checks whether Cursor is enrolled, and reads all three folders for the reason its own comment gives.
- **Enroll Cursor.** A command that enrolls runs `oxagen agent register-machine --harness cursor --workspace-slug <workspace> --enroll`. A workspace Member can run it. Oxagen refuses a Member's `oxagen agent enroll --harness cursor`.
- **Leave decisions to people.** A command that installs software or changes the machine shows what it will do and waits for a yes.

## Local development

Clone the repository into `~/.cursor/plugins/local/oxagen`, then run **Developer: Reload Window** and check **Customize**. Before you open a pull request, run:

```bash
node scripts/validate-template.mjs
```

## Adding a command

Create `commands/<name>.md` with `name` and `description` in its frontmatter. Start the name with `oxagen-`: Cursor's slash menu doesn't show which plugin a command comes from. Add the command to the table in `README.md` and note it in `CHANGELOG.md`.

## Versions

Follow [SemVer](https://semver.org). Bump `version` in `.cursor-plugin/plugin.json` and add a `CHANGELOG.md` entry in the same pull request.

## Reporting issues

- Bugs and requests: <https://github.com/macanderson/cursor-plugin/issues>
- Security issues: <security@oxagen.sh>. Do not file a public issue for one.
