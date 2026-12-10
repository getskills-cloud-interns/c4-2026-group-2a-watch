terraform {
  required_version = "~> 1.9"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.60"
    }

  }
backend "s3" {
    bucket         = "group3-tfstate-801750395002"   # YOUR bucket
    key            = "infra/terraform.tfstate"
    region         = "eu-west-1"
    profile        = "myaccount"
  #dynamodb_table  = "group3-tflock"                 # YOUR table
    use_lockfile   = true
    encrypt        = true
  }
}

# infra/versions.tf - add this INSIDE the existing terraform { } block
 
#terraform {
  #required_version = "~> 1.9"
 
  
 
  #required_providers {
   # aws = { source = "hashicorp/aws", version = "~> 5.60" }
  #}
#}