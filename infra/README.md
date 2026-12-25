# CloudForge Terraform bundle

Generated for `run-1583c644` (fastapi, tier1_native).

- Environments: dev, staging, prod under `infra/environments/`.
- Modules: network, edge, compute, data, observability.
- Data toggles: redis=False engine=redis, postgres=False, mongodb=False.
- State backend is a commented S3+DynamoDB placeholder. Run
  `terraform init -backend=false` for static validation only.
- Karpenter NodePool/EC2NodeClass are standalone YAML under
  `infra/modules/compute/karpenter/`; they are not `kubernetes_manifest`
  resources so offline `terraform validate` works.
- This bundle is statically validated, not provisioned by default CI.
