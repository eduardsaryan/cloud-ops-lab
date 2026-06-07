# Certificate Close To Expiry

## Signal

TLS check fails because the certificate expires within the configured threshold

## First Checks

```bash
./scripts/check-tls-expiry.sh example.com 443 30
```

Check the certificate source:

- ACM certificate
- load balancer listener
- CDN distribution
- reverse proxy host
- manually installed certificate

## Likely Causes

- DNS validation record missing for ACM
- certificate attached to the wrong listener
- old certificate still deployed on a proxy
- renewal job failed
- monitoring threshold is shorter than the renewal window

## Fix

Renew or replace the certificate, then verify the public endpoint rather than only the control plane

```bash
./scripts/check-tls-expiry.sh example.com 443 30
```

## Follow-up

Add an expiry check to scheduled monitoring and keep the threshold higher than the normal renewal window
