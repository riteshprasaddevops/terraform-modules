# EC2 Module

## Overview

This Terraform module provisions an Amazon EC2 instance using the AWS provider.

It supports configurable AMI, instance type, subnet, security groups, SSH key pair, and root EBS volume size.

The instance is configured with a public IP address and a GP3 root volume.

## Resources Created

| Resource | Description |
|---|---|
| aws_instance | Creates an EC2 instance |
| root_block_device | Configures the root EBS volume |

## Input Variables

| Variable | Type | Description |
|---|---|---|
| ami_id | string | AMI ID used to launch the instance |
| instance_type | string | EC2 instance type |
| subnet_id | string | Subnet where the instance is launched |
| security_group_ids | list(string) | List of Security Group IDs |
| key_name | string | Existing EC2 SSH key pair name |
| instance_name | string | Name tag for the EC2 instance |
| volume_size | number | Root EBS volume size in GB |

## Output Values

### instance_id

Returns the ID of the created EC2 instance.

### public_ip

Returns the public IPv4 address of the EC2 instance.

## Usage Example

```hcl
module "ec2" {
  source = "./modules/ec2"

  ami_id            = "ami-xxxxxxxx"
  instance_type     = "t3.micro"
  subnet_id         = "subnet-xxxxxxxx"
  security_group_ids = ["sg-xxxxxxxx"]
  key_name          = "my-key"
  instance_name     = "terraform-ec2"
  volume_size       = 20
}

output "instance_id" {
  value = module.ec2.instance_id
}

output "public_ip" {
  value = module.ec2.public_ip
}
```

Replace the example AMI, subnet, security group, and key pair with resources from your AWS account.

## How It Works

1. Terraform selects the specified AMI.
2. The EC2 instance launches in the specified subnet.
3. The configured Security Groups are attached.
4. The SSH key pair is associated with the instance.
5. A public IP address is associated with the instance.
6. A GP3 root EBS volume is created with the requested size.
7. Terraform returns the instance ID and public IP.

## Security Considerations

- Use trusted Security Groups.
- Restrict SSH access to trusted IP addresses.
- Protect your private SSH key.
- Review public IP exposure requirements.
- Use an appropriate EC2 instance type.
- Encrypt EBS volumes where required by your security policy.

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
