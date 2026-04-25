variable "environment" {
  description = "Deployment environment name. Allowed values are dev and prod."
  type        = string

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "The environment value must be either \"dev\" or \"prod\"."
  }
}

variable "project_name" {
  description = "Project name used as part of resource naming and tagging."
  type        = string
}

variable "region" {
  description = "AWS region where resources will be created."
  type        = string
  default     = "us-east-1"
}

variable "bucket_suffix" {
  description = "Suffix appended to the bucket name, such as uploads or assets."
  type        = string
}