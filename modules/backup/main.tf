resource "aws_backup_vault" "this" {
  name = "${var.name}-backup-vault"
  encryption_key_arn = var.kms_key_arn
}
resource "aws_backup_plan" "daily" {
  name = "${var.name}-daily-backup"
  rule {
    rule_name = "daily"
    target_vault_name = aws_backup_vault.this.name
    schedule = "cron(0 19 ? * * *)"
    lifecycle {
      delete_after = 35
    }
  }
}