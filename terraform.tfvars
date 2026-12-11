
vpc_cidr          = "10.0.0.0/16"
subnet_cidr       = "10.0.1.0/24"
vpc_name          = "terraform-vpc"
availability_zone = "us-west-2a"

sg_name = "terraform-sg"

ingress_rules = {
  ssh = {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr        = "0.0.0.0/0"
  }

  http = {
    description = "HTTP access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr        = "0.0.0.0/0"
  }

  https = {
    description = "HTTPS access"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr        = "0.0.0.0/0"
  }
}

ami_id        = "ami-07c8d811e6ed3823c"
instance_type = "t3.micro"
key_name      = "terraform-key"
instance_name = "terraform-modules"
volume_size   = 8
