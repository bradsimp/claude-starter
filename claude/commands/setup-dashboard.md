Put my dashboard on my own Claude account and connect it to Claude Code. The pages are already built. Don't redesign them.

1. Ask me which one I want. They use the same data, so I can switch later:
   - **Aden** (`~/dashboard/aden.html`): the full command center, with a reactor of my projects, a daily brief, jobs, a work log, skills, a chat and an intake.
   - **Home base** (`~/dashboard/index.html`): simple lists and nothing else.
2. Check that you have a tool for publishing artifacts (private pages on claude.ai). If you don't, tell me. Home base also works opened from its file, but it saves only in that browser and you can't update it. Aden needs publishing. Then stop.
3. If `~/.claude/CLAUDE.md` already has a `## Dashboard` section, I already have one. To switch, publish the other file as a new version of the same artifact, so the link and data stay. Don't make a second one.
4. Read the file I picked, tell me what you're about to publish, and wait for my OK.
5. Publish it as a new private artifact, served as `index.html`, titled "Aden" or "Home base". Declare these capabilities for either page:

   ```json
   {"assets": {}, "sample": {"images": true}, "dictation": {}, "tts": {},
    "db": {"rules": [
     {"path": "projects", "read": "owner", "write": "owner"},
     {"path": "jobs", "read": "owner", "write": "owner"},
     {"path": "waiting", "read": "owner", "write": "owner"},
     {"path": "log", "read": "owner", "write": "owner"},
     {"path": "settings", "read": "owner", "write": "owner"},
     {"path": "notes", "read": "owner", "write": "owner"},
     {"path": "agents", "read": "owner", "write": "owner"},
     {"path": "hidden", "read": "owner", "write": "owner"},
     {"path": "chat", "read": "owner", "write": "owner"},
     {"path": "intake", "read": "owner", "write": "owner"},
     {"path": "skills", "read": "owner", "write": "owner"}
   ]}}
   ```

6. Read `~/notes/` and the About Me section of `~/.claude/CLAUDE.md`. Save `settings/me` as `{name, about, hub}`: my first name, two or three sentences on what I do, and what I want the assistant called (ask me, "Aden" if I don't mind). Add each current project to `projects/<key>`. Use only what's in my files. If there are no projects yet, ask me for them.
7. Add this section to the end of `~/.claude/CLAUDE.md`, with the real link filled in. Keep everything else in the file.

   ```markdown
   ## Dashboard
   My private dashboard is at [LINK]. The source is `~/dashboard/[FILE]`. Update its database, not the page, when work changes. Read a document before changing it, and merge instead of replacing. Dates are YYYY-MM-DD. `at` is the UTC time in ISO format. `project` is a project key or empty.
   - `projects/<key>`: `{name, about, group, link, path, left, open, updated, brief, color, icon}`. `key` is the name in lowercase with hyphens. `about` is one short line, `group` is a heading such as Websites, `link` is an https address, `path` is the folder, `left` is one or two plain sentences on where we stopped, `open` is a short list of next steps, `updated` is a date, `brief` is under 1,500 characters of lasting facts and decisions for the chat. `color` is blue, teal, green, brown, rose, plum, sky or slate. `icon` is briefcase, code, camera, cart, heart, book, sun or home. Leave `color` and `icon` as I set them
   - `jobs/<id>`: `{text, project, status, at, finished, result}`. `status` is `todo` or `done`, `finished` is a date, `result` is one sentence
   - `waiting/<id>`: `{text, project, who, done, doneAt, link}`. `who` is `you` for me, otherwise a name. `doneAt` is the UTC time it was finished
   - `log/<id>`: `{on, at, project, text}`. `on` is a date, `text` is one plain sentence
   - `agents/<id>`: `{name, project, task, state, at, link}`, one per session, so I can see what's running. Make up one short id per session. `task` is one plain sentence under 90 characters. `state` is `working`, `needs` (you're waiting on my answer) or `done`

   In a real work session (not a quick question), write to `agents` when you start, before asking me something, and when you finish. At the end, update the project, add one log entry, and add or finish anything in `waiting`. "Run the list" means the `/run-list` command. Never save passwords, keys or private details about other people. If a write fails, tell me and carry on.
   ```

8. Read the projects back from the database to check they saved. Then give me the link and tell me to bookmark it on my laptop and phone.
