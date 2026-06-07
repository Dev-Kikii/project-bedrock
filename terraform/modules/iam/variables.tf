variable "dev_user_name" {
  description = "Developer IAM user name"
  type        = string
  default     = "bedrock-dev-view"
}

variable "dev_user_password" {
  description = "Console password for dev user"
  type        = string
  sensitive   = true
}

variable "bucket_name" {
  description = "S3 assets bucket name"
  type        = string
}
