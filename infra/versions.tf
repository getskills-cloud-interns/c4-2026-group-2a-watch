Terraform {
  required_version = "~> 1.9"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.60"
    }

  }

}

# infra/versions.tf - add this INSIDE the existing terraform { } block
 

#terraform {
  #required_version = "~> 1.9"
 
  
 
  #required_providers {
   # aws = { source = "hashicorp/aws", version = "~> 5.60" }
  #}
#}
