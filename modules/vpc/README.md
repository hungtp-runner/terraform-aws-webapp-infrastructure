# Module: vpc

Reusable VPC foundation with public/private subnets, Internet Gateway, NAT
Gateway and route tables.

## Resources

- `aws_vpc`
- `aws_subnet` (public + private, multi-AZ)
- `aws_internet_gateway`
- `aws_nat_gateway`
- `aws_eip`
- `aws_route_table` + `aws_route_table_association`

## Usage

```hcl
module "vpc" {
  source = "../../modules/vpc"

  name                 = "tfaws-dev"
  vpc_cidr             = "10.20.0.0/16"
  availability_zones   = ["ap-southeast-1a", "ap-southeast-1b"]
  public_subnet_cidrs  = ["10.20.1.0/24", "10.20.2.0/24"]
  private_subnet_cidrs = ["10.20.11.0/24", "10.20.12.0/24"]
  tags                 = { Environment = "dev" }
}
```
