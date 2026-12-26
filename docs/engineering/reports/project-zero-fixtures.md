# Project Zero assessment on two fixtures

Date: 2026-12-26
AEMS revision: [`bac3318`](https://github.com/dlworrell/AEMS/commit/bac331828b7756ff573024ee077c648aca86c561)
Tracking: [P0 issue 15](https://github.com/dlworrell/P0/issues/15), task 3

| Fixture | Manifest claims | Assessment finds | Exit code with `--strict` | Report |
|---|---|---|---|---|
| Consistent | `ENGINEERING_READY` | `ENGINEERING_READY`, no findings | 0 | [consistent.md](project-zero-fixtures/consistent.md) |
| Inconsistent | `ENGINEERING_READY` | Refused at `METADATA`, 8 findings | 1 | [inconsistent.md](project-zero-fixtures/inconsistent.md) |

To reproduce both, run `scripts/assess-fixtures.sh AEMS_DIR`, as the
[fixture guide](../../../fixtures/project-zero/README.md) explains. No
repository settings were read or changed.

## What this does not show

- The assessment checks that the certification record exists. It does not judge
  what the record says or who approved it.
- In the refused report the last row, `ENGINEERING_READY`, still reads `PASS`,
  because no finding belongs to that state. `Engineering Ready: False` and the
  determined state are the result.
- Two fixtures do not cover every rule, and they say nothing about a real
  repository.
