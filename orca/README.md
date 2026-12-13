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
