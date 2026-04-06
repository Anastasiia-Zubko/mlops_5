provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name               = var.cluster_name
  kubernetes_version = "1.31"

  endpoint_public_access  = true
  endpoint_private_access = false

  vpc_id     = var.vpc_id
  subnet_ids = var.subnet_ids

  eks_managed_node_groups = {
    cpu_nodes = {
      ami_type = "AL2_x86_64"
      instance_types = ["t3.small"]
      capacity_type  = "ON_DEMAND"

      min_size     = 1
      max_size     = 2
      desired_size = 1

      labels = {
        workload = "cpu"
      }

      tags = {
        NodeGroup = "cpu"
      }
    }

    gpu_nodes = {
      ami_type = "AL2_x86_64"
      instance_types = ["t3.small"]
      capacity_type  = "ON_DEMAND"

      min_size     = 1
      max_size     = 2
      desired_size = 1

      labels = {
        workload = "gpu"
      }

      tags = {
        NodeGroup = "gpu"
      }
    }
  }

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}