# mother-child — lean orchestrator for Claude Code

A "mother" session plans the work in files and delegates each task to a "child" subagent
with a clean context. The mother reads back only a 5-line status, so her context window
stays small and you spend fewer tokens. Portuguese version: plugin `mae-filhas` (see LEIA-ME.md).

## Why it exists, and who it is for

**The problem.** In a long Claude Code session, every message carries the whole conversation with it, so usage grows as the context grows. On plans with tight usage limits (such as Claude Pro), one big task can use up the limit for the period.

**The idea.** Keep the main session small. The "mother" holds only file paths and 5-line statuses. The work happens in "child" subagents, each with its own small, clean context, and the details live in files (`.mother/`) that anyone can re-read at any time, including a brand-new session.

**Made for**
- People on a basic or limited plan (Claude Pro or similar) who want multi-step projects to fit inside the limit.
- Beginners who want a ready-made workflow: two `/plugin` commands, nothing else to install (no Node, Python or hooks).
- Anyone who prefers cheap models by default (Haiku) and is happy to pay for a bigger one only when a task needs it.

**Probably not for**
- Small one-shot tasks: ask Claude directly; the workflow has some overhead of its own.
- People who want enforced TDD, security scanning, many specialized agents or support for other tools. Larger frameworks (such as ECC or Superpowers) do that, at the cost of more context.
- Unlimited or API budgets where speed matters more than cost.

**Be realistic.** Subagents still use your usage limit. The saving comes from keeping every context small (and cheap models doing the simple work), not from the work being free. We have not published benchmarks yet: measure your own with `/context` and with the `tokens` column the mother keeps in `.mother/STATUS.md`.

## What it does
- Writes the plan, one briefing per task and a status table to `.mother/`.
- Picks a model per task: **haiku** by default, **sonnet** for complex work, **opus** only when sonnet failed twice, for pure architecture decisions, or for the final review of critical code.
- Checks every "OK" itself: runs one test command reading only the exit code, and checks that no forbidden file was changed.
- Retries failed tasks moving up the model ladder (max 2 fixes, max 1 opus attempt), then marks them blocked.
- Collects questions for you and asks them all at the end.
- Resumes from `.mother/STATUS.md` with `/mother continue`.
- Keeps a 20-line project map (`.mother/MAP.md`) with confirmed test commands, so children stop re-exploring the project. It persists across plans.
- Records the tokens each child used in STATUS.md and reports the total at the end.
- Short briefings with a task type (EDIT, CREATE, RUN, INVESTIGATE, REVIEW, DOCUMENT) and quiet test commands that keep output small.

## Install
In Claude Code:

```
/plugin marketplace add Quinta-Officina/mother-child
/plugin install mother-child@quinta-officina
```

Restart Claude Code. Try: `/mother <your goal>` or `/mother continue`

Prefer Portuguese? Install `mae-filhas@quinta-officina` instead (command `/mae`). Install only one of the two.

## Use with a plan you already have
/mother continue with the plan and briefings we already wrote in this conversation

## Extra: run-children.sh (not part of the plugin)
Alternative that opens a fresh Claude session per task (`claude -p`). It lives in `extras/run-children.sh`
in this repository, outside the plugin: download it into your project and run it from there. Needs bash (Git Bash on Windows).

## claude.ai
`mother-skill.zip` contains the skill alone, for Settings → Capabilities → Skills.
Chat on claude.ai has no subagents, so there it only plans and writes briefings.

## Privacy
The plugin collects no data. See the privacy policy: https://github.com/Quinta-Officina/mother-child/blob/main/PRIVACY.md
