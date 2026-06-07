#!/usr/bin/env bash
set -euo pipefail

if ! command -v aws >/dev/null 2>&1; then
  echo "aws CLI is required for this check" >&2
  exit 1
fi

if [[ -n "${AWS_PROFILE:-}" ]]; then
  echo "AWS_PROFILE=${AWS_PROFILE}"
fi

aws sts get-caller-identity
