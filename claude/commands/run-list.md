Work through the job list on my dashboard. If I named a project, do only that project's jobs.

1. Find the link in the `## Dashboard` section of `~/.claude/CLAUDE.md`. If there isn't one, tell me to run `/setup-dashboard` and stop.
2. Read `jobs` and pick the ones with `status: "todo"`, oldest first. Show me the list in one line each, then start.
3. For each job, read that project's notes in `~/notes/` first, do the work, and check that it works.
4. When a job is finished, update it with `status: "done"`, `finished` (today, YYYY-MM-DD) and `result` (one plain sentence). Mark it done only if it really is.
5. If a job is unclear or needs me, leave it as `todo`, add what you need to `waiting` with `who: "you"`, and move on to the next one.
6. A job on the list isn't permission to deploy, publish, send, spend or delete. Do the rest, then ask me.
7. At the end, update each project you touched, add a log entry for it, and tell me what's done and what's waiting on me.
