// Subnet variables
variable "subnet_cidr" {
  description = "CIDR block for the subnet"
  type        = string
}

variable "vpc_id" {
  description = "CIDR block for the subnet"
  type        = string
}

variable "subnet_availability_zone" {
  description = "availability zone for the subnet"
  type        = string
}

variable "map_public_ip_on_launch" {
  description = "mapping public ip on launch for the subnet"
  type        = bool
  default     = true
}

variable "subnet_name" {
  type = string
}