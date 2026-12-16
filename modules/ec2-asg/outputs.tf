output "autoscaling_group_name" {
  description = "Auto Scaling Group name"
  value       = aws_autoscaling_group.this.name
}

output "launch_template_id" {
  description = "Launch template ID"
  value       = aws_launch_template.this.id
}

output "iam_role_name" {
  description = "EC2 IAM role name"
  value       = aws_iam_role.this.name
}
