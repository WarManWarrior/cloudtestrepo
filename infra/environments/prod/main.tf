provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "cloudforge"
      Environment = var.environment
      ManagedBy   = "cloudforge"
    }
  }
}

module "network" {
  source             = "../../modules/network"
  name_prefix        = var.name_prefix
  vpc_cidr           = var.vpc_cidr
  single_nat_gateway = false
}

module "edge" {
  source            = "../../modules/edge"
  name_prefix       = var.name_prefix
  vpc_id            = module.network.vpc_id
  public_subnet_ids = module.network.public_subnet_ids
  certificate_arn   = var.certificate_arn
  hostname          = var.hostname
  container_port    = var.container_port
  health_path       = var.health_path
}

module "compute" {
  source              = "../../modules/compute"
  name_prefix         = var.name_prefix
  cluster_name        = var.cluster_name
  private_subnet_ids  = module.network.private_subnet_ids
  node_instance_types = ["m6i.xlarge"]
  node_max_size       = 50
}

module "data" {
  source                 = "../../modules/data"
  name_prefix            = var.name_prefix
  environment            = var.environment
  isolated_subnet_ids    = module.network.isolated_subnet_ids
  data_security_group_id = var.data_security_group_id
  enable_redis           = false
  redis_engine           = "redis"
  enable_postgres        = false
  enable_mongodb         = false
  postgres_password      = var.postgres_password
  mongo_password         = var.mongo_password
}

module "observability" {
  source       = "../../modules/observability"
  name_prefix  = var.name_prefix
  cluster_name = module.compute.cluster_name
}
