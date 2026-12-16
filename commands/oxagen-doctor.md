---
name: oxagen-doctor
description: "Check why Oxagen's tools or steering are missing or failing in this Cursor session, and say how to fix each problem."
---

# Check Oxagen in Cursor

Find out whether Oxagen wraps this Cursor session, and if it does not, why. Run every check, then report one line per check (pass or fail) and the fix for each failure, using the table in the `oxagen-setup` skill.

1. **CLI.** Run `oxagen --version`. Ask for the version rather than the path: `command -v` is a shell builtin that PowerShell does not have, and on a Cursor that runs this check through PowerShell it fails before the version is ever read, which reports a missing CLI on a machine that has one. A version number passes. "Command not found", PowerShell's `CommandNotFoundException`, or any other refusal to start the program is the CLI missing or off `PATH`.
2. **Sign-in and workspace.** Run `oxagen workspace list --json`, which fails when the sign-in is missing or has ended. Then run `oxagen workspace current --json` for the active workspace.
3. **Enrollment.** Run `oxagen agent status --json`. Check that Cursor is enrolled, and check the daemon, the hooks and the spool. It exits 1 when Cursor is not enrolled. This is the one step that can change the machine: on a machine enrolled before Cursor got an MCP entry, a status run writes the missing `oxagen` entry into Cursor's `mcp.json`. Say so when it does, so the person knows their config was touched by a check, and tell them to reload the window, because the entry it wrote reaches no session that is already open.
4. **MCP server.** Is a tool named `search_steering` from the `oxagen` server in this session? If not, the session started before enrollment, or the entry is missing from Cursor's `mcp.json`. Cursor's MCP settings list the servers.
5. **Steering.** Call `search_steering` with `limit: 1`. A hit, or an empty list, passes. `no_wrapped_run` means the session reaches Oxagen without the enrolled entry.
6. **Published version.** Call `get_steering_sync_state` and report the workspace's steering version and when its newest record was published.
7. **Logs.** If anything failed and the cause is unclear, run `oxagen logs -n 30 --category error`, read the lines yourself, and report what they say in your own words: the error, the component and the time. Do not copy a log line into the reply. A log line can carry a token, a key, a file path with someone's name in it, or a request body, and your reply goes into the chat transcript and into the run Oxagen records. When a detail only makes sense verbatim, quote the shortest fragment that carries it and replace every credential and personal detail with `<redacted>` first.

Every step but step 3 only reads. Step 3 repairs a missing MCP entry, and nothing here changes anything else. If Cursor is not enrolled, tell the person to run `/oxagen-enroll`. Tell them to reload the Cursor window in both cases that leave this session without the server: the enrollment is new since this session started, or step 3 wrote the missing MCP entry. A repair writes `mcp.json`, and Cursor reads that file when a session starts, so the tools stay missing in this one until the window reloads.
