terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.18.0"
    }
  }
  backend "s3" {
    # 1. S3 State Storage Configuration
    
    # REQUIRED: The name of the S3 bucket where the state file will be saved.
    # This must be globally unique across all AWS accounts.
    bucket = "ganesh-lab-demo" 
    
    # REQUIRED: The path/key for the state file inside the S3 bucket.
    # Use a clear, hierarchical path (e.g., environment/service/terraform.tfstate).
    key    = "expenxe-vpc-key"
    
    # REQUIRED: The AWS region where the S3 bucket and DynamoDB table are deployed.
    region = "us-east-1"
    
    # OPTIONAL BUT RECOMMENDED: Enables server-side encryption for the state file.
    encrypt = true
    
    # 2. DynamoDB State Locking Configuration
    
    # REQUIRED: The name of the DynamoDB table used for state locking.
    # This table MUST have a Partition Key named 'LockID' (String type).
    dynamodb_table = "remote-state-lock" 
  }
}


provider "aws" {
  # Configuration options
  region= "us-east-1"
}

 