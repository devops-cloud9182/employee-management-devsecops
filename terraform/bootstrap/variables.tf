
variable "resource_group_name" {
  description = "Resource group for Terraform remote state"
  type        = string
  default     = "rg-employee-tfstate"
}

variable "location" {
  description = "Azure region for Terraform state resources"
  type        = string
  default     = "centralindia"
}

variable "storage_account_name" {
  description = "Globally unique Azure Storage Account name"
  type        = string
  default     = "stempdevsecopsstate"
}

variable "container_name" {
  description = "Blob container for Terraform state"
  type        = string
  default     = "tfstate"
}