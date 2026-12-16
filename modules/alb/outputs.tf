output "security_group_id" {
  description = "ALB security group ID"
  value       = aws_security_group.this.id
}

output "target_group_arn" {
  description = "Application target group ARN"
  value       = aws_lb_target_group.this.arn
}

output "dns_name" {
  description = "ALB DNS name"
  value       = aws_lb.this.dns_name
}
