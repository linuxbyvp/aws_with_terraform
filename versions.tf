terraform {
    required_version = ">= 1.12.2"
    required_providers {
        aws = {
        source = "hashicorp/aws"
        version = ">= 5.0"
        }
    }
    # NOTE: Backend config is supplied via -backend-config=envs/<env>/backend.hcl
    backend "s3" {}
}