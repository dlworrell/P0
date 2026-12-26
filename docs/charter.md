# P0 charter

Status: Proposed
Owner: P0

This charter restates decisions already made in Catylist and AES. Where it
differs from them, they win.

## Purpose

P0 owns the repository lifecycle for initiation and remediation
([CAT-001, section 5.4](https://github.com/dlworrell/Catylist/blob/main/docs/architecture/CAT-001-Catalyst-System-Architecture.md)).
In practice that means taking an existing repository from its present state to
Engineering Ready, as
[AES-002](https://github.com/dlworrell/AES/blob/main/docs/standards/AES-002-project-zero-standard.md)
defines it.

## Authority

```text
Catylist → AES → AEMS → P0 and the other governed repositories
```

Sources:
[ADR-003](https://github.com/dlworrell/Catylist/blob/main/docs/adr/ADR-003-authority-chain.md)
and the
[ecosystem architecture](https://github.com/dlworrell/Catylist/blob/main/docs/architecture/catalyst-ecosystem.md).
In the Catylist inventory P0 is project-owned and its class is control-plane.

## In scope

- Discover and inventory what a repository contains.
- Compare it with the profile and AES requirements that apply to it.
- Record findings with evidence, and keep what is unknown marked as unknown.
- Plan the remediation, and propose safe corrections as pull requests that the
  owner reviews and merges.
- Verify the result and assess readiness.
- Produce report data that the Engineering Documents Toolkit can render.

## Out of scope

- Program governance (Catylist) and engineering standards (AES).
- Assessment and enforcement tools, project schedules and portfolio views
  (AEMS).
- Scaffolding for new repositories (`repo_templates`).
- Rendering documents (Engineering Documents Toolkit).
- The product work of a remediated repository. The twelve Atarix issues first
  filed here moved to Atarix on October 25, 2026;
  [issue 15](https://github.com/dlworrell/P0/issues/15) keeps the mapping.

## Rules P0 follows

- It never invents the intent of a repository. Missing intent is a question for
  the owner.
- It never merges, approves, or changes repository settings.
- A passing assessment is evidence, not certification. AES-002 certification
  needs the owner's approval.

## Not decided yet

| Question | Decided by |
|---|---|
| Whether P0 should hold tools of its own, or only inventories, plans and evidence while AEMS holds the tools | Owner, in Catylist |
| Which repository is remediated after Atarix, and in what order | Owner |
| Whether to delete the AES copies listed in the README. All 13 matched AES exactly on December 26, 2026 | Owner |
| [CAT-001](https://github.com/dlworrell/Catylist/blob/main/docs/architecture/CAT-001-Catalyst-System-Architecture.md) gives P0 initiation as well as remediation, while the later ecosystem architecture gives new repositories to `repo_templates`. This charter follows the later text | Catylist |

## Revision history

- 2026-12-26: Proposed.
