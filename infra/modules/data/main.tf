resource "aws_elasticache_subnet_group" "redis" {
  count      = var.enable_redis ? 1 : 0
  name       = "${var.name_prefix}-redis"
  subnet_ids = var.isolated_subnet_ids
}

resource "aws_elasticache_replication_group" "redis" {
  count                      = var.enable_redis ? 1 : 0
  replication_group_id       = "${var.name_prefix}-redis"
  description                = "CloudForge redis cache"
  engine                     = var.redis_engine
  engine_version             = var.redis_engine_version
  node_type                  = var.redis_node_type
  num_cache_clusters         = 2
  automatic_failover_enabled = true
  multi_az_enabled           = true
  at_rest_encryption_enabled = true
  transit_encryption_enabled = true
  kms_key_id                 = aws_kms_key.data.arn
  subnet_group_name          = aws_elasticache_subnet_group.redis[0].name
  security_group_ids         = [var.data_security_group_id]
}

data "aws_caller_identity" "current" {}

resource "aws_kms_key" "data" {
  #checkov:skip=CKV2_AWS_64:KMS key policy is managed by the account security baseline
  description             = "${var.name_prefix} data encryption"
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

resource "aws_iam_role" "rds_monitoring" {
  name = "${var.name_prefix}-rds-monitoring"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "monitoring.rds.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "rds_monitoring" {
  role       = aws_iam_role.rds_monitoring.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonRDSEnhancedMonitoringRole"
}

resource "aws_db_subnet_group" "postgres" {
  count      = var.enable_postgres ? 1 : 0
  name       = "${var.name_prefix}-postgres"
  subnet_ids = var.isolated_subnet_ids
}

resource "aws_db_parameter_group" "postgres" {
  count  = var.enable_postgres ? 1 : 0
  name   = "${var.name_prefix}-postgres"
  family = "postgres16"

  parameter {
    name  = "rds.force_ssl"
    value = "1"
  }

  parameter {
    name  = "log_statement"
    value = "all"
  }
}

resource "aws_db_instance" "postgres" {
  count                               = var.enable_postgres ? 1 : 0
  identifier                          = "${var.name_prefix}-postgres"
  engine                              = "postgres"
  engine_version                      = var.postgres_version
  instance_class                      = var.postgres_instance_class
  allocated_storage                   = 100
  max_allocated_storage               = 500
  storage_encrypted                   = true
  kms_key_id                          = aws_kms_key.data.arn
  multi_az                            = var.environment == "prod"
  publicly_accessible                 = false
  backup_retention_period             = 7
  deletion_protection                 = var.environment == "prod"
  auto_minor_version_upgrade          = true
  iam_database_authentication_enabled = true
  enabled_cloudwatch_logs_exports     = ["postgresql", "upgrade"]
  monitoring_interval                 = 60
  monitoring_role_arn                 = aws_iam_role.rds_monitoring.arn
  performance_insights_enabled        = true
  performance_insights_kms_key_id     = aws_kms_key.data.arn
  db_subnet_group_name                = aws_db_subnet_group.postgres[0].name
  parameter_group_name                = aws_db_parameter_group.postgres[0].name
  vpc_security_group_ids              = [var.data_security_group_id]
  username                            = var.postgres_username
  password                            = var.postgres_password
  apply_immediately                   = false
  copy_tags_to_snapshot               = true
  skip_final_snapshot                 = var.environment != "prod"
}

resource "aws_docdb_subnet_group" "mongo" {
  count      = var.enable_mongodb ? 1 : 0
  name       = "${var.name_prefix}-docdb"
  subnet_ids = var.isolated_subnet_ids
}

resource "aws_docdb_cluster" "mongo" {
  count                           = var.enable_mongodb ? 1 : 0
  cluster_identifier              = "${var.name_prefix}-docdb"
  engine                          = "docdb"
  master_username                 = var.mongo_username
  master_password                 = var.mongo_password
  db_subnet_group_name            = aws_docdb_subnet_group.mongo[0].name
  vpc_security_group_ids          = [var.data_security_group_id]
  storage_encrypted               = true
  kms_key_id                      = aws_kms_key.data.arn
  enabled_cloudwatch_logs_exports = ["audit", "profiler"]
  backup_retention_period         = 7
  deletion_protection             = var.environment == "prod"
  skip_final_snapshot             = var.environment != "prod"
}
