output "bucket_name" {
  description = "S3 assets bucket name"
  value       = aws_s3_bucket.assets.id
}

output "bucket_arn" {
  description = "S3 assets bucket ARN"
  value       = aws_s3_bucket.assets.arn
}

output "lambda_function_arn" {
  description = "Lambda function ARN"
  value       = aws_lambda_function.asset_processor.arn
}
