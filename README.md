# Claude Starter

An Obsidian vault, a set of rules and some slash commands for Claude Code on Windows.

## Before you start

Install Claude Code and sign in. In PowerShell:

```powershell
irm https://claude.ai/install.ps1 | iex
```

You also need Git: https://git-scm.com/downloads/win

## Set up

1. Open a new PowerShell window and download this repo.

   ```powershell
   cd $HOME
   irm https://github.com/bradsimp/claude-starter/archive/refs/heads/main.zip -OutFile claude-starter.zip
   Expand-Archive claude-starter.zip -DestinationPath . -Force
   cd claude-starter-main
   ```

2. Run the installer.

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\setup.ps1
   ```

3. Open Obsidian, choose **Open folder as vault**, and pick the `Vault` folder inside your user folder.

4. Start Claude, then type `/setup-me`. It asks a few questions and fills in your rules.

   ```powershell
   claude
   ```

5. Type `/setup-dashboard`. Pick Aden (the full command center) or Home base (simple lists). It goes on your own Claude account, where only you can see it, and you get a link that also works on your phone.

Already set up? Run steps 1 and 2 again to get anything new, then start `claude` and type `/setup-dashboard`.

## What goes where

| Folder | What it is |
|---|---|
| `~\Vault` | Your notes. Claude reads and writes here |
| `~\.claude\CLAUDE.md` | Your rules. Claude reads this every session |
| `~\.claude\commands` | Slash commands |
| `~\memory` | How you like to work, and decisions you've made |
| `~\notes` | One file per project |
| `~\dashboard` | The two dashboard pages |

Your notes live outside this repo, so they are never uploaded to it. The installer never replaces a file you already have.

## Commands

| Command | What it does |
|---|---|
| `/setup-me` | Interviews you and fills in your rules |
| `/setup-dashboard` | Puts your dashboard online, private to you |
| `/run-list` | Works through the jobs on your dashboard |
| `/absorb` | Learns from links and files you leave on your dashboard |
| `/new-project` | Starts a project and its notes file |
| `/explain` | Explains a project in plain words, without changing it |
| `/dashboard` | Plans and builds a new dashboard for a project |
| `/review` | Checks recent changes for problems |
| `/commit` | Saves your changes to git with a clear message |
| `/update-notes` | Logs what changed in the project's notes |
| `/standup` | Sums up the last 24 hours |
