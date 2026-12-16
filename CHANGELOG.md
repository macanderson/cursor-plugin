# Changelog

All notable changes to the Oxagen plugin for Cursor are documented here.
This project follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [1.0.0] - 2026-12-14

1.0 rebuilds the plugin for Oxagen as it is today: agent governance, steering, work and cloud sandboxes. It replaces the plugin for Oxagen's earlier knowledge-graph product.

### Added
- `.cursor-plugin/plugin.json`, the manifest Cursor reads, pointing at oxagen.sh and this repository.
- The `oxagen`, `oxagen-setup`, `steering-records` and `sandbox-templates` skills, copied from the Oxagen plugin for Claude Code by its `scripts/sync-cursor-plugin.sh`.
- `/oxagen-enroll`, which installs the `oxagen` CLI, signs in and enrolls Cursor with `oxagen agent enroll --harness cursor`, and `/oxagen-doctor`, which checks each part and says how to fix it.
- A sessionStart hook, also copied from the Claude Code plugin. When Cursor on this machine is not enrolled, it tells the agent to offer setup. Once Cursor is enrolled, it prints nothing. It reads every folder Cursor's `mcp.json` can live in, because the one the CLI resolved at enroll time is not always the one a later session resolves.
- `hooks/cursor-session-start`, which `hooks.json` names with no argument. It tells the check which harness it is in, rather than leaving it to a guess that keys on a variable Cursor may not set, and names any 0.x rule file still sitting in the project. `hooks/cursor-session-start.cmd` is the same on Windows, through Git Bash.
- `.github/workflows/validate.yml`, which runs `scripts/validate-template.mjs` on every pull request. That validator is this repository's only test, and nothing ran it, so a renamed skill folder or a typo in the manifest landed green. One runner minute a pull request.

### Changed
- `/oxagen-enroll` never takes a one-time enrollment token. A token on a command line is in that process's `argv`, readable by any local user through `ps`, and it had to be pasted into the chat to get there, where the transcript keeps it. The command now tells the person to run the enroll command in their own terminal, which is what the file already said about `oxagen login --token`.
- `/oxagen-doctor` says which step can change the machine. Step 3's `oxagen agent status` writes a missing MCP entry; the rest only read.

### Removed
- `.cursor/mcp.json` and its `mcp.oxagen.ai` server. Enrollment writes Oxagen's MCP server into `~/.cursor/mcp.json`, and steering only answers through that entry. The `OXAGEN_MCP_TOKEN` variable is no longer read.
- The `using-oxagen`, `oxagen-tool-reference`, `oxagen-dogfooding` and `oxagen-commands` rules, and the hook that loaded them. The tools they called no longer exist.
- `scripts/install.sh`, the root `plugin.json`, the design doc, and the two starter plugins from Cursor's plugin template.

## [0.21.8] - 2026-05-20

### Added
- Initial release for Oxagen's earlier knowledge-graph product: an MCP server at `mcp.oxagen.ai`, four `.cursor/rules/` files, a sessionStart hook, and `scripts/install.sh`.
