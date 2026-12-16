output "vpc_id" {
  description = "Prod VPC ID"
  value       = module.vpc.vpc_id
}

output "alb_dns_name" {
  description = "Prod application load balancer DNS name"
  value       = module.alb.dns_name
}

output "autoscaling_group_name" {
  description = "Prod Auto Scaling Group name"
  value       = module.ec2_asg.autoscaling_group_name
}
