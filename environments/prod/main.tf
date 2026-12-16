terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Environment = var.environment
      Project     = "terraform-aws-infrastructure"
      ManagedBy   = "terraform"
    }
  }
}

locals {
  # Keep AWS resource names within ALB/target-group length limits.
  name_prefix = "tfaws-${var.environment}"
  common_tags = {
    Environment = var.environment
    Project     = var.project_name
    ManagedBy   = "terraform"
  }

  app_user_data = join("\n", [
    "#!/bin/bash",
    "set -euxo pipefail",
    "mkdir -p /opt/portfolio-app",
    "printf '%s\\n' '<html><body><h1>Terraform AWS Infrastructure</h1><p>Environment: prod</p></body></html>' >/opt/portfolio-app/index.html",
    "nohup python3 -m http.server 8080 --directory /opt/portfolio-app >/var/log/portfolio-app.log 2>&1 &",
  ])
}

module "vpc" {
  source = "../../modules/vpc"

  name                 = local.name_prefix
  vpc_cidr             = "10.30.0.0/16"
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = ["10.30.1.0/24", "10.30.2.0/24"]
  private_subnet_cidrs = ["10.30.11.0/24", "10.30.12.0/24"]
  enable_nat_gateway   = var.enable_nat_gateway
  tags                 = local.common_tags
}

module "alb" {
  source = "../../modules/alb"

  name       = "${local.name_prefix}-alb"
  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.public_subnet_ids
  tags       = local.common_tags
}

resource "aws_security_group" "app" {
  name        = "${local.name_prefix}-app"
  description = "Allow application traffic only from the ALB"
  vpc_id      = module.vpc.vpc_id

  ingress {
    description     = "Application traffic from ALB"
    from_port       = 8080
    to_port         = 8080
    protocol        = "tcp"
    security_groups = [module.alb.security_group_id]
  }

  egress {
    description = "Outbound traffic for updates and AWS APIs"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, { Name = "${local.name_prefix}-app-sg" })
}

module "ec2_asg" {
  source = "../../modules/ec2-asg"

  name               = "${local.name_prefix}-app"
  subnet_ids         = module.vpc.private_subnet_ids
  security_group_ids = [aws_security_group.app.id]
  target_group_arns  = [module.alb.target_group_arn]
  instance_type      = var.instance_type
  min_size           = 2
  max_size           = 4
  desired_capacity   = 2
  user_data          = local.app_user_data
  tags               = local.common_tags
}
