#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

for script in "${repo_root}"/scripts/*.sh; do
  bash -n "${script}"
  echo "syntax ok: ${script#${repo_root}/}"
done
