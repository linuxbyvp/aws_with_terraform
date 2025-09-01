variable "region" {
    type = string
    default = "us-east-1"
}


variable "bucket_name" {
    description = "S3 bucket to store terraform state"
    type = string
    default = "sonu-terraform-state-dev"
}


variable "lock_table_name" {
    description = "DynamoDB table for state locking"
    type = string
    default = "terraform-state-locks"
}