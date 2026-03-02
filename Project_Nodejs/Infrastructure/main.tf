module "vpc" {
  source     = "./modules/vpc"
  cidr_block = var.vpc_cidr
}

module "ecr" {
  source          = "./modules/ecr"
  repository_name = var.ecr_repo_name
}

module "eks" {
  source              = "./modules/eks"
  cluster_name        = var.cluster_name
  subnet_ids          = module.vpc.private_subnet_ids
  vpc_id              = module.vpc.vpc_id
}