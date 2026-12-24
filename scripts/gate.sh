#!/usr/bin/env bash
set -euo pipefail
FEATURE="${1:?missing feature name, e.g. 001-csv-export}"

# 1. Ensure the contract has not been modified since human approval
git diff --quiet "spec/${FEATURE}" -- "tests/acceptance/${FEATURE}" "specs/${FEATURE}/spec.md" \
  || { echo "Acceptance tests or spec.md have been modified"; exit 1; }

# 2. Deterministic checks: replace with project-specific commands
make build
make typecheck
make lint
make test             # unit tests
make test-acceptance  # tests/acceptance, including previous features
make scan             # SAST + secret scanning
