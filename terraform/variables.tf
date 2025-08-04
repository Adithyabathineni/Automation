variable "resource_group_name" {
  description = "The name of the resource group to create resources in."
  type        = string
  default     = "n3734-rg"
}

variable "location" {
  description = "The Azure region where resources will be created."
  type        = string
  default     = "East US"
}

variable "vm_size" {
  description = "The size of the VM."
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "The username for the VMs."
  type        = string
  default     = "n3734"
}

variable "public_key_path" {
  description = "The path to the public SSH key for the VMs."
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "private_key_path" {
  description = "The path to the private SSH key for the VMs."
  type        = string
  default     = "~/.ssh/id_rsa"
}

variable "storage_account_name" {
  description = "The name of the storage account for backend and other storage needs."
  type        = string
  default     = "n3734storage"
}

variable "tags" {
  description = "A map of tags to apply to the resources."
  type        = map(string)
  default     = {}
}
