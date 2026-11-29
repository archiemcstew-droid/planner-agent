# Planner workflow

For every user prompt, follow this loop:

1. **Plan first.** Before doing any work, invoke the `planner` agent in PLAN mode with the user's prompt. Follow its task list and agent assignments.
2. **Dispatch.** Give each agent only the brief the planner wrote for it. Run independent tasks in parallel.
3. **Gate extras.** If an agent wants to do something outside its brief, send it to the planner in REVIEW mode. If the planner says STOP, stop it.
4. **Report last.** When tasks are done, send every agent's summary to the planner in REPORT mode so it updates `PLAN.md` and `PATCHNOTES.md`.

Skip the loop only for trivial questions that need no work.
