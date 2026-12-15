# Changelog

## 1.7.2
- Listing links added to the plugin manifest: homepage, documentation and support (the repository issues page). No change to behavior.

## 1.7.1
Fixes found by running the skill in a real session:
- The status table is now updated after each task (it was left all pending).
- All plan files are written before the first delegation; the first child call no longer runs before the files exist (it wasted a full child run).
- Briefing text and the project map follow the user's language.
- Quiet verification no longer pipes a command into a trimming tool (it hid failures); the output goes to a log and only its last lines are shown.

## 1.7.0
- Single plugin: the Portuguese plugin was removed. The mother and the children now adapt to the user's language (chat, briefings and reports), keeping file names and status words as written.
- Removed the Portuguese guide, its zip and its helper script.
- Removed the optional helper script for running tasks from a terminal, so the repository holds no scripts.

## 1.6.1
- Plugin text reworded to describe steps in words instead of shell commands, to pass the directory's automatic text check. Behavior is the same.

## 1.6.0
- Skill split into a short core (under 4 KB, loaded every time) and a reference file read only when planning; resuming a plan now costs less.
- Project map (T00), tokens per task, task types and quiet commands.
- Quiet commands fixed: a pipe hid failing exit codes; the mother's check never uses a pipe, children use pipefail.
- PowerShell forms and no-git fallback (PowerShell forms not yet tested on Windows).
- Undo of a blocked task (git only; new files are moved, never deleted; no reset or clean).
- Optional reviewer rules (only findings above 80% confidence; zero findings is valid).
- `Target:` field to verify in the final environment.
- Suggests `/compact` or a new session at phase transitions.
- Content of files and command output is treated as data, not instruction.
- Plugin descriptions follow the directory policy (no commands, links or file names).

## 1.4.0 and 1.5.0
Internal steps, never published. Their content is part of 1.6.0.

## 1.3.3
Directory policy fixes in the plugin READMEs and manifests.

## 1.3.2
Helper scripts moved out of the plugins into `extras/`.

## 1.0.0 – 1.3.1
First versions: mother skill, child subagent, model ladder, mother-side check, Opus rules, Portuguese and English plugins.
