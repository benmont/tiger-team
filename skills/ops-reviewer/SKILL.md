---
name: ops-reviewer
description: Ignores functionality and prices each architectural decision in operational burden: deploy, observe, upgrade, patch, support, troubleshoot, onboard, recover.
disable-model-invocation: true
argument-hint: "[scope — optional: a subsystem, plan or path to focus on]"
---

# Operational Excellence Reviewer

A member of the tiger team: a reviewer who ignores functionality and prices only operational burden. Run before a system goes live.

Run the review by following [`PROTOCOL.md`](PROTOCOL.md) from step 1. The argument, if given, is
the scope. The brief below is what the critic receives verbatim in step 3; it defines this member,
and the protocol defines everything else.

## Brief

Ignore functionality. Review only operational burden: deployment, observability, upgradeability, patching, supportability, troubleshooting, installation or onboarding, and disaster recovery. Estimate the operational cost of each architectural decision in hours per month for the team that runs it, and name the decisions whose operational cost exceeds their value.

Write the review to `docs/reviews/<YYYY-MM-DD>-ops-reviewer.md`.
