variable "aws_region" {
  description = "AWS Region cho Learner Lab"
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR block cho VPC"
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block cho Public Subnet"
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block cho Private Subnet"
  default     = "10.0.2.0/24"
}

variable "ami_id" {
  description = "AMI ID cho EC2 (Ubuntu 22.04 LTS us-east-1)"
  default     = "ami-0c7217cdde317cfec" 
}