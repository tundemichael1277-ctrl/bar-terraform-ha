variable "ami" {
  description = "This AMI ID will be use for the instance"
  type        = string
  default     = "ami-011c04cb040289c2a"

}

variable "instance_type" {
  description = "The instance type to be use "
  type        = string
  default     = "t2.micro"

}

variable "key_name" {
  description = "The kay pair for ssh access"
  type        = string
  default     = "mine"

}

variable "vpc_id" {
  description = "The VPC ID to use for this instance"
  type        = string
  default     = "vpc-06d940850c06f1ea6"

}

variable "environment" {
  description = "The environment for the instance (e.g, dev, qa, prod)"
  type        = string
  default     = "dev"

}