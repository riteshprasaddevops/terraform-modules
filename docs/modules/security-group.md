# Security Group Module

## Overview

This Terraform module creates an AWS Security Group and manages inbound and outbound traffic rules.

It uses the AWS VPC Security Group Rule resources to configure network access.

## Resources Created

| Resource | Description |
|---|---|
| aws_security_group | Creates the Security Group |
| aws_vpc_security_group_ingress_rule | Creates inbound rules |
| aws_vpc_security_group_egress_rule | Creates outbound rules |

## Input Variables

### sg_name

- Type: string
- Description: Name of the Security Group.

### vpc_id

- Type: string
- Description: ID of the VPC where the Security Group will be created.

### ingress_rules

- Type: map(object)
- Description: Defines multiple inbound traffic rules.

Each ingress rule contains:

| Attribute | Type | Description |
|---|---|---|
| description | string | Rule description |
| from_port | number | Starting port |
| to_port | number | Ending port |
| protocol | string | Protocol such as tcp or udp |
| cidr | string | Allowed IPv4 CIDR range |

## Output Values

### security_group_id

Returns the ID of the created AWS Security Group.

## Usage Example

```hcl
module "security_group" {
  source = "./modules/security-group"

  sg_name = "web-server-sg"
  vpc_id  = "vpc-xxxxxxxx"

  ingress_rules = {
    ssh = {
      description = "Allow SSH"
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr        = "YOUR_PUBLIC_IP/32"
    }

    http = {
      description = "Allow HTTP"
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr        = "0.0.0.0/0"
    }

    https = {
      description = "Allow HTTPS"
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr        = "0.0.0.0/0"
    }
  }
}

output "security_group_id" {
  value = module.security_group.security_group_id
}
```

## How It Works

1. Terraform creates the Security Group in the specified VPC.
2. The `for_each` loop creates each inbound rule from the ingress_rules map.
3. An outbound rule allows all IPv4 traffic.
4. Terraform returns the Security Group ID.

## Security Considerations

- Avoid allowing SSH from `0.0.0.0/0`.
- Restrict inbound access to trusted IP addresses.
- Review outbound traffic requirements before deployment.
- Use the correct VPC ID.

## Deployment Commands

```bash
terraform init
terraform validate
terraform plan
terraform apply
```