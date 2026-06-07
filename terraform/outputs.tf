output "cluster_endpoint" {
  description = "EKS cluster endpoint"
  value       = module.eks.cluster_endpoint
}

output "cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.cluster_name
}

output "region" {
  description = "AWS region"
  value       = var.region
}

output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "assets_bucket_name" {
  description = "S3 assets bucket name"
  value       = module.s3_lambda.bucket_name
}

output "cluster_certificate_authority_data" {
  description = "Cluster CA data"
  value       = module.eks.cluster_certificate_authority_data
}

output "dev_user_access_key_id" {
  description = "Access Key ID for bedrock-dev-view"
  value       = module.iam.dev_access_key_id
  sensitive   = true
}

output "dev_user_secret_access_key" {
  description = "Secret Access Key for bedrock-dev-view"
  value       = module.iam.dev_secret_access_key
  sensitive   = true
}

output "dev_user_console_login_url" {
  description = "AWS Console login URL for dev user"
  value       = "https://${data.aws_caller_identity.current.account_id}.signin.aws.amazon.com/console"
}

output "dev_user_console_username" {
  description = "Console username"
  value       = var.dev_user_name
}

output "mysql_endpoint" {
  description = "RDS MySQL endpoint"
  value       = module.rds.mysql_endpoint
}

output "postgres_endpoint" {
  description = "RDS PostgreSQL endpoint"
  value       = module.rds.postgres_endpoint
}

output "alb_dns_name" {
  description = "ALB DNS name for the retail app"
  value = "deployed via kubectl"
}
