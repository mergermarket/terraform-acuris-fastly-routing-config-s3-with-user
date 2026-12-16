output "user_name" {
  description = "Name of the IAM user with read access to the bucket"
  value       = aws_iam_user.user.name
}

output "user_arn" {
  description = "ARN of the IAM user with read access to the bucket"
  value       = aws_iam_user.user.arn
}

output "access_key_id_secret_arn" {
  description = "ARN of the Secrets Manager secret holding the access key id"
  value       = aws_secretsmanager_secret.access_key_id.arn
}

output "secret_access_key_secret_arn" {
  description = "ARN of the Secrets Manager secret holding the secret access key"
  value       = aws_secretsmanager_secret.secret_access_key.arn
}
