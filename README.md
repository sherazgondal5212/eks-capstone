# AWS EKS DevOps Capstone

```mermaid
flowchart LR
  Dev[git push] --> GHA[GitHub Actions]
  GHA --> Scan[Checkov + Trivy]
  Scan --> ECR[Amazon ECR]
  GHA -->|OIDC, manual deploy| EKS[Amazon EKS]
  ECR --> EKS
  TF[Terraform, S3 state] --> EKS
  EKS --> Mon[Prometheus + Grafana]
```

## Verified on 2026-12-28
- Terraform: VPC, 2 public subnets, EKS, 2 managed nodes
- GitHub Actions with OIDC (no stored AWS keys): scan, build, push, deploy
- Trivy: 9 HIGH findings fixed. Checkov: 0 failed, 8 documented skips
- App: 2 replicas, non-root, health probes
- Alert WebReplicasLow tested (firing)

## Manual prerequisites
S3 state bucket, ECR repository, GitHub OIDC provider and IAM role,
AWS_ROLE_ARN secret, `demo` namespace.
Monitoring: Helm chart kube-prometheus-stack, then `monitoring/alert.yaml`.

## Practice-only trade-offs
Public API endpoint and public subnets (no NAT gateway), no VPC flow logs.
Production should use private nodes and restricted API access.
