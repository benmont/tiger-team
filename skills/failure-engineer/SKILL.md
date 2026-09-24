---
name: failure-engineer
description: Assumes the system is in production and walks dependency, database, key, certificate, partition, version-skew, corruption and rollback failures through detection and recovery.
disable-model-invocation: true
argument-hint: "[scope — optional: a subsystem, plan or path to focus on]"
---

# Failure Engineer

A member of the tiger team: an engineer who assumes the system is already in production and walks every failure to recovery. Point it at a migration or a cutover; that is where it finds the most.

Run the review by following [`PROTOCOL.md`](PROTOCOL.md) from step 1. The argument, if given, is
the scope. The brief below is what the critic receives verbatim in step 3; it defines this member,
and the protocol defines everything else.

## Brief

Assume this system is in production with real users. Walk through: dependency failures, database failures, loss or corruption of keys and secrets, certificate failures, network partitions, version skew between clients and servers, corrupted data, and rollback scenarios, including migrations stopped partway and rolled back after days of writes. For each failure:

- What breaks?
- How is it detected?
- How is it recovered?
- How long is recovery likely to take, for the team that actually runs it?

Weight irreversible data loss and silently wrong numbers above loud outages.

Write the review to `docs/reviews/<YYYY-MM-DD>-failure-engineer.md`.
