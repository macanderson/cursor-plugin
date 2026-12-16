---
name: oxagen-enroll
description: "Install the oxagen CLI, sign in, enroll Cursor on this machine with Oxagen, and check that Oxagen's tools and steering answer."
---

# Enroll Cursor with Oxagen

Set up Oxagen on this machine for Cursor. Follow the `oxagen-setup` skill step by step, with `cursor` as the harness. Stop at the first failure, explain it in plain words, and give its fix from the skill's table. `oxagen agent status` exits 1 when Cursor is not enrolled yet, which is what step 5 is for. Read that exit code as the state before enrollment.

If the person has a one-time enrollment token from the app's **Agents** page (it starts with `oxe_1time_`), do not take it here. A token on a command line is in that process's `argv`, which every local user can read with `ps`, and in the shell's history; and to put it there you would first have had to read it in the chat, where the transcript keeps it and, once enrolled, Oxagen's collector records it. The token is single-use and expires in 30 minutes, which bounds the damage rather than removing it.

So when the person has a token, tell them to run this in their own terminal and come back:

```text
oxagen agent enroll --harness cursor --token <the token from the Agents page>
```

The token names its own organization, workspace and agent, so it needs no sign-in: they can skip to that one command. Then run step 6 to confirm what it did. If the person pastes a token into the chat anyway, say it is now in the transcript, tell them to revoke it on the **Agents** page and take a new one, and still have them run the command themselves.

1. Check for the CLI with `oxagen --version`, and for Node.js with `node --version`. Ask before you run `npm install -g @oxagen/cli`.
2. Check the sign-in with `oxagen workspace list --json`, which asks Oxagen's server. Run `oxagen login --browser` only if nobody is signed in or the sign-in has ended. It opens a browser, so tell the person to finish there.
3. Run `oxagen workspace current --json` and show the active organization and workspace. Ask whether it is the right one. Switch with `oxagen workspace use <org/workspace>` if not.
4. Run `oxagen agent status --json`. If Cursor is already enrolled and healthy in that workspace, say so and skip to step 6. If it is enrolled in another workspace, tell the person both names and ask which one it should report to before you change anything.
5. Tell the person what enrollment adds: a device key, a host credential, a collector service that records Cursor's runs, hooks in Cursor's `hooks.json`, and the `oxagen` server in Cursor's `mcp.json`. Wait for a yes. Then run `oxagen agent enroll --harness cursor`. Never pass `--token` from here: a token goes in the person's own terminal, as the note above says. If the person also uses Claude Code, Codex or Stella on this machine, offer `--all` instead. The CLI refuses `--all` with a one-time token.
6. Run `oxagen agent status --json` again and summarize it: the workspace, the agent, and whether the daemon and hooks are healthy.
7. End with the next step: "Reload the Cursor window. Oxagen's MCP server and hooks load when a session starts. Then run `/oxagen-doctor` to confirm."

If a step needs the person (a browser sign-in, a choice of workspace, consent to install or enroll), ask and wait. Never ask them to paste an API key or a token into the chat, and never put one on a command line you run. Point them to `oxagen login --token` or `oxagen agent enroll --token` in their own terminal instead.
