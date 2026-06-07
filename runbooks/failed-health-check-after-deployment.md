# Failed Health Check After Deployment

## Signal

Deployment finished, but the load balancer target group reports unhealthy targets

## First Checks

```bash
aws elbv2 describe-target-health --target-group-arn TARGET_GROUP_ARN
./scripts/http-smoke.sh https://app.example.com/health 200
```

## Investigation Order

1. target health reason code
2. application process is listening on the expected port
3. health check path and status code matcher
4. target group port and protocol
5. security group from load balancer to target
6. NACL rules on request and response paths
7. route table and subnet placement
8. recent image, config, or secret changes

## Fix

Roll back if user traffic is affected and the cause is not obvious. Keep deeper debugging on a replacement task or instance

## Follow-up

Store the health check path, port, and expected status near the service deployment config so they are reviewed with code changes
