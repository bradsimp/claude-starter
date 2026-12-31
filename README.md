# Claude Starter

An Obsidian vault, a set of rules and some slash commands for Claude Code on Windows.

## Before you start

Install Claude Code and sign in. In PowerShell:

```powershell
irm https://claude.ai/install.ps1 | iex
```

You also need Git: https://git-scm.com/downloads/win

## Set up

1. Open a new PowerShell window and download this repo. A browser window may ask you to sign in to GitHub.

   ```powershell
   cd $HOME
   git clone https://github.com/bradsimp/claude-starter.git
   cd claude-starter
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

## What goes where

| Folder | What it is |
|---|---|
| `~\Vault` | Your notes. Claude reads and writes here |
| `~\.claude\CLAUDE.md` | Your rules. Claude reads this every session |
| `~\.claude\commands` | Slash commands |
| `~\memory` | How you like to work, and decisions you've made |
| `~\notes` | One file per project |

Your notes live outside this repo, so they are never uploaded to it. The installer never replaces a file you already have.

## Commands

| Command | What it does |
|---|---|
| `/setup-me` | Interviews you and fills in your rules |
| `/new-project` | Starts a project and its notes file |
| `/explain` | Explains a project in plain words, without changing it |
| `/dashboard` | Plans and builds a dashboard |
| `/review` | Checks recent changes for problems |
| `/commit` | Saves your changes to git with a clear message |
| `/update-notes` | Logs what changed in the project's notes |
| `/standup` | Sums up the last 24 hours |
