# mother-child: lean orchestrator

A "mother" session plans the work in files and delegates each task to a "child" subagent
with a clean context. The mother reads back only a 5-line status, so her context window
stays small and you spend fewer tokens. A Portuguese version is available as the plugin `mae-filhas`.

## What it does
- Writes the plan, one briefing per task and a status table to the `.mother/` folder.
- Picks a model per task: haiku by default, sonnet for complex work, opus only when sonnet failed twice, for pure architecture decisions, or for the final review of critical code.
- Checks every "OK" itself: runs one test and reads only the result, and checks that no forbidden file was changed.
- Retries failed tasks moving up the model ladder (max 2 fixes, max 1 opus attempt), then marks them blocked.
- Collects questions for you and asks them all at the end.
- Resumes from the saved status file with `/mother continue`.
- Maps the project once in a short summary that every child reads instead of exploring again.
- Reports the tokens spent by each task and the total at the end.
- Undoes a blocked task safely when the project uses git, and warns when it cannot.
- Works on Windows, Mac and Linux, with or without version control.
- Optional reviewer rules that report only real findings and accept zero findings.
- Suggests compacting or starting a new session at the right moments.

## Why it exists and who it is for
Made for people on limited plans, for beginners, and for anyone who wants cheap models to do most of the work. Each task runs in a clean context, so the main conversation stays small.
It is not for tiny one-shot tasks, for enforced test-first workflows or security scanning, or for unlimited budgets.
Honest note: subagents still count against your usage limit, and there are no benchmarks yet.

## How to use
After adding the plugin, ask for work with `/mother` followed by your goal, or resume with `/mother continue`.
Use only one of the two language versions, since both do the same thing.

## Use with a plan you already have
Ask: /mother continue with the plan and briefings we already wrote in this conversation

## claude.ai
The skill alone is also packaged as a zip file in the project repository for use in chat.
Chat has no subagents, so there it only plans and writes briefings.

## Privacy
The plugin collects no data. The privacy policy is in the PRIVACY file of the project repository.
