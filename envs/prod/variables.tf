variable "project"         { type = string  default = "smartdiag" }
variable "environment"     { type = string  default = "prod" }
variable "aws_region"      { type = string  default = "ap-south-1" }
variable "ami_id"          { type = string  description = "Ubuntu 22.04 LTS AMI" }
variable "key_name"        { type = string  description = "EC2 key pair name" }
variable "allowed_ssh_cidr"{ type = string  default = "0.0.0.0/0" }
