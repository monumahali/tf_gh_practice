terraform {
#   required_version = "1.15.6" 
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.49.0"
    }
  }
   
#   backend "s3" {
#     bucket = "monus3tfbucket"
#     key    = "myfolder/terraform.tfstate"
#     region = "us-east-1"
#     dynamodb_table = "tftable"
#   }

}

