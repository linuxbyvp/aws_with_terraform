variable "project" {
    description = "Project name for tagging"
    type = string
    default = "tf-aws-advanced"
}


variable "environment" {
    description = "Environment name (dev|stage|prod)"
    type = string
    default = "dev"
}


variable "region" {
    description = "AWS region"
    type = string
    default = "us-east-1"
}


# Network defaults (can be overridden per env via tfvars later)
variable "vpc_cidr" {
    type = string
    default = "10.10.0.0/16"
}


variable "az_count" {
    description = "Number of AZs to use"
    type = number
    default = 2
}


variable "single_nat_gateway" {
    description = "Use a single NAT Gateway (cost saver for dev)"
    type = bool
    default = true
}