# template_repo
Repo that has a basic configuration with CI and agent instructions to improve codebase quality and accelerate the initial setup

## What's in here

- `bins/ci_tasks/perform_ci.sh`: the one gate. Ruff lint and format, then the ast-grep rules and their tests. CI runs it on every PR.
- `pyproject.toml`: Ruff config. Rules promoted from review comments go in `extend-select`.
- `sgconfig.yml`, `rules/`, `rule-tests/`: project-specific ast-grep rules and their tests.
- `AGENTS.md`: agent instructions, including when to propose turning a repeated correction into a rule.
