#!/usr/bin/env bash
# Run the AEMS Project Zero assessment on both fixtures and compare the results
# with the retained reports. Usage: scripts/assess-fixtures.sh AEMS_DIR [--update]
set -euo pipefail

aems=${1:?usage: scripts/assess-fixtures.sh AEMS_DIR [--update]}
update=${2:-}
if [[ -n $update && $update != --update ]]; then
  echo "error: unknown option: $update" >&2
  exit 2
fi
aems=$(cd "$aems" && pwd)
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
reports=$root/docs/engineering/reports/project-zero-fixtures
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# Fixed identity and dates, and no user Git settings, so that the source
# revision in the report is the same on every machine.
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null GIT_CONFIG_COUNT=0
export GIT_AUTHOR_NAME=fixture GIT_AUTHOR_EMAIL=fixture@example.invalid
export GIT_COMMITTER_NAME=fixture GIT_COMMITTER_EMAIL=fixture@example.invalid
export GIT_AUTHOR_DATE='2026-01-01T00:00:00Z' GIT_COMMITTER_DATE='2026-01-01T00:00:00Z'

status=0
for case in consistent:0 inconsistent:1; do
  name=${case%:*}
  expected=${case#*:}
  cp -R "$root/fixtures/project-zero/$name" "$work/$name"
  git -C "$work/$name" init -q -b main
  git -C "$work/$name" add -A
  git -C "$work/$name" commit -q -m "Fixture: $name"

  actual=0
  python3 "$aems/scripts/aems_project_zero.py" "$work/$name" --strict \
    --format markdown --output "$work/out/$name" >/dev/null || actual=$?
  if [[ $actual -ne $expected ]]; then
    echo "FAIL $name: exit $actual, expected $expected"
    status=1
    continue
  fi

  report=$work/out/$name/assessment.md
  if [[ $update == --update ]]; then
    mkdir -p "$reports"
    cp "$report" "$reports/$name.md"
    echo "UPDATED $name"
  elif diff -u "$reports/$name.md" "$report"; then
    echo "PASS $name"
  else
    echo "FAIL $name: the report differs from the retained one"
    echo "  The AEMS revision may differ: see fixtures/project-zero/README.md"
    status=1
  fi
done
exit $status
