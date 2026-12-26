# CloudForge Terraform bundle

Generated for `cloudtestrepo` (fastapi, tier2_universal).

- Environments: dev, staging, prod under `infra/environments/`.
- Modules: network, edge, compute, data, observability.
- Data toggles: redis=False engine=redis, postgres=False, mongodb=False.
- State is kept in S3. The CD workflow passes the bucket, region and lock
  table from repository variables; use `terraform init -backend=false` for
  static validation without an AWS account.
- Pull requests are always checked. The plan is added once `AWS_ROLE_ARN`,
  `AWS_REGION` and `TF_STATE_BUCKET` are set as repository variables.
- Nothing is created on merge. Start the `CloudForge CD` workflow by hand to
  apply; an EKS cluster and its NAT gateways are billed while they exist.
- Karpenter NodePool/EC2NodeClass are standalone YAML under
  `infra/modules/compute/karpenter/`; they are not `kubernetes_manifest`
  resources so offline `terraform validate` works.
- This bundle is statically validated, not provisioned by default CI.
