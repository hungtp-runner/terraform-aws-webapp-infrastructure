output "vpc_id" {
  description = "Dev VPC ID"
  value       = module.vpc.vpc_id
}

output "alb_dns_name" {
  description = "Dev application load balancer DNS name"
  value       = module.alb.dns_name
}

output "autoscaling_group_name" {
  description = "Dev Auto Scaling Group name"
  value       = module.ec2_asg.autoscaling_group_name
}
