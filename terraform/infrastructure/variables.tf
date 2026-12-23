
variable "resource_group_name" {
  description = "Resource group for Employee Management infrastructure"
  type        = string
  default     = "rg-employee-devsecops"
}

variable "location" {
  description = "Azure deployment region"
  type        = string
  default     = "centralindia"
}

variable "environment" {
  description = "Project environment"
  type        = string
  default     = "devsecops"
}

variable "name_prefix" {
  description = "Prefix used for Azure resource names"
  type        = string
  default     = "employee"
}

variable "kubernetes_version" {
  description = "AKS Kubernetes version"
  type        = string
  default     = "1.36"
}

variable "node_count" {
  description = "Initial number of AKS worker nodes"
  type        = number
  default     = 2
}

variable "node_vm_size" {
  description = "AKS worker node VM size"
  type        = string
  default     = "Standard_D2s_v6"
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)

  default = {
    project     = "EmployeeManagement"
    managed_by  = "Terraform"
    environment = "DevSecOps"
  }
}
