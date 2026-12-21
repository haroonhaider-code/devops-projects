# Input variables. Override in terraform.tfvars; keep secrets out of Git.
variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "availability_zone" {
  description = "Availability Zone for the public subnet"
  type        = string
  default     = "us-east-1a"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance (Amazon Linux 2023 in us-east-1; change per region)"
  type        = string
  default     = "ami-0c101f26f147fa7fd"
}

variable "key_name" {
  description = "Name of an existing EC2 key pair for SSH access"
  type        = string
  # No default on purpose: set it in terraform.tfvars
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to SSH in, e.g. 203.0.113.10/32 (your IP only)"
  type        = string
  # No default on purpose: never open SSH to the world
}
