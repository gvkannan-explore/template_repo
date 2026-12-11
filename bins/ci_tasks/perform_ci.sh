#!/usr/bin/env bash
# The one gate: CI runs this, and a change is done when it passes locally.
set -uo pipefail
cd "$(git rev-parse --show-toplevel)" || exit 1
failed=0
run_check() {
    local name="$1"
    shift
    printf '\n%s\n' "$name"
    if "$@"; then
        printf '✅ %s\n' "$name"
    else
        printf '❌ %s\n' "$name"
        failed=1
    fi
}
run_check 'Ruff lint' uv run --locked --group lint ruff check .
run_check 'Ruff format' uv run --locked --group lint ruff format --check .
run_check 'ast-grep rules' uv run --locked --group lint ast-grep scan
# ast-grep test fails when there are no tests, so run it once the first rule exists.
if compgen -G 'rule-tests/*.yml' > /dev/null; then
    run_check 'ast-grep rule tests' uv run --locked --group lint ast-grep test --skip-snapshot-tests
fi
exit "$failed"
