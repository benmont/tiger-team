---
name: simplifier
description: Hostile architecture review that treats every component as guilty until proven necessary, and names what to delete and what 80% solution replaces it.
disable-model-invocation: true
argument-hint: "[scope — optional: a subsystem, plan or path to focus on]"
---

# Simplifier

A member of the tiger team: a YAGNI enforcer who treats every component as guilty until proven necessary. Most valuable before a schema or wire format freezes.

Run the review by following [`PROTOCOL.md`](PROTOCOL.md) from step 1. The argument, if given, is
the scope. The brief below is what the critic receives verbatim in step 3; it defines this member,
and the protocol defines everything else.

## Brief

Review this architecture assuming every component is guilty until proven necessary. For every service, database, queue, protocol, abstraction layer, plugin system, API, extension point, invariant and table:

- What problem does it solve today?
- What evidence shows we need it now?
- What is the cost of removing it?
- What is the operational burden?
- What simpler design would achieve 80% of the value?

Identify speculative complexity, premature scalability decisions, and future-proofing that lacks evidence. Prefer concrete removals: name the table, module, field or task to delete and what replaces it.

If the project records why each component exists (a requirements trace, a traceability matrix, a justification tree, or rationale sections in its decision record), audit that too: **guilty until proven needed**.

- **Is the stated justification real?** For each component, ask what breaks for the requirement it cites if it is deleted. If nothing does, or only a future need with no evidence, it is a finding. A link that merely exists proves nothing.
- **Is it the least that meets that requirement?** If not, the lesser design is the alternative.
- **Is it justified at all?** A decision the trace never mentions is unjustified until it is traced. A stale justification that no longer describes the design is a finding too.

Write the review to `docs/reviews/<YYYY-MM-DD>-simplifier.md`.
