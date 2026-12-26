variable "name_prefix" {
  type = string
}
variable "cluster_name" {
  type = string
}
variable "private_subnet_ids" {
  type = list(string)
}
variable "kubernetes_version" {
  type    = string
  default = "1.31"
}
variable "node_instance_types" {
  type    = list(string)
  default = ["m6i.large"]
}
variable "node_desired_size" {
  type    = number
  default = 2
}
variable "node_min_size" {
  type    = number
  default = 1
}
variable "node_max_size" {
  type    = number
  default = 10
}
variable "karpenter_version" {
  type    = string
  default = "1.0.0"
}
