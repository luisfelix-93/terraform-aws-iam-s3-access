mock_provider "aws" {}

run "verify_iam_role_defaults" {
  command = plan

  variables {
    bucket_arn  = "arn:aws:s3:::test-loki-logs-bucket"
    environment = "test"
  }

  assert {
    condition     = aws_iam_role.loki_ec2_role.name == "loki-ec2-s3-access-role"
    error_message = "IAM role name must default to loki-ec2-s3-access-role"
  }

  assert {
    condition     = aws_iam_instance_profile.loki_instance_profile.name == "loki-ec2-s3-access-role-profile"
    error_message = "IAM instance profile name must end with -profile"
  }

  assert {
    condition     = aws_iam_role.loki_ec2_role.tags["Environment"] == "test"
    error_message = "IAM role tag Environment does not match input"
  }

  assert {
    condition     = aws_iam_role.loki_ec2_role.tags["ManagedBy"] == "Terraform"
    error_message = "IAM role must have ManagedBy = Terraform tag"
  }
}

run "verify_custom_iam_role_name" {
  command = plan

  variables {
    role_name   = "custom-loki-role"
    bucket_arn  = "arn:aws:s3:::prod-loki-logs-bucket"
    environment = "prod"
  }

  assert {
    condition     = aws_iam_role.loki_ec2_role.name == "custom-loki-role"
    error_message = "IAM role name should match custom input"
  }

  assert {
    condition     = aws_iam_policy.loki_s3_policy.name == "custom-loki-role-policy"
    error_message = "IAM policy name should derive from role_name"
  }

  assert {
    condition     = aws_iam_instance_profile.loki_instance_profile.name == "custom-loki-role-profile"
    error_message = "IAM instance profile name should derive from role_name"
  }
}
