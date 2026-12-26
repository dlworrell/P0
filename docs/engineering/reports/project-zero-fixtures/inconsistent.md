# Project Zero Assessment: `example/inconsistent`

- Standard: `AES-002`
- Manifest standard: `AES-003`
- Source revision: `795a7893c6581d01d8566318928306f366a43c7c`
- Manifest: `aes-manifest.yaml`
- Declared state: `ENGINEERING_READY`
- Determined state: `METADATA`
- Engineering Ready: `False`
- Inventory SHA-256: `6c9940790e85216887eeb9ee5370929a131abed7194ec5ad49a19c8ede481116`
- Tracked worktree changes: `False`

## Lifecycle

| State | Exit criteria | Evidence or blockers |
|---|---:|---|
| `UNINITIALIZED` | `PASS` | manifest parsed |
| `INVENTORY` | `PASS` | 2 tracked entries; inventory sha256 6c9940790e85216887eeb9ee5370929a131abed7194ec5ad49a19c8ede481116 |
| `METADATA` | `BLOCKED` | Required repository owner is missing; Required issue tracker is missing; Declared state ENGINEERING_READY is later than the evidence supports (METADATA) |
| `CLASSIFICATION` | `BLOCKED` | Required ownership classification is missing; Required documentation authority is missing |
| `VALIDATION` | `BLOCKED` | Evidence output must be a repository-relative path |
| `AUTOMATION` | `BLOCKED` | inventory; Enabled automation module is unavailable: not-a-real-module |
| `CERTIFICATION` | `BLOCKED` | Accepted deferral DEFER-1 is incomplete; Certification evidence is absent or unresolved |
| `ENGINEERING_READY` | `BLOCKED` | an earlier state is blocked |

## Findings

- **HIGH** `AEMS-P0-METADATA-REPOSITORY-OWNER` — Required repository owner is missing. Declare one of `repository.owner`, `owner` in the repository manifest.
- **HIGH** `AEMS-P0-METADATA-ISSUE-TRACKER` — Required issue tracker is missing. Declare one of `repository.issue_tracker`, `links.issues`, `issue_tracker` in the repository manifest.
- **HIGH** `AEMS-P0-CLASSIFICATION-OWNERSHIP-CLASSIFICATION` — Required ownership classification is missing. Declare one of `repository.ownership`, `classification.ownership` in the repository manifest.
- **HIGH** `AEMS-P0-CLASSIFICATION-DOCUMENTATION-AUTHORITY` — Required documentation authority is missing. Declare one of `documentation.authority`, `repository.documentation_authority`, `authority.documentation` in the repository manifest.
- **HIGH** `AEMS-P0-VALIDATION-SAFE-EVIDENCE-OUTPUT` — Evidence output must be a repository-relative path. Use a relative evidence output without `..` path traversal.
- **HIGH** `AEMS-P0-AUTOMATION-MODULE-NOT-A-REAL-MODULE` — Enabled automation module is unavailable: not-a-real-module. Install a declared AEMS module implementation or remove the unsupported capability from the manifest.
- **HIGH** `AEMS-P0-CERTIFICATION-DEFER-1` — Accepted deferral DEFER-1 is incomplete. Supply non-empty, reviewable values for: rationale, owner, intended_resolution.
- **HIGH** `AEMS-P0-CERTIFICATION-CERTIFICATION-EVIDENCE` — Certification evidence is absent or unresolved. Reference a repository-local, version-controlled certification record from `project_zero.certification.evidence`.
- **HIGH** `AEMS-P0-METADATA-DECLARED-STATE-TOO-LATE` — Declared state ENGINEERING_READY is later than the evidence supports (METADATA). Declare `METADATA` until its blockers are resolved.

## Safe next-action order

1. `AEMS-P0-METADATA-DECLARED-STATE-TOO-LATE`, `AEMS-P0-METADATA-ISSUE-TRACKER`, `AEMS-P0-METADATA-REPOSITORY-OWNER`
2. `AEMS-P0-CLASSIFICATION-DOCUMENTATION-AUTHORITY`, `AEMS-P0-CLASSIFICATION-OWNERSHIP-CLASSIFICATION`
3. `AEMS-P0-VALIDATION-SAFE-EVIDENCE-OUTPUT`
4. `AEMS-P0-AUTOMATION-MODULE-NOT-A-REAL-MODULE`
5. `AEMS-P0-CERTIFICATION-CERTIFICATION-EVIDENCE`, `AEMS-P0-CERTIFICATION-DEFER-1`
