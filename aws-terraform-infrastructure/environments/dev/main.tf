terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

locals {
  environment = "dev"
  common_tags = {
    Environment = local.environment
    ManagedBy   = "Terraform"
    Project     = "Core-Infrastructure"
  }
}

module "vpc" {
  source = "../../modules/vpc"

  environment          = local.environment
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
  single_nat_gateway   = true
  common_tags          = local.common_tags
}

module "iam" {
  source = "../../modules/iam"

  environment = local.environment
  common_tags = local.common_tags
}

module "ec2" {
  source = "../../modules/ec2"

  environment                = local.environment
  vpc_id                     = module.vpc.vpc_id
  public_subnet_id           = module.vpc.public_subnet_ids[0]
  iam_instance_profile_name = module.iam.bastion_instance_profile_name
  instance_type              = "t3.micro"
  common_tags                = local.common_tags
}

module "eks" {
  source = "../../modules/eks"

  environment            = local.environment
  vpc_id                 = module.vpc.vpc_id
  public_subnet_ids      = module.vpc.public_subnet_ids
  private_subnet_ids     = module.vpc.private_subnet_ids
  cluster_role_arn       = module.iam.eks_cluster_role_arn
  node_role_arn          = module.iam.eks_node_role_arn
  enable_public_endpoint = true
  node_capacity_type     = "ON_DEMAND"
  node_instance_types    = ["t3.medium"]

  scaling_config = {
    desired_size = 2
    min_size     = 1
    max_size     = 3
  }

  common_tags = local.common_tags
}
