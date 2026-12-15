---
name: oxagen-enroll
description: "Install the oxagen CLI, sign in, enroll Cursor on this machine with Oxagen, and check that Oxagen's tools and steering answer."
---

# Enroll Cursor with Oxagen

Set up Oxagen on this machine for Cursor. Follow the `oxagen-setup` skill step by step, with `cursor` as the harness. Stop at the first failure, explain it in plain words, and give its fix from the skill's table.

1. Check for the CLI with `oxagen --version`, and for Node.js with `node --version`. Ask before you run `npm install -g @oxagen/cli`.
2. Check the sign-in with `oxagen workspace current --json`. Run `oxagen login` only if nobody is signed in. It opens a browser, so tell the person to finish there.
3. Show the active organization and workspace. Ask whether it is the right one. Switch with `oxagen workspace use <org/workspace>` if not.
4. Run `oxagen agent status --json`. If Cursor is already enrolled and healthy, say so and skip to step 6.
5. Run `oxagen agent enroll --harness cursor`. If the person gave a one-time enrollment token from the app's **Agents** page (it starts with `oxe_1time_`), add `--token` with it, and do not repeat the token in your reply. If the person also uses Claude Code, Codex or Stella on this machine, offer `--all` instead.
6. Run `oxagen agent status --json` again and summarize it: the workspace, the agent, and whether the daemon and hooks are healthy.
7. End with the next step: "Reload the Cursor window. Oxagen's MCP server and hooks load when a session starts. Then run `/oxagen-doctor` to confirm."

If a step needs the person (a browser sign-in, a choice of workspace, consent to install), ask and wait. Never ask them to paste an API key or a token into the chat. Point them to `oxagen login --token` in their own terminal instead.
