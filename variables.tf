variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "eu-central-1"
}

variable "project_name" {
  description = "Prefix for all resource names"
  type        = string
  default     = "aws-terraform-vpc-ec2"
}
