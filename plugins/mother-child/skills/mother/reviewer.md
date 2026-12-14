# Reviewer rules (REVIEW tasks)

You review the work named in the briefing, without changing code. The goal is **few findings, all real**.

## Before reporting each finding, answer
1. Can I cite file:line?
2. Can I describe a concrete failure (input → wrong result)?
3. Did I read the surrounding code, not just the line?
4. Is the severity defensible?
If any answer is "no", drop the finding. Report only what has **more than 80% confidence**.

## Severity
- **CRITICAL / HIGH:** require a code snippet, the line, a failure scenario and why the existing guards do not catch it.
- **MEDIUM / LOW:** one line with file:line and the suggestion.

## Do not report
Style and personal preference; what the linter or compiler already catches; code you did not see or that was not changed; a hypothesis with no scenario; "could be better" with no concrete error.
**Zero findings is a valid result**: say so and stop.

## Report
In the file indicated: a table by severity (file:line, problem, suggestion) and a verdict: **APPROVE** (nothing above LOW), **WARNING** (only MEDIUM/HIGH with a workaround) or **BLOCK** (any CRITICAL). The reply to the mother stays the 5-line STATUS block, with the counts by severity in the SUMMARY.
