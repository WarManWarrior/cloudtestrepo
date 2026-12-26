output "redis_endpoint" {
  value = var.enable_redis ? aws_elasticache_replication_group.redis[0].primary_endpoint_address : null
}
output "postgres_endpoint" {
  value = var.enable_postgres ? aws_db_instance.postgres[0].address : null
}
output "mongodb_endpoint" {
  value = var.enable_mongodb ? aws_docdb_cluster.mongo[0].endpoint : null
}
