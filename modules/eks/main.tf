data "aws_subnet" "selected" {
  id = var.private_subnet_ids[0]
}
module "eks" {
  source = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"
  cluster_name = var.name
  cluster_version = var.kubernetes_version
  cluster_endpoint_public_access = false
  cluster_endpoint_private_access = true
  vpc_id = data.aws_subnet.selected.vpc_id
  subnet_ids = var.private_subnet_ids
  control_plane_subnet_ids = var.private_subnet_ids
  eks_managed_node_groups = {
    system = {
      name = "${var.name}-system"
      instance_types = var.node_instance_types
      min_size = var.node_min_size
      max_size = var.node_max_size
      desired_size = var.node_desired_size
      capacity_type = "ON_DEMAND"
    }
  }
}