variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for worker nodes"
  type        = list(string)
}

variable "dev_user_arn" {
  description = "ARN of the developer IAM user"
  type        = string
}

variable "dev_user_name" {
  description = "Name of the developer IAM user"
  type        = string
  default     = "bedrock-dev-view"
}
