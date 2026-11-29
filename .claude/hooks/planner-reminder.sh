#!/bin/sh
cat >/dev/null
cat <<'JSON'
{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","additionalContext":"PLANNER WORKFLOW (mandatory, every prompt): 1) BEFORE any other work, invoke the `planner` agent in PLAN mode with the user's prompt, and follow its task list and agent assignments. 2) If any agent wants to do work outside its brief, send that to the planner in REVIEW mode and obey a STOP. 3) When all tasks are done, invoke the planner in REPORT mode with every agent's summary so it updates PLAN.md and PATCHNOTES.md. Skip only for trivial questions needing no work."}}
JSON
