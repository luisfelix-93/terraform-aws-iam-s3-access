resource "aws_iam_role" "loki_ec2_role" {
  name = var.role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_iam_policy" "loki_s3_policy" {
  name        = "${var.role_name}-policy"
  description = "Permite leitura, escrita e exclusao de objetos no bucket S3 do Loki"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:ListBucket",
          "s3:GetBucketLocation"
        ]
        Resource = var.bucket_arn
      },
      {
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:GetObject",
          "s3:DeleteObject"
        ]
        Resource = "${var.bucket_arn}/*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "loki_attach" {
  role       = aws_iam_role.loki_ec2_role.name
  policy_arn = aws_iam_policy.loki_s3_policy.arn
}

resource "aws_iam_instance_profile" "loki_instance_profile" {
  name = "${var.role_name}-profile"
  role = aws_iam_role.loki_ec2_role.name
}
