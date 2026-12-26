variable "name_prefix" {
  type = string
}
variable "vpc_id" {
  type = string
}
variable "public_subnet_ids" {
  type = list(string)
}
variable "certificate_arn" {
  type = string
}
variable "hostname" {
  type = string
}
variable "container_port" {
  type    = number
  default = 8000
}
variable "health_path" {
  type    = string
  default = "/healthz"
}
variable "waf_rate_limit" {
  type    = number
  default = 2000
}
variable "enable_deletion_protection" {
  type    = bool
  default = true
}
variable "tags" {
  type    = map(string)
  default = {}
}
