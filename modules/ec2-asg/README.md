# Module: ec2-asg

Reusable EC2 compute module with an Amazon Linux 2023 launch template, IMDSv2,
encrypted root volume, SSM role and Auto Scaling Group.

## Resources

- `aws_iam_role`
- `aws_iam_instance_profile`
- `aws_launch_template`
- `aws_autoscaling_group`

## Usage

```hcl
module "ec2_asg" {
  source = "../../modules/ec2-asg"

  name               = "tfaws-dev-app"
  subnet_ids         = module.vpc.private_subnet_ids
  security_group_ids = [aws_security_group.app.id]
  target_group_arns  = [module.alb.target_group_arn]
  instance_type      = "t3.micro"
  user_data          = file("${path.module}/user-data.sh")
  tags               = { Environment = "dev" }
}
```
