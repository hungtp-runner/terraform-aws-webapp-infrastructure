variable "name" {
  description = "Name prefix for compute resources"
  type        = string
}

variable "subnet_ids" {
  description = "Private subnet IDs for the Auto Scaling Group"
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security groups attached to instances"
  type        = list(string)
}

variable "target_group_arns" {
  description = "Target groups registered with the Auto Scaling Group"
  type        = list(string)
  default     = []
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "Optional AMI ID; defaults to the latest Amazon Linux 2023 AMI"
  type        = string
  default     = null
}

variable "user_data" {
  description = "User data script for the launch template"
  type        = string
  default     = ""
}

variable "min_size" {
  description = "Minimum ASG size"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "Maximum ASG size"
  type        = number
  default     = 2
}

variable "desired_capacity" {
  description = "Desired ASG capacity"
  type        = number
  default     = 1
}

variable "tags" {
  description = "Additional resource tags"
  type        = map(string)
  default     = {}
}
