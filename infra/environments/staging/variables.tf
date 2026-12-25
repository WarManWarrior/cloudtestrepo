variable "aws_region" {
  type    = string
  default = "us-east-1"
}
variable "environment" {
  type    = string
  default = "staging"
}
variable "name_prefix" {
  type    = string
  default = "cloudforge-staging"
}
variable "vpc_cidr" {
  type    = string
  default = "10.40.0.0/16"
}
variable "cluster_name" {
  type    = string
  default = "cloudforge-staging"
}
variable "hostname" {
  type    = string
  default = "app.example.com"
}
variable "certificate_arn" {
  type    = string
  default = "arn:aws:acm:us-east-1:000000000000:certificate/placeholder"
}
variable "container_port" {
  type    = number
  default = 8000
}
variable "health_path" {
  type    = string
  default = "/health"
}
variable "data_security_group_id" {
  type    = string
  default = "sg-placeholder"
}
variable "postgres_password" {
  type      = string
  sensitive = true
  default   = ""
}
variable "mongo_password" {
  type      = string
  sensitive = true
  default   = ""
}
