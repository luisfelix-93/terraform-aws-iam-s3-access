# terraform-aws-iam-s3-access

Módulo Terraform para criação de IAM Role, Policy e Instance Profile com acesso a um bucket S3.

## Recursos Criados

| Recurso | Descrição |
|---------|-----------|
| `aws_iam_role` | Role EC2 com AssumeRole para `ec2.amazonaws.com` |
| `aws_iam_policy` | Policy com permissões S3 (List, Get, Put, Delete) |
| `aws_iam_role_policy_attachment` | Vincula policy à role |
| `aws_iam_instance_profile` | Instance Profile para associar à EC2 |

## Uso

```hcl
module "iam_roles" {
  source      = "git::https://github.com/luisfelix-93/terraform-aws-iam-s3-access.git?ref=v1.0.0"
  role_name   = "loki-ec2-s3-role-prod"
  bucket_arn  = "arn:aws:s3:::my-loki-bucket"
  environment = "prod"
}
```

## Variáveis de Entrada

| Nome | Tipo | Default | Descrição |
|------|------|---------|-----------|
| `role_name` | `string` | `loki-ec2-s3-access-role` | Nome da IAM Role |
| `bucket_arn` | `string` | — | ARN do bucket S3 de destino |
| `environment` | `string` | `prod` | Nome do ambiente |

## Outputs

| Nome | Descrição |
|------|-----------|
| `instance_profile_name` | Nome do Instance Profile para vincular à EC2 |
| `role_arn` | ARN da IAM Role |

## Permissões S3 Concedidas

```text
s3:ListBucket        → no bucket
s3:GetBucketLocation → no bucket
s3:PutObject         → objetos no bucket
s3:GetObject         → objetos no bucket
s3:DeleteObject      → objetos no bucket
```

## Requisitos

| Nome | Versão |
|------|--------|
| Terraform | >= 1.5.0 |
| AWS Provider | ~> 5.0 |

## Licença

MIT
