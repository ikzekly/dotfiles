# Orca

## Local Mac settings

[`settings.json`](settings.json) records the settings to keep across machines.
Orca stores its active profile locally. Apply changes in Settings, then run
`python3 ~/dotfiles/orca/scripts/check-settings.py` to see which values still differ.
The check reads the active profile without changing it. It targets Orca 1.4.306.

| Settings page | Choice |
| --- | --- |
| General → Confirmations | Ask before deleting a workspace. |
| Agents | Use Claude by default and keep each agent's own permissions. Enable status hooks. |
| Agents → Keep computer awake | Choose Agent to prevent idle sleep while an agent works. |
| Agent Session Search | Enable Search inside sessions on Local Mac. Paired clients can receive search results. |
| Orchestration | Auto-close finished workers and let coordinators approve worker permission prompts. The first answer from the user or coordinator wins. |
| Notifications | Notify when an agent finishes or needs input. |
| Workspace Cleanup | Leave automatic deletion of merged workspaces off. |

## Worktree setup

In Orca, open the repository's **Hooks & cleanup** settings. Choose **Local only**,
**Run by default** and **Wait for setup**. For micro-harness, use this Setup command.

```sh
bash "$HOME/dotfiles/orca/scripts/setup-micro-harness.sh" .claude/settings.local.json .codex/config.toml
```

The hook checks Ruby, Minitest and the CLI syntax. It shares the listed files when
present in the main checkout. Both checkouts must ignore them in Git.

Other projects can call the helper with their own paths from a local setup command.
List only files that should be shared. Worktree edits will affect the main checkout.

```sh
bash "$HOME/dotfiles/orca/scripts/link-worktree-config.sh" config/local.yml
```
