output "instance_profile_name" {
  description = "Nome do IAM Instance Profile para ser vinculado a EC2"
  value       = aws_iam_instance_profile.loki_instance_profile.name
}

output "role_arn" {
  description = "ARN da IAM Role"
  value       = aws_iam_role.loki_ec2_role.arn
}
