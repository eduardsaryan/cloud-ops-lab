# Missing IAM Permission In Deployment Role

## Signal

A deployment job fails with `AccessDenied` or `UnauthorizedOperation`

## First Checks

```bash
./scripts/check-aws-identity.sh
```

Confirm:

- exact principal ARN used by the job
- denied action
- denied resource ARN
- whether the error includes an explicit deny
- whether the job assumes a role before deployment

## Likely Causes

- deployment role lacks a new action required by the change
- resource ARN is too narrow
- trust policy blocks the CI identity from assuming the role
- permissions boundary blocks an otherwise allowed action
- Organizations SCP blocks the account or OU

## Fix

Add the narrowest permission that matches the failed action and resource. If the deployment needs a broad permission temporarily, document the reason and remove it after the rollout

## Follow-up

Keep IAM changes in the same review path as deployment changes when a release needs new AWS API access
