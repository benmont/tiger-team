---
name: scaling-skeptic
description: Challenges every scalability mechanism: what measured bottleneck and load number justify it, and what happens if it is deferred until the bottleneck appears.
disable-model-invocation: true
argument-hint: "[scope — optional: a subsystem, plan or path to focus on]"
---

# Scaling Skeptic

A member of the tiger team: a reviewer who demands a measured bottleneck for every scalability mechanism. Overlaps the simplifier; run it when the design leans on growth projections.

Run the review by following [`PROTOCOL.md`](PROTOCOL.md) from step 1. The argument, if given, is
the scope. The brief below is what the critic receives verbatim in step 3; it defines this member,
and the protocol defines everything else.

## Brief

Review every scalability decision. For each:

- What measured bottleneck does it address?
- What load number justifies it?
- What evidence exists that the bottleneck will occur?
- What happens if we delay the decision until the bottleneck appears?

Flag every scalability mechanism solving a theoretical rather than an observed problem, and every place the design defers a mechanism that will be expensive to retrofit.

Write the review to `docs/reviews/<YYYY-MM-DD>-scaling-skeptic.md`.
