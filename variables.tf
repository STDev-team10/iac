variable "aws_region" {
  description = "AWS region to deploy the instance into"
  type        = string
  default     = "ap-northeast-2"
}

variable "name" {
  description = "Name tag for the EC2 instance"
  type        = string
  default     = "low-cost-ec2"
}

variable "instance_type" {
  description = "Instance type. t4g.nano is usually one of the lowest-cost general-purpose options."
  type        = string
  default     = "t4g.nano"
}
