variable "resource_group_name" {
  type        = string
  description = "Resource group name"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "vnet_name" {
  type        = string
  description = "Virtual network name"
}

variable "address_space" {
  type        = list(string)
  description = "VNet address space"
}

variable "frontend_subnet_name" {
  type        = string
  description = "Frontend subnet name"
}

variable "frontend_subnet_prefix" {
  type        = list(string)
  description = "Frontend subnet prefix"
}

variable "backend_subnet_name" {
  type        = string
  description = "Backend subnet name"
}

variable "backend_subnet_prefix" {
  type        = list(string)
  description = "Backend subnet prefix"
}

variable "frontend_nsg_name" {
  type        = string
  description = "Frontend NSG name"
}

variable "backend_nsg_name" {
  type        = string
  description = "Backend NSG name"
}
