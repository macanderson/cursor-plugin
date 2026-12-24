---
name: oxagen-enroll
description: "Install the oxagen CLI, sign in, enroll Cursor on this machine with Oxagen, and check that Oxagen's tools and steering answer."
---

# Enroll Cursor with Oxagen

Set up Oxagen on this machine for Cursor. Follow the `oxagen-setup` skill step by step, with `cursor` as the harness. Stop at the first failure, explain it in plain words, and give its fix from the skill's table. `oxagen agent status` exits 1 when Cursor is not enrolled yet, which is what step 5 is for. Read that exit code as the state before enrollment.

If the person has a one-time enrollment token from the app's **Agents** page (it starts with `oxe_1time_`), do not take it here. A token on a command line is in that process's `argv`, which every local user can read with `ps`, and in the shell's history; and to put it there you would first have had to read it in the chat, where the transcript keeps it and, once enrolled, Oxagen's collector records it. The token is single-use and expires in 30 minutes, which bounds the damage rather than removing it.

So when the person has a token, the first answer is that they do not need it. Enrollment needs no token when the person can sign in: steps 1 to 7 below enroll Cursor without one, and nothing in that path puts a credential on a command line. Tell them to leave the token unspent and revoke it on the **Agents** page.

A token is for the machine that cannot sign in — no browser, no API key. It still cannot be made safe on a command line: a shell expands the value before it runs the program, so the token sits in that process's `argv` for as long as the command takes, whoever typed it. What is left is to bound it. If the token is the only way in, tell the person to do all of this in their own terminal, not here:

1. Keep it out of the shell's history. In `bash` and `zsh`, a leading space does that when `HISTCONTROL`/`setopt histignorespace` is on; `unset HISTFILE` for the rest of the session is the version that needs no setting.
2. Run `oxagen agent enroll --harness cursor --token <the token from the Agents page>` with that leading space.
3. Revoke the token on the **Agents** page as soon as the command returns, whether it worked or not. It is single-use and expires in 30 minutes, and revoking closes the rest of that window.

Then run step 6 to confirm what it did. If the person pastes a token into the chat anyway, say it is now in the transcript, tell them to revoke it on the **Agents** page and take a new one, and still have them run the command themselves.

1. Check for the CLI with `oxagen --version`, and for Node.js with `node --version`. Ask before you run `npm install -g @oxagen/cli`.
2. Check the sign-in with `oxagen workspace list --json`, which asks Oxagen's server. Run `oxagen login --browser` only if nobody is signed in or the sign-in has ended. It opens a browser, so tell the person to finish there.
3. Run `oxagen workspace current --json` and show the active organization and workspace. Ask whether it is the right one. Switch with `oxagen workspace use <org/workspace>` if not.
4. Say what this check can change before you run it, and wait for a yes: on a machine enrolled before Cursor got an MCP entry, `oxagen agent status` writes the missing `oxagen` entry into Cursor's `mcp.json`. It is the one check here that can touch the config, so the person hears about it first rather than after. Then run `oxagen agent status --json`. If Cursor is already enrolled and healthy in that workspace, say so and skip to step 6, and say whether the entry was written. If it is enrolled in another workspace, tell the person both names and ask which one it should report to before you change anything.
5. Tell the person what enrollment adds: a device key, a host credential, a collector service that records Cursor's runs, hooks in Cursor's `hooks.json`, and the `oxagen` server in Cursor's `mcp.json`. Wait for a yes. Then run `oxagen workspace current --json` once more and compare it with the workspace the person confirmed in step 3. The active workspace is shared, so `oxagen workspace use` in another terminal or another setup flow can move it between the confirmation and the enrollment. The enroll command below names the workspace itself, but it takes the organization from whatever is active then, so a move could attach Cursor's runs and steering to the wrong place. If it changed, stop, say both names, and confirm again. Only then run `oxagen agent register-machine --harness cursor --workspace-slug <workspace> --enroll`. `<workspace>` is the part after the slash in the `workspace` the person confirmed, such as `payments` in `acme/payments`. The CLI refuses the command without it. The command mints the enrollment token and spends it on this machine, so no token reaches your reply. Never pass a token from here: a token goes in the person's own terminal, as the note above says.
   - An organization Owner, or an Admin or a Member of that workspace, can run it with their own sign-in. The command's `--help` may say "Owner only". That line is out of date, so don't stop a Member there.
   - If the person uses other harnesses on this machine, offer to run the same command once for each. `oxagen agent detect` lists them. An organization Owner or the workspace's Admin can run `oxagen agent enroll --all` once instead, but Oxagen refuses it to a Member. Before you run either, tell the person that enrollment writes hooks for each harness and the config file the skill's harness table names.
   - If Oxagen answers `Forbidden` or `IAM denied`, find the message in the skill's Fixes table. Never ask an Owner or an Admin to send a token.
6. Run `oxagen agent status --json` again and summarize it: the workspace, the agent, and whether the daemon and hooks are healthy.
7. End with the next step: "Reload the Cursor window. Oxagen's MCP server and hooks load when a session starts. Then run `/oxagen-doctor` to confirm."

If a step needs the person (a browser sign-in, a choice of workspace, consent to install or enroll), ask and wait. Never ask them to paste an API key or a token into the chat, and never put one on a command line you run. Point them to `oxagen login --token` or `oxagen agent enroll --token` in their own terminal instead.
