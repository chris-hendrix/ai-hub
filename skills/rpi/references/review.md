# Review

Review a plan (or any artifact) and report findings as a list — each finding: what, where (section/line), severity (blocking / should-fix / nit), and a concrete suggestion. Output stays in-chat; persist with `write` only if the user asks.

Review against these dimensions:

- **Completeness** — covers the goal, requirements, edge cases.
- **Feasibility** — architecture works, matches the codebase as it exists.
- **Clarity** — executable by an agent with no conversation history; no ambiguity; the Summary is bullets, not prose (a wall of text is a finding).
- **Verifiability** — every task has a CHECK that proves it.
- **Scope** — missing pieces.
- **Sequencing** — tasks runnable in order; dependencies hold.
- **Industry standards** — the approach is how this problem is conventionally solved. Every vendor or library integration follows the vendor's official docs and best practices (auth, rate limits, retries, webhooks, idempotency, pagination); fetch and cite the docs. A vendor-behavior claim with no doc behind it is a finding.
- **Simplicity** — step back and look at the feature as a whole: is this the least machinery that meets the goal? Flag speculative abstractions, code with no consumer in this phase, defensive layers the domain doesn't need, tests that exercise the framework instead of our code, and edits that don't earn their place. Prefer cuts to additions.

Every suggested fix passes the Simplicity test too: a fix that adds machinery says why the problem is worth it, or it's a nit.

Read the relevant code before claiming something doesn't match it.

End with a verdict:

- ✅ **Approved** — no findings beyond nits
- 💡 **Approved with suggestions** — nits and should-fixes; nothing blocking
- 🚫 **Changes requested** — one or more blocking findings

When subagents are available, run the review in one — a reviewer without the author's conversation history judges the plan on its own terms. Otherwise, review from the plan document alone, deliberately ignoring the session's context.

A verdict goes stale the moment the plan changes materially after it — say so and recommend re-review instead of carrying the old approval forward.
