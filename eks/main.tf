data "terraform_remote_state" "vpc" {
  backend = "local"
  config = { path = "../vpc/terraform.tfstate" }
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 19.0"

  cluster_name    = "mlops-eks"
  cluster_version = "1.31"

  cluster_endpoint_public_access = true

  vpc_id     = data.terraform_remote_state.vpc.outputs.vpc_id
  subnet_ids = data.terraform_remote_state.vpc.outputs.private_subnets

  eks_managed_node_groups = {
    cpu_nodes = {
      instance_types = ["t3.micro"] # Free Tier [cite: 170]
      min_size = 1
      max_size = 2
      desired_size = 1
    }
    gpu_nodes = {
      instance_types = ["t3.micro"]
      min_size = 1
      max_size = 2
      desired_size = 1
      labels = { role = "gpu" }
    }
  }
}