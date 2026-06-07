#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "usage: $0 <host> [port] [minimum-days]" >&2
}

if [[ $# -lt 1 || $# -gt 3 ]]; then
  usage
  exit 2
fi

host="$1"
port="${2:-443}"
minimum_days="${3:-30}"
minimum_seconds=$((minimum_days * 86400))

if ! command -v openssl >/dev/null 2>&1; then
  echo "openssl is required for TLS checks" >&2
  exit 1
fi

certificate="$(printf '' | openssl s_client -servername "${host}" -connect "${host}:${port}" 2>/dev/null)"

if [[ -z "${certificate}" ]]; then
  echo "could not read certificate from ${host}:${port}" >&2
  exit 1
fi

end_date="$(openssl x509 -noout -enddate <<<"${certificate}" | sed 's/^notAfter=//')"

if openssl x509 -checkend "${minimum_seconds}" -noout <<<"${certificate}" >/dev/null; then
  echo "certificate ok: ${host}:${port}"
  echo "expires: ${end_date}"
  exit 0
fi

echo "certificate expires too soon: ${host}:${port}" >&2
echo "expires: ${end_date}" >&2
exit 1
