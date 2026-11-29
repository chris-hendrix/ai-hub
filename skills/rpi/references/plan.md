# Plan

- Persistent and self-sufficient: all context needed to implement without conversation history.
- One file, three sections: **Summary → Details → Checklist**.
- **No code is written during planning** — that belongs to `implement`.

## Format rule (every section)

- **Bullets only. No prose paragraphs, ever.**
- One bullet = one line or one sentence; two only if it truly can't be split.
- Anything longer becomes sub-bullets.
- Only headings, tables and code blocks may be non-bullet.

## Process

1. **Context gathering**
   - Read the codebase fully first (and the web where current practice matters).
   - Cite `file:line`.
2. **Align fully**
   - Question the user relentlessly, one at a time, offering your position.
   - Done when you could explain the plan back and they'd say "yes, exactly."
   - Escalate to [grill](./grill.md) for complex plans.
3. **Produce the plan** — complete, in one pass: all three sections.

## Summary

- The only section the human has to read; no "because" (that lives in Details).
- Under 35 lines outside code blocks; `rpi write` warns past that.

```md
## Summary

### Why
- [TICKET-123](link): [the problem, one line]

### What
- Now: [one line]
- After: [one line]
- Out: [cut], [cut]

### How
- N branches · N PRs · N phases · N tasks
- Phase 1 ([mode]): [one line]

### Sketch
[mermaid] [tree] [pseudocode]
```

- **Why** — link a ticket, incident or thread.
- **Sketch** — any of these, only when they help; skip the section if none do:
  - A small mermaid flowchart or sequence.
  - A tree of the major source files, `[A]`/`[M]`/`[D]` + a few words each.
  - The core change as shortened pseudocode.
  - The one mockup that decides something, if the plan touches UI.

## Details

- Handed to a subagent with each task; **bytes × task count is the cost**, keep it tight.
- In this order:
  - **Decisions** — `#### D1: [the call]`, bullets labelled `Because` / `Rejected` / `Watch` / `Revisit if`.
  - **Out** — each cut + why.
  - **Files** — `file:line` + the change; note what stays unchanged.
  - **Done means**
  - **Setup** — prerequisites, worktree, branch, PR/commit split, where evidence is captured and uploaded.

## Checklist

- **Checklist** — verification mode declared **per phase**.
  - `TDD` for logic; `test-after` or `manual` where that fits (UI polish, E2E seams).
  - First line of each phase states its mode.
- `### Phase N:` — human-readable milestones.
- If the plan ships a PR, its last phase is `### Phase N: Evidence and PR` (verification: manual), with two tasks:
  - Evidence: capture proof from local runs, matched to the change.
    - Before/after screenshots for UI, a video of the happy flow for user-facing flows, command or test output for backend.
    - Local or seed data only; media stays out of the repo.
  - PR: prepare the PR with the evidence in the description's Testing section.
  - When that phase includes after-screenshots, Phase 1's first task captures the "before" screenshots on trunk.
- `- [ ] Task:` — one behavior, 1–3 files.
  - `RED:` failing test + file (TDD only).
  - `GREEN:` minimal change + file.
  - `CHECK:` command + expected result (test + type-check/lint).
- TDD discipline: minimal GREEN, refactor only after GREEN, never while RED.
- Deviations: `rpi dev <plan> <task-id> "<one line>"` appends one to the task.
  - Anything longer goes in the per-task file; the line ends in a pointer.

`rpi next`/`done` parse the checkbox line, so keep the form:

```md
### Phase 1: [Name] — verification: TDD
- [ ] **Task 1: [Desc]**
  - RED: test for [behavior] in `path/to/test`
  - GREEN: [change] in `path/to/source`
  - CHECK: `npm test` passes; `npm run type-check` clean
```

## Keep the plan live

- State and decisions stay live; narrative does not.
- `rpi done` flips checkboxes.
- A decision reversed mid-implementation edits its `D` row.
- Review records, execution notes and deviation essays go in `implementations/` or `reviews/`.
- The plan is not the log.
