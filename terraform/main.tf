module "vpc" {
  source = "./modules/vpc"
  vpc_name   = var.vpc_name
  cidr_block = "10.0.0.0/16"
  azs        = slice(data.aws_availability_zones.available.names, 0, 2)
}

module "iam" {
  source = "./modules/iam"
  dev_user_name     = var.dev_user_name
  dev_user_password = var.dev_user_password
  bucket_name       = "bedrock-assets-${var.student_id}"
}

module "eks" {
  source = "./modules/eks"
  cluster_name       = var.cluster_name
  vpc_id             = module.vpc.vpc_id
  private_subnet_ids = module.vpc.private_subnet_ids
  dev_user_arn       = module.iam.dev_user_arn
}

module "rds" {
  source = "./modules/rds"
  vpc_id               = module.vpc.vpc_id
  database_subnet_ids  = module.vpc.database_subnet_ids
  db_subnet_group_name = module.vpc.db_subnet_group_name
  eks_sg_id            = module.eks.node_security_group_id
  db_username          = var.db_username
  db_password          = var.db_password
}

module "dynamodb" {
  source = "./modules/dynamodb"
}

module "s3_lambda" {
  source = "./modules/s3-lambda"
  bucket_name = "bedrock-assets-${var.student_id}"
}

module "observability" {
  source = "./modules/observability"
  cluster_name = module.eks.cluster_name
}

provider "kubernetes" {
  host                   = module.eks.cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks.cluster_certificate_authority_data)
  token                  = data.aws_eks_cluster_auth.cluster.token
}

provider "helm" {
  kubernetes {
    host                   = module.eks.cluster_endpoint
    cluster_ca_certificate = base64decode(module.eks.cluster_certificate_authority_data)
    token                  = data.aws_eks_cluster_auth.cluster.token
  }
}

data "aws_eks_cluster_auth" "cluster" {
  name = module.eks.cluster_name
}

# Kubernetes resources deployed via kubectl instead
