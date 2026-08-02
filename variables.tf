variable "role_name" {
  description = "Nome da IAM Role para o servidor EC2 do Loki"
  type        = string
  default     = "loki-ec2-s3-access-role"
}

variable "bucket_arn" {
  description = "ARN do bucket S3 onde os logs serão gravados"
  type        = string
}

variable "environment" {
  description = "Nome do ambiente"
  type        = string
  default     = "prod"
}
