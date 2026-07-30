variable "cidr_block" {
  description = "VPC CIDR block"
  type        = string
}

variable "az_count" {
  description = "Number of availability zones to deploy into (1-3)"
  type = number
  default = 2
  
  validation {
    condition     = var.az_count >= 1 && var.az_count <= 3
    error_message = "az_count must be between 1 and 3."
  }
}

variable "tags" {
  description = "Tags to apply"
  type = map(string)
  default = {}
}