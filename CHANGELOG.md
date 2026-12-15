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
- A sessionStart hook, also copied from the Claude Code plugin. When Cursor on this machine is not enrolled, it tells the agent to offer setup. Once Cursor is enrolled, it prints nothing.

### Removed
- `.cursor/mcp.json` and its `mcp.oxagen.ai` server. Enrollment writes Oxagen's MCP server into `~/.cursor/mcp.json`, and steering only answers through that entry. The `OXAGEN_MCP_TOKEN` variable is no longer read.
- The `using-oxagen`, `oxagen-tool-reference`, `oxagen-dogfooding` and `oxagen-commands` rules, and the hook that loaded them. The tools they called no longer exist.
- `scripts/install.sh`, the root `plugin.json`, the design doc, and the two starter plugins from Cursor's plugin template.

## [0.21.8] - 2026-05-20

### Added
- Initial release for Oxagen's earlier knowledge-graph product: an MCP server at `mcp.oxagen.ai`, four `.cursor/rules/` files, a sessionStart hook, and `scripts/install.sh`.
