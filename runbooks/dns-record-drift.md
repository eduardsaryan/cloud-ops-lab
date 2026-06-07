# DNS Record Drift

## Signal

The DNS answer does not match the expected target

```bash
./scripts/check-dns.sh app.example.com A 203.0.113.10
```

## First Checks

- confirm the authoritative hosted zone
- check whether the record is managed by IaC, a deployment job, or a manual change
- compare public resolver output with authoritative resolver output
- check low TTL changes that may still be propagating

## AWS Checks

```bash
aws route53 list-hosted-zones-by-name --dns-name example.com
aws route53 list-resource-record-sets --hosted-zone-id ZONE_ID
```

## Fix

Update the record through the system that owns it. Avoid manual console fixes when IaC owns the zone, unless the incident requires a temporary emergency change

## Follow-up

Add the expected DNS target to deployment verification for public services
