# Cloud Ops Lab

Small operational lab for daily cloud checks, deployment smoke tests, DNS and TLS checks, and incident runbooks

This repo is for repeatable operations practice. The first version is script-first so it can be used against existing test endpoints before adding disposable AWS environments

## What Is Included

- DNS expected value check
- TLS certificate expiry check
- HTTP smoke check
- AWS caller identity check
- runbooks for common cloud operations failures

## Prerequisites

Required for local checks:

- Bash
- curl
- OpenSSL

Required for DNS checks:

- dig

Required for AWS identity checks:

- AWS CLI
- a test AWS account
- an AWS profile or environment credentials

Install tools on macOS with Homebrew:

```bash
brew install bind curl openssl awscli
```

On macOS, `dig` may already exist at `/usr/bin/dig`. Homebrew installs a newer copy through the `bind` package

Install tools on Debian or Ubuntu:

```bash
sudo apt-get update
sudo apt-get install -y bash curl openssl dnsutils unzip
arch="$(uname -m)"
case "${arch}" in
  x86_64) aws_arch="x86_64" ;;
  aarch64|arm64) aws_arch="aarch64" ;;
  *) echo "unsupported AWS CLI architecture: ${arch}" >&2; exit 1 ;;
esac
curl "https://awscli.amazonaws.com/awscli-exe-linux-${aws_arch}.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install
rm -rf aws awscliv2.zip
```

Check tools:

```bash
bash --version
curl --version
openssl version
dig -v
aws --version
```

Configure AWS credentials only if you will run `scripts/check-aws-identity.sh`:

```bash
aws configure sso
aws sso login --profile my-sso-profile
export AWS_PROFILE=my-sso-profile
aws sts get-caller-identity
```

The account ID returned by `aws sts get-caller-identity` should be the test account you expect

## Quick Start

Check local script syntax:

```bash
cd cloud-ops-lab
./scripts/check-local.sh
```

Copy the example target file if you want a local working config:

```bash
cp config/targets.example.env config/targets.env
```

Edit `config/targets.env`, then source it:

```bash
set -a
. config/targets.env
set +a
```

Run checks:

```bash
./scripts/check-dns.sh "$DNS_NAME" A "$DNS_EXPECTED"
./scripts/check-tls-expiry.sh "$TLS_HOST" 443 30
./scripts/http-smoke.sh "$SMOKE_URL" 200
./scripts/check-aws-identity.sh
```

If you do not have AWS credentials configured, skip `scripts/check-aws-identity.sh`. The DNS, TLS, and HTTP checks do not need AWS access

## Scripts

| Script | Purpose |
| --- | --- |
| `scripts/check-dns.sh` | compare a DNS answer with an expected value |
| `scripts/check-tls-expiry.sh` | fail when a certificate expires within N days |
| `scripts/http-smoke.sh` | check URL status code and response time |
| `scripts/check-aws-identity.sh` | print the active AWS identity |
| `scripts/check-local.sh` | local syntax check for scripts |

## Runbooks

- [Certificate close to expiry](runbooks/certificate-close-to-expiry.md)
- [DNS record drift](runbooks/dns-record-drift.md)
- [Failed health check after deployment](runbooks/failed-health-check-after-deployment.md)
- [Missing IAM permission in deployment role](runbooks/missing-iam-permission-deployment-role.md)
- [Cleanup old test resources](runbooks/cleanup-old-test-resources.md)

## Current Limits

- no cloud resources are created by default
- no GitLab CI file yet
- AWS cleanup script is not included until tag conventions are fixed
- Prometheus and CloudWatch examples are planned after the basic checks are proven

Use a test AWS account for anything that creates or changes cloud resources
