bucket         = "sonu-terraform-state-dev"     # S3 bucket name (unique per env)
key            = "terraform.tfstate"          # Path to state file inside bucket
region         = "us-east-1"                  # AWS region
dynamodb_table = "terraform-state-locks"        # DynamoDB table for state locking
encrypt        = true                         # Enable server-side encryption (AES-256 or KMS)
