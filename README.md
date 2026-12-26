# P0

P0 is Project Zero: the Catalyst control-plane repository that brings existing
repositories under Catylist management.

It inspects a repository, plans and proposes the corrections it needs, verifies
the result, and assesses whether the repository is ready for normal engineering
work. New repositories start from
[repo_templates](https://github.com/dlworrell/repo_templates) instead.

## Place in the ecosystem

| Repository | Owns |
|---|---|
| [Catylist](https://github.com/dlworrell/Catylist) | Program governance and how the repositories relate |
| [AES](https://github.com/dlworrell/AES) | Engineering standards, including Project Zero (AES-002) and the repository manifest (AES-003) |
| [AEMS](https://github.com/dlworrell/AEMS) | Project management, assessment tools and enforcement |
| [repo_templates](https://github.com/dlworrell/repo_templates) | Scaffolding for new repositories |
| **P0** | Inspection, remediation, verification and readiness of existing repositories |

P0 applies the rules of the repositories above it and does not redefine them.
The [charter](docs/charter.md) sets out what P0 does, what it does not do, and
what is still undecided.

## What is here

- [`docs/charter.md`](docs/charter.md): purpose, scope and open decisions.
- [`aes-manifest.yaml`](aes-manifest.yaml): the machine-readable description of
  this repository (AES-003).
- [`inventories/`](inventories/): inventories of repositories being
  remediated. The first is for Atarix.
- [`fixtures/project-zero/`](fixtures/project-zero/README.md): two small
  example repositories used to check the AEMS assessment, with the
  [retained reports](docs/engineering/reports/project-zero-fixtures.md).
- `canon/`, `creed/`, `references/`, `standards/` and `templates/`: copies of
  AES documents from when this repository began as a copy of AES. They have no
  authority here. Read them in [AES](https://github.com/dlworrell/AES).

## Status

P0 is at phase 1 of 5, purpose and scope. See
[issue 15](https://github.com/dlworrell/P0/issues/15). It has no assessment
code of its own: the assessment tool is in AEMS.

## Releasing

Changes move `dev-daily` → `fitment` → `main`, and a release is published only
after the owner approves it. See [docs/RELEASING.md](docs/RELEASING.md).
