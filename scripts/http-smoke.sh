#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "usage: $0 <url> [expected-status]" >&2
}

if [[ $# -lt 1 || $# -gt 2 ]]; then
  usage
  exit 2
fi

url="$1"
expected_status="${2:-200}"

if ! command -v curl >/dev/null 2>&1; then
  echo "curl is required for HTTP smoke checks" >&2
  exit 1
fi

result="$(curl -sS -o /dev/null -w '%{http_code} %{time_total}' "${url}")"
status="${result%% *}"
time_total="${result#* }"

echo "status=${status} time=${time_total}s url=${url}"

if [[ "${status}" != "${expected_status}" ]]; then
  echo "unexpected HTTP status, expected ${expected_status}" >&2
  exit 1
fi
