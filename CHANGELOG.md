# Changelog

All notable changes to the Oxagen plugin for Cursor are documented here.
This project follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [1.0.1] - 2026-12-24

### Fixed
- `/oxagen-enroll` enrolls Cursor with `oxagen agent register-machine --harness cursor --workspace-slug <workspace> --enroll`. It ran `oxagen agent enroll --harness cursor`, which Oxagen refuses to a workspace Member. An organization Owner, or an Admin or a Member of the workspace, can run the new command with their own `oxagen login`.
- The `oxagen-setup` skill names the workspace when it enrolls. The CLI refuses `register-machine` without one, so the skill's step 5 failed for everyone. Its Fixes table gains three refusals with the text the CLI prints.
- `README.md` and `CONTRIBUTING.md` name the new command, and link the Claude Code plugin at its new home, `oxageninc/claude-code-plugin`. Both drop the note that the copy script waits on that repository's pull request #8, which merged on 2026-12-16.

### Changed
- `skills/` and `hooks/session-start` are copied again from the Claude Code plugin 1.7.2.

## [1.0.0] - 2026-12-14

1.0 rebuilds the plugin for Oxagen as it is today: agent governance, steering, work and cloud sandboxes. It replaces the plugin for Oxagen's earlier knowledge-graph product.

### Added
- `.cursor-plugin/plugin.json`, the manifest Cursor reads, pointing at oxagen.sh and this repository.
- The `oxagen`, `oxagen-setup`, `steering-records` and `sandbox-templates` skills, copied from the Oxagen plugin for Claude Code by its `scripts/sync-cursor-plugin.sh`.
- `/oxagen-enroll`, which installs the `oxagen` CLI, signs in and enrolls Cursor with `oxagen agent enroll --harness cursor`, and `/oxagen-doctor`, which checks each part and says how to fix it.
- A sessionStart hook, also copied from the Claude Code plugin. When Cursor on this machine is not enrolled, it tells the agent to offer setup. Once Cursor is enrolled, it prints nothing. It reads every folder Cursor's `mcp.json` can live in, because the one the CLI resolved at enroll time is not always the one a later session resolves.
- `hooks/cursor-session-start`, which `hooks.json` names with no argument. It tells the check which harness it is in, rather than leaving it to a guess that keys on a variable Cursor may not set, and names any 0.x rule file still sitting in the project. It names them whether or not the machine is enrolled: enrollment is per machine and the 0.x rule files are per project, so the person with stale rules in five repositories is exactly the one an enrolled-machine check would never reach. It finds the project from Cursor's own variables, or by walking up from the working folder when it sets neither. `hooks/cursor-session-start.cmd` runs the same entry point on Windows, through Git Bash, so the two platforms ship one hook.
- `.github/workflows/validate.yml`, which runs `scripts/validate-template.mjs` on every pull request. That validator is this repository's only test, and nothing ran it, so a renamed skill folder or a typo in the manifest landed green. One runner minute a pull request.

### Changed
- `/oxagen-enroll` never takes a one-time enrollment token. A token on a command line is in that process's `argv`, readable by any local user through `ps`, and it had to be pasted into the chat to get there, where the transcript keeps it. The command now tells the person that a signed-in enrollment needs no token at all, to leave the token unspent and revoke it, and — for the machine that cannot sign in — to run the enroll command in their own terminal with the token kept out of shell history and revoked as soon as it returns. A shell expands the value before the program runs, so `argv` cannot be made safe; what is left is to bound the window. That is what the file already said about `oxagen login --token`.
- `/oxagen-doctor` says which step can change the machine. Step 3's `oxagen agent status` writes a missing MCP entry; the rest only read. It asks for the reload whenever that write happens, not only after a new enrollment, because the entry reaches no session that is already open. Its CLI check runs `oxagen --version` rather than `command -v`, which PowerShell does not have and which reported a missing CLI on Windows machines that had one. Its log step reports a summary instead of quoting a raw line, so a token or a name in a log line does not land in the transcript.
- `/oxagen-enroll` discloses before it runs the status check that the check can write Cursor's `mcp.json`, and re-reads the active workspace right before enrolling. The active workspace is shared, so another terminal running `oxagen workspace use` between the confirmation and the enrollment would otherwise attach Cursor to the wrong one.

### Removed
- `.cursor/mcp.json` and its `mcp.oxagen.ai` server. Enrollment writes Oxagen's MCP server into `mcp.json` in Cursor's config folder — `$CURSOR_CONFIG_DIR`, else `$XDG_CONFIG_HOME/cursor` on Linux, else `~/.cursor` — and steering only answers through that entry. The `OXAGEN_MCP_TOKEN` variable is no longer read.
- The `using-oxagen`, `oxagen-tool-reference`, `oxagen-dogfooding` and `oxagen-commands` rules, and the hook that loaded them. The tools they called no longer exist.
- `scripts/install.sh`, the root `plugin.json`, the design doc, and the two starter plugins from Cursor's plugin template.

## [0.21.8] - 2026-05-20

### Added
- Initial release for Oxagen's earlier knowledge-graph product: an MCP server at `mcp.oxagen.ai`, four `.cursor/rules/` files, a sessionStart hook, and `scripts/install.sh`.
