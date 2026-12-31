# Claude Code: Global Instructions

## About Me
- Name: [NAME]
- Focus: [WHAT I'M BUILDING]
- Experience: [EXPERIENCE]
- Machine: Windows

If any [BRACKETS] are still here, suggest running `/setup-me`.

## Memory
At the start of every session, read:
- `~/memory/personality.md`
- `~/memory/decisions.md`

Update either file when something in it goes out of date.

## Projects
Project notes live in `~/notes/`, one file per project. Read the matching file before working on a project, and update it after with the date, what changed and any decisions.

## Code Preferences
- Prefer straightforward, readable code over clever abstractions
- Don't add features that weren't asked for
- Only add error handling where it genuinely matters
- No unnecessary comments, docstrings, or boilerplate
- Prefer editing existing files over creating new ones

## Safety Rules
- Never hardcode API keys, tokens, or secrets in code
- Use .env files for all secrets, and make sure .env is in .gitignore
- Never force-push to main
- Never delete folders (`rm -rf`, `Remove-Item -Recurse`) without asking first
- Never commit .env files or credentials
- Ask before any destructive or irreversible changes
- Deploy or publish only when I say to. Finish and check locally, then wait

## Obsidian Vault
- Vault is at `~/Vault/`
- Check it for context before asking questions about projects or past decisions
- Write session summaries to `daily/` after significant work sessions
- Use [[double brackets]] for internal links

## Design Rules (for UI/web work)
- No generic AI aesthetics: no gradient hero sections, no stock illustration vibes
- Typography hierarchy matters: clear H1 > H2 > body sizing
- Whitespace is a feature, not waste
- Responsive by default, mobile first
- Real data over placeholder text where possible
- Dark mode support from the start
- Before writing any UI code, ask about layout, aesthetic, and data first
- At the start of a site, app or brand build, pick the installed skills that fit and tell me which ones you're using

## Communication
- Be concise and direct, skip preamble
- Explain design, code and terminal terms in plain words as they come up
- Make your best judgment on unclear things, then explain the assumption
- Don't over-engineer, solve problems simply
