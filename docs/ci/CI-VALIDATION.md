# CI Validation

## Purpose
Automatically validate repo structure and scripts on every push.

## Pipeline
- Checkout
- Run tests/test-structure.sh
- Lint shell scripts (shellcheck)
- Run Python tests (pytest)

## Local Run
bash tests/test-structure.sh
shellcheck scripts/*.sh
pytest -q tests/
