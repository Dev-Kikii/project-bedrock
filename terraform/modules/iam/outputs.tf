output "dev_user_arn" {
  description = "ARN of the developer IAM user"
  value       = aws_iam_user.dev.arn
}

output "dev_user_name" {
  description = "Name of the developer IAM user"
  value       = aws_iam_user.dev.name
}

output "dev_access_key_id" {
  description = "Access Key ID for dev user"
  value       = aws_iam_access_key.dev.id
}

output "dev_secret_access_key" {
  description = "Secret Access Key for dev user"
  value       = aws_iam_access_key.dev.secret
  sensitive   = true
}

output "dev_console_password" {
  description = "Console password for dev user"
  value       = aws_iam_user_login_profile.dev.password
  sensitive   = true
}
