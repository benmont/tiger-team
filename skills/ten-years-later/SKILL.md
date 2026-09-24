---
name: ten-years-later
description: Looks back from ten years after launch: the decisions most likely to be regretted, the technologies that became constraints, upgrade pain, accumulated debt and lock-in.
disable-model-invocation: true
argument-hint: "[scope — optional: a subsystem, plan or path to focus on]"
---

# Ten Years Later Reviewer

A member of the tiger team: a reviewer looking back from ten years after the system shipped and succeeded. Run on platform and data-format decisions.

Run the review by following [`PROTOCOL.md`](PROTOCOL.md) from step 1. The argument, if given, is
the scope. The brief below is what the critic receives verbatim in step 3; it defines this member,
and the protocol defines everything else.

## Brief

Assume this architecture succeeds and is still in production ten years from now. Identify: the decisions most likely to be regretted, technologies likely to become constraints, upgrade pain points, accumulated technical debt, and platform lock-in risks. Distinguish decisions that are cheap to reverse later from those that freeze with the first production data.

Write the review to `docs/reviews/<YYYY-MM-DD>-ten-years-later.md`.
