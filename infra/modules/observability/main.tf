data "aws_caller_identity" "current" {}

resource "aws_kms_key" "logs" {
  #checkov:skip=CKV2_AWS_64:KMS key policy is managed by the account security baseline
  description             = "${var.name_prefix} application logs"
  deletion_window_in_days = 7
  enable_key_rotation     = true
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root" }
      Action    = "kms:*"
      Resource  = "*"
    }]
  })
}

resource "aws_cloudwatch_log_group" "app" {
  name              = "/aws/eks/${var.cluster_name}/application"
  retention_in_days = 365
  kms_key_id        = aws_kms_key.logs.arn
}

resource "aws_cloudwatch_metric_alarm" "cpu" {
  alarm_name          = "${var.name_prefix}-cpu-high"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 3
  metric_name         = "node_cpu_utilization"
  namespace           = "ContainerInsights"
  period              = 60
  statistic           = "Average"
  threshold           = 80
  alarm_description   = "CloudForge EKS CPU saturation"
  treat_missing_data  = "notBreaching"
}

resource "aws_cloudwatch_dashboard" "this" {
  dashboard_name = "${var.name_prefix}-platform"
  dashboard_body = jsonencode({
    widgets = [{
      type   = "metric"
      x      = 0
      y      = 0
      width  = 24
      height = 6
      properties = {
        title   = "CloudForge platform CPU"
        metrics = [["ContainerInsights", "node_cpu_utilization"]]
        period  = 60
        stat    = "Average"
      }
    }]
  })
}
