variable "name_prefix" {
  type = string
}
variable "environment" {
  type = string
}
variable "isolated_subnet_ids" {
  type = list(string)
}
variable "data_security_group_id" {
  type = string
}
variable "enable_redis" {
  type    = bool
  default = false
}
variable "redis_engine" {
  type    = string
  default = "redis"
}
variable "redis_engine_version" {
  type    = string
  default = "7.1"
}
variable "redis_node_type" {
  type    = string
  default = "cache.t4g.small"
}
variable "enable_postgres" {
  type    = bool
  default = false
}
variable "postgres_version" {
  type    = string
  default = "16.3"
}
variable "postgres_instance_class" {
  type    = string
  default = "db.t4g.medium"
}
variable "postgres_username" {
  type    = string
  default = "cloudforge"
}
variable "postgres_password" {
  type      = string
  sensitive = true
}
variable "enable_mongodb" {
  type    = bool
  default = false
}
variable "mongo_username" {
  type    = string
  default = "cloudforge"
}
variable "mongo_password" {
  type      = string
  sensitive = true
}
