variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "ap-southeast-1"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "prod"
}

variable "project_name" {
  description = "Project name used in resource names and tags"
  type        = string
  default     = "terraform-aws-infrastructure"
}

variable "availability_zones" {
  description = "Availability Zones for the prod environment"
  type        = list(string)
  default     = ["ap-southeast-1a", "ap-southeast-1b"]
}

variable "instance_type" {
  description = "EC2 instance type for the prod ASG"
  type        = string
  default     = "t3.micro"
}

variable "enable_nat_gateway" {
  description = "Create NAT gateway for private subnet egress"
  type        = bool
  default     = true
}
