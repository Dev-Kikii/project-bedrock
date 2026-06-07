variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "project-bedrock-cluster"
}

variable "vpc_name" {
  description = "VPC name tag"
  type        = string
  default     = "project-bedrock-vpc"
}

variable "app_namespace" {
  description = "Kubernetes app namespace"
  type        = string
  default     = "retail-app"
}

variable "student_id" {
  description = "Your student ID for unique S3 bucket naming"
  type        = string
  default     = "alt-soe-025-3622"
}

variable "db_username" {
  description = "Database master username"
  type        = string
  default     = "bedrockadmin"
}

variable "db_password" {
  description = "Database master password"
  type        = string
  sensitive   = true
  default     = "Bedrock123!"
}

variable "dev_user_name" {
  description = "Developer IAM user name"
  type        = string
  default     = "bedrock-dev-view"
}

variable "dev_user_password" {
  description = "Console password for dev user"
  type        = string
  sensitive   = true
  default     = "DevPassword123!"
}
