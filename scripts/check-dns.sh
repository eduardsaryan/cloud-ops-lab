#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "usage: $0 <name> <record-type> [expected-value]" >&2
}

if [[ $# -lt 2 || $# -gt 3 ]]; then
  usage
  exit 2
fi

name="$1"
record_type="$2"
expected="${3:-}"

if ! command -v dig >/dev/null 2>&1; then
  echo "dig is required for DNS checks" >&2
  exit 1
fi

answers="$(dig +short "${record_type}" "${name}" | sed '/^$/d')"

if [[ -z "${answers}" ]]; then
  echo "no DNS answer for ${name} ${record_type}" >&2
  exit 1
fi

echo "${answers}"

if [[ -n "${expected}" ]]; then
  if ! grep -Fx -- "${expected}" <<<"${answers}" >/dev/null; then
    echo "expected value not found: ${expected}" >&2
    exit 1
  fi

  echo "DNS expected value found"
fi
