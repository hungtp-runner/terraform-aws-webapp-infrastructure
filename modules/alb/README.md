# Module: alb

Reusable public Application Load Balancer with an HTTP listener, target group,
health check and dedicated security group.

## Resources

- `aws_lb`
- `aws_lb_target_group`
- `aws_lb_listener`
- `aws_security_group`

## Usage

```hcl
module "alb" {
  source = "../../modules/alb"

  name       = "tfaws-dev-alb"
  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.public_subnet_ids
  tags       = { Environment = "dev" }
}
```
