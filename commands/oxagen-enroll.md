---
name: oxagen-enroll
description: "Install the oxagen CLI, sign in, enroll Cursor on this machine with Oxagen, and check that Oxagen's tools and steering answer."
---

# Enroll Cursor with Oxagen

Set up Oxagen on this machine for Cursor. Follow the `oxagen-setup` skill step by step, with `cursor` as the harness. Stop at the first failure, explain it in plain words, and give its fix from the skill's table. `oxagen agent status` exits 1 when Cursor is not enrolled yet. That is expected before step 5, not a failure.

If the person has a one-time enrollment token from the app's **Agents** page (it starts with `oxe_1time_`), skip steps 2 and 3. The token names its own organization, workspace and agent, and needs no sign-in. Never repeat it in your reply.

1. Check for the CLI with `oxagen --version`, and for Node.js with `node --version`. Ask before you run `npm install -g @oxagen/cli`.
2. Check the sign-in with `oxagen workspace list --json`, which asks Oxagen's server. Run `oxagen login --browser` only if nobody is signed in or the sign-in has ended. It opens a browser, so tell the person to finish there.
3. Run `oxagen workspace current --json` and show the active organization and workspace. Ask whether it is the right one. Switch with `oxagen workspace use <org/workspace>` if not.
4. Run `oxagen agent status --json`. If Cursor is already enrolled and healthy in that workspace, say so and skip to step 6. If it is enrolled in another workspace, tell the person both names and ask which one it should report to before you change anything.
5. Tell the person what enrollment adds: a device key, a collector service that records Cursor's runs, hooks in Cursor's `hooks.json`, and the `oxagen` server in Cursor's `mcp.json`. Wait for a yes. Then run `oxagen agent enroll --harness cursor`, adding `--token` when the person has a one-time token. If the person also uses Claude Code, Codex or Stella on this machine and has no token, offer `--all` instead. The CLI refuses `--all` with a one-time token.
6. Run `oxagen agent status --json` again and summarize it: the workspace, the agent, and whether the daemon and hooks are healthy.
7. End with the next step: "Reload the Cursor window. Oxagen's MCP server and hooks load when a session starts. Then run `/oxagen-doctor` to confirm."

If a step needs the person (a browser sign-in, a choice of workspace, consent to install or enroll), ask and wait. Never ask them to paste an API key or a token into the chat. Point them to `oxagen login --token` in their own terminal instead.
