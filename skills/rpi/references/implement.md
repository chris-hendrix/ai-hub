# Implement

- Execute a plan's checklist; `implement all <plan>` is the default.
- Name a phase only to resume or rerun a specific one.
- With no path, use the most recent `.rpi/plans/*.md` and confirm with the user.
- The orchestrator owns git: create the branch per the plan's Details → Setup, commit after each verified task.
- Subagents never touch git.

Loop, per task:

1. **Pop** — `rpi next <plan>` to get the next task with its RED/GREEN/CHECK block.
2. **Implement** — hand a cheap subagent the task block, the `D` rows it touches, and only the Details sections the task needs — not the whole plan. It executes in the shape the task defines (RED present → test-first) and must run CHECK and report the result.
3. **Verify & mark** — re-run the task's CHECK command yourself, then `rpi done <plan> <task-id>`. The orchestrator flips the checkbox, never the subagent — state advances only on verified results, not self-reports.
4. **On a deviation** — `rpi dev <plan> <task-id> "<one line>"` appends it to the task. Anything longer goes in `.rpi/implement/<task>.md`, and the line ends in that path.

- On failure: retry once with the failure output as context.
  - Still failing: stop and surface to the user; never mark complete or work around the plan.
- Stay in the orchestrator role; don't implement tasks yourself.
- Phase boundaries are the natural points to check in with the user.

## Unattended (`--afk`)

`implement all <plan> --afk` runs the whole plan with nobody watching. Invoking it is the authorization.

- No questions: with no plan path, use the most recent `.rpi/plans/*.md` without confirming it, and skip the phase-boundary check-ins.
- Subagents run on Sonnet (`model: "sonnet"`).
- The failure rule still binds: retry once, then stop and report. Never mark a failing task done or work around the plan.
- End with one terse report: tasks done, deviations logged, branch, and where it stopped if it did.
