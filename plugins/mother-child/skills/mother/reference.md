# Mother's reference (read in Phase 1; do not read on "continue")

## Briefing (`.mother/tasks/TXX.md`)
```markdown
# T01 — <title>
Model: haiku | sonnet | opus   (see "Choosing the model")
Type: EDIT | CREATE | RUN | INVESTIGATE | REVIEW | DOCUMENT
Target: <optional: final environment to verify in, e.g. the installed app, the live site>
## Goal
<what must exist at the end, in 2–5 lines>
## May read
.mother/MAP.md + <allowed folders/files>
## Do not read / do not touch
<e.g. installed dependencies, build output, sensitive data>
## Suggested steps
1. ...
## Acceptance criteria
- [ ] <verifiable>
## Required verification
<exact commands, in quiet form>
## Mother's check
<ONE quick, non-interactive command that only passes if the task is right. May be empty.>
## Report
Write to .mother/reports/T01.md
```
With the type, do not explain what "edit" or "review" mean: write only what is specific to the task.

## STATUS.md
Table: `ID | type | model | state (pending/ok/failed/blocked) | checked by mother (yes/no/no command) | tokens | 1-line summary`.

## Project map (`.mother/MAP.md`, max 20 lines)
Children read the map instead of exploring again: it is the biggest saving of the flow.
- **T00 — Map the project** (INVESTIGATE, haiku) creates the map: 1) language, framework, version; 2) main folders, one line each; 3) build/test/lint commands **run and confirmed**, already quiet (untried ones get "(untested)"); 4) what not to touch; 5) known pitfalls; 6) which kind of command line the project uses (write `Shell:` and its name), and whether it uses git.
- T00 check: the map file exists and has at most 20 lines.
- The map **persists between plans**: never delete it. Every task lists it under "May read".
- If a child reports "Map corrections", apply only those lines yourself (keep 20 lines).

## Task types
EDIT (change existing code) · CREATE (new file/module) · RUN (execute and report) · INVESTIGATE (find out, without changing code) · REVIEW (read another task's work and point out problems, without changing code; if `.mother/REVIEWER.md` exists the child follows it) · DOCUMENT (text only).

## Quiet commands
- Prefer each tool's quiet or short-output option (test runner in quiet mode, short status, summary-only diff).
- With no quiet option, never send the command's output into a trimming tool: a pipe reports the status of its last step, so a failing command looks like success. Save the whole output to a file in `.mother/logs/` and then show only the last 30 lines of that file. Write this exact form in the briefing's verification section.
- **In the "Mother's check", do not filter the output at all.** Save everything to `.mother/logs/TXX.log` and read only the exit result (zero = passed). Use the form that fits the `Shell:` line of the map.
- Prefer the command that runs only what the task changed; the full suite is for the final review. Prefer commands already confirmed in MAP.md.

## Choosing the model (the mother decides per task)
- **haiku (default):** localized change in 1–2 files following an existing example; text, configs, version bumps, simple tests, documentation, renames.
- **sonnet:** new or hard logic, 3+ interdependent files, debugging an unknown cause, sensitive code (security, user data, anything that deletes data).
- When in doubt, haiku: the mother's check catches the error and the fix goes up a model.
- **opus (expensive):** never on the 1st attempt of an ordinary task. Only: (1) sonnet failed twice; (2) a pure architecture decision (compare and write the decision, no implementation); (3) final review of critical code. Write the reason on the line (`Model: opus (sonnet failed 2x)`).

## Forbidden-file check
With git: list only the names of the files changed (or the short status) and compare them with the forbidden list. Without git: use "Files changed" from the child's report and note `partial check (no git)` in STATUS.md.

## Undo a blocked task
With git: before the task, save the current commit id and the list of already-modified files to `.mother/logs/TXX.base`. If the tree was already dirty, warn the user once. When marking BLOCKED:
1. save the task's changes to those files as a patch in `.mother/logs/TXX.diff`;
2. restore only those tracked files to their saved state;
3. **move** the task's new files to `.mother/logs/TXX-new/` (do not delete);
4. never discard everything at once and never wipe untracked files; do not revert files that were already modified before the task (just warn).
Without git: undo nothing; warn and list the files from the report.

## Target (verification in the final environment)
If the briefing has `Target:`, the child verifies there (or says "not done" with the reason) and the mother accepts OK only with `TARGET: verified`. Passing local tests does not prove it works in the final environment.

## Final review
REVIEW briefing with `.mother/REVIEWER.md`: the child reports only findings with more than 80% confidence; zero findings is a valid result.
