locals {
  name = "${var.project_name}-${var.environment}"
}
module "network" {
  source = "../../modules/network"
  name = local.name
  vpc_cidr = var.vpc_cidr
  availability_zones = var.availability_zones
}
module "security" {
  source = "../../modules/security"
  name = local.name
}
module "eks" {
  source = "../../modules/eks"
  name = local.name
  kubernetes_version = var.kubernetes_version
  private_subnet_ids = module.network.private_subnet_ids
  node_instance_types = var.node_instance_types
  node_desired_size = var.node_desired_size
  node_min_size = var.node_min_size
  node_max_size = var.node_max_size
}
module "observability" {
  source = "../../modules/observability"
  name = local.name
  cluster_name = module.eks.cluster_name
}
module "backup" {
  source = "../../modules/backup"
  name = local.name
  kms_key_arn = module.security.kms_key_arn
}