resource "aws_kms_key" "tfstate" {
  count                   = var.enable_kms ? 1 : 0
  description             = "${var.project_name} Terraform state encryption key"
  deletion_window_in_days = 7

  tags = {
    Name    = "${var.project_name}-tfstate-kms"
    Project = var.project_name
  }
}

resource "aws_kms_alias" "tfstate" {
  count         = var.enable_kms ? 1 : 0
  name          = "alias/${var.project_name}-tfstate-key"
  target_key_id = aws_kms_key.tfstate[0].key_id
}