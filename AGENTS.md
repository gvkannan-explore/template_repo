# Agent instructions

Never commit or push to main, and never merge PRs. For each task: create a
branch named agent/<short-task>, commit, `git push -u origin HEAD`, then
`gh pr create --fill --draft`. Stop after opening the PR.

## Checks

- A change is done when `bash bins/ci_tasks/perform_ci.sh` passes. CI runs the same script.

## Turning corrections into rules

- When the user corrects the same mechanical issue a second time, in review or in a session, ask: "This is the second time; should it become a rule?" Add a rule only after a yes.
- On a yes, use the cheapest tool that enforces it:
    1. Ruff already has a rule for it: add the rule code to `extend-select` in `pyproject.toml`, with a comment naming the correction.
    2. It can be described as a code shape: write an ast-grep rule in `rules/` and a test in `rule-tests/` with code it must and must not flag.
    3. It needs judgment (naming, design): add a bullet to this file instead.
- When a rule replaces a bullet in this file, delete the bullet; the rule's message carries the reason.
