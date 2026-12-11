
variable "vpc_cidr" {
  type = string
}

variable "subnet_cidr" {
  type = string
}

variable "vpc_name" {
  type = string
}

variable "availability_zone" {
  type = string
}

variable "sg_name" {
  type = string
}

variable "ingress_rules" {
  type = map(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr        = string
  }))
}

variable "ami_id" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "key_name" {
  type = string
}

variable "instance_name" {
  type = string
}

variable "volume_size" {
  type = number
}
