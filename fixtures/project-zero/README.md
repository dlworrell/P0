# Project Zero assessment fixtures

Two small example repositories that show what the AEMS Project Zero assessment
(AES-002) accepts and what it refuses. Neither describes a real repository.

| Fixture | Expected result |
|---|---|
| [`consistent/`](consistent/) | `ENGINEERING_READY`, no findings |
| [`inconsistent/`](inconsistent/) | Refused at `METADATA`, although its manifest claims `ENGINEERING_READY` |

## Run it

With a clone of [AEMS](https://github.com/dlworrell/AEMS) next to this one:

```sh
scripts/assess-fixtures.sh ../AEMS
```

The script copies each fixture into a temporary Git repository, runs the
assessment there, and compares the result with the
[retained reports](../../docs/engineering/reports/project-zero-fixtures.md). It
changes nothing in either clone and contacts no service. After an intended
change, add `--update` to rewrite the retained reports.
