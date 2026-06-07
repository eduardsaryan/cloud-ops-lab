# Cleanup Old Test Resources

## Signal

Test resources remain after experiments and start creating cost or naming noise

## First Checks

Use tags first. A common minimum tag set:

| Tag | Example |
| --- | --- |
| `ManagedBy` | `cloud-ops-lab` |
| `Environment` | `test` |
| `Owner` | `eduard` |
| `ExpiresAfter` | `2026-06-30` |

## AWS Checks

```bash
aws resourcegroupstaggingapi get-resources \
  --tag-filters Key=ManagedBy,Values=cloud-ops-lab
```

Check cost-sensitive services separately:

- NAT Gateway
- load balancer
- interface VPC endpoint
- unattached EBS volume
- Elastic IP
- CloudWatch log group with long retention

## Fix

Delete from least risky to most risky. Prefer destroying through the tool that created the resources

## Follow-up

Add an expiry tag to disposable environments and make cleanup part of the lab workflow before adding more AWS examples
