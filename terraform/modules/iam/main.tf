# Developer IAM User
resource "aws_iam_user" "dev" {
  name = var.dev_user_name

  tags = {
    Project = "karatu-2025-capstone"
  }
}

# Console access password
resource "aws_iam_user_login_profile" "dev" {
  user                    = aws_iam_user.dev.name
  password_reset_required = false
  password_length         = 16

  lifecycle {
    ignore_changes = [password]
  }
}

# Programmatic access
resource "aws_iam_access_key" "dev" {
  user = aws_iam_user.dev.name
}

# Attach ReadOnlyAccess managed policy
resource "aws_iam_user_policy_attachment" "readonly" {
  user       = aws_iam_user.dev.name
  policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
}

# Custom S3 policy for asset uploads
resource "aws_iam_user_policy" "s3_upload" {
  name = "${var.dev_user_name}-s3-policy"
  user = aws_iam_user.dev.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:GetObject",
          "s3:ListBucket"
        ]
        Resource = [
          "arn:aws:s3:::${var.bucket_name}",
          "arn:aws:s3:::${var.bucket_name}/*"
        ]
      }
    ]
  })
}
