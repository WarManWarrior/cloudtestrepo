output "cluster_name" { value = aws_eks_cluster.this.name }
output "cluster_endpoint" { value = aws_eks_cluster.this.endpoint }
output "oidc_provider_arn" { value = aws_iam_openid_connect_provider.this.arn }
output "node_role_arn" { value = aws_iam_role.node.arn }
output "karpenter_role_arn" { value = aws_iam_role.karpenter.arn }
