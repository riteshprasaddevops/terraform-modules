
# VPC Module

## Overview

This Terraform module creates an AWS Virtual Private Cloud (VPC) with a public subnet and internet connectivity.

It creates the following infrastructure:

- VPC
- Public Subnet
- Internet Gateway
- Public Route Table
- Route Table Association

## Resources Created

| Resource | Description |
|---|---|
| aws_vpc | Creates the VPC |
| aws_subnet | Creates a public subnet |
| aws_internet_gateway | Provides internet connectivity |
| aws_route_table | Creates a public route table |
| aws_route_table_association | Associates the route table with the subnet |

## Input Variables

| Variable | Type | Description |
|---|---|---|
| vpc_cidr | string | CIDR block for the VPC |
| subnet_cidr | string | CIDR block for the public subnet |
| vpc_name | string | Name of the VPC |
| availability_zone | string | Availability Zone for the subnet |

## Output Values

### vpc_id

Returns the ID of the created VPC.

### subnet_id

Returns the ID of the created public subnet.

## Usage Example

```hcl
module "vpc" {
  source = "./modules/vpc"

  vpc_cidr         = "10.0.0.0/16"
  subnet_cidr     = "10.0.1.0/24"
  vpc_name        = "terraform-vpc"
  availability_zone = "ap-south-2a"
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "subnet_id" {
  value = module.vpc.subnet_id
}
```

Change the Availability Zone according to your AWS region.

## How It Works

1. Terraform creates a VPC using the configured CIDR block.
2. DNS support and DNS hostnames are enabled.
3. A public subnet is created inside the VPC.
4. Automatic public IP assignment is enabled for subnet instances.
5. An Internet Gateway is attached to the VPC.
6. A public route table is created.
7. A default route (0.0.0.0/0) directs internet-bound traffic to the Internet Gateway.
8. The route table is associated with the public subnet.
9. Terraform returns the VPC ID and subnet ID.

## Network Architecture

```text
                 Internet
                    |
             Internet Gateway
                    |
             Public Route Table
                    |
              Public Subnet
                    |
                   VPC
```

## Security Considerations

- Restrict inbound traffic using Security Groups.
- Avoid exposing SSH (port 22) to the entire internet.
- Use Network ACLs where additional subnet-level controls are required.
- Only assign public IP addresses when necessary.
- This module does not create a NAT Gateway or private subnet.

## Deployment Commands

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

## Destroy Resources

```bash
terraform destroy
```
