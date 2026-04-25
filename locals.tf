locals {
  managed_by  = "terraform"
  bucket_name = join("-", [var.project_name, var.environment, var.bucket_suffix])

  common_tags = {
    Environment = var.environment
    Project     = var.project_name
    ManagedBy   = local.managed_by
  }
}