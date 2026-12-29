variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Alc-Project"
  type        = string
  default     = "terraform-lab"
}

variable "vpc_cidr" {
  description = "ALC VPC block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "my ALC public subject"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "my ALC private subject"
  type        = string
  default     = "10.0.2.0/24"
}

variable "Availability_zone" {
  description = "Avalability Zone"
  type        = string
  default     = "ap-south-1a"
}

variable "instance_type" {
  description = "EC2 Instance Type"
  type        = string
  default     = "t3.micro"
}

variable "ssh_allowed_cidr" {
  description = "Public IPv4 CIDR Allowed to SSH"
  type        = string
}
