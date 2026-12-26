# Project Zero assessment fixtures

Two small example repositories that show what the AEMS Project Zero assessment
(AES-002) accepts and what it refuses. Neither describes a real repository.

| Fixture | Expected result |
|---|---|
| [`consistent/`](consistent/) | `ENGINEERING_READY`, no findings |
| [`inconsistent/`](inconsistent/) | Refused at `METADATA`, although its manifest claims `ENGINEERING_READY` |

## Run it

You need Bash, `diff`, Git 2.28 or newer and Python 3. The AEMS assessment uses
only the Python standard library.

The retained reports match AEMS revision `17aa0f7`. With a clone of
[AEMS](https://github.com/dlworrell/AEMS) next to this one, check out that
revision in a separate folder and run the script against it:

```sh
git -C ../AEMS worktree add --detach ../AEMS-17aa0f7 17aa0f7
scripts/assess-fixtures.sh ../AEMS-17aa0f7
git -C ../AEMS worktree remove ../AEMS-17aa0f7
```

The script copies each fixture into a temporary Git repository, runs the
assessment there, and compares the result with the
[retained reports](../../docs/engineering/reports/project-zero-fixtures.md). It
changes nothing in either clone and contacts no service.

## When a report differs

- **With `17aa0f7`:** a fixture or the script changed, or something is broken.
- **With another AEMS revision:** the assessment may have changed on purpose. Read
  the difference the script prints. A wrong exit code is always a failure.

After an intended change, add `--update` to rewrite the retained reports. In the
same commit, change the AEMS revision here and in the
[report](../../docs/engineering/reports/project-zero-fixtures.md).
