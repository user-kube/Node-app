resource "aws_ssm_parameter" "db_password" {
  name        = "/app/db_password"
  type        = "SecureString"
  value       = "supersecret"
  key_id      = "alias/my-kms-key"
}
