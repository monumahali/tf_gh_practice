# terraform {
# #   required_version = "1.15.6" 
#   required_providers {
#     aws = {
#       source  = "hashicorp/aws"
#       version = "6.49.0"
#     }
#   }
   
#   backend "s3" {
#     bucket = "monus3tfbucket"
#     key    = "myfolder/terraform.tfstate"
#     region = "us-east-1"
#     dynamodb_table = "tftable"
#   }

# }

# provider "aws" {
# region       = "us-east-1"
# }

# provider "aws" {
# region       = "ap-south-1"
# alias        = "mumbai_aws"
# }

# From resource block 
# resource "aws_vpc" "terra-vpc" {
#   cidr_block       = "10.0.0.0/16"
#   instance_tenancy = "default"
#   provider         = aws.mumbai_aws
#   count            = 5
#   tags = {
#     Name = "my_vpc-${count.index}"
#   }
# }

# resource "aws_vpc" "mumbai-vpc" {
#   cidr_block       = "10.0.0.0/16"
#   instance_tenancy = "default"
#   provider         = aws.mumbai_aws

#   tags = {
#     Name = "mumbai-vpc"
#   }
# }

resource "aws_vpc" "my-tf-gh-vpc" {
  cidr_block = "11.1.0.0/16"

  tags = {
    Name = "my-tf-gh-vpc"
  }

  # lifecycle {
  #   create_before_destroy = true
  # }
}



# Create VPC
# resource "aws_vpc" "my_vpc" {
#   cidr_block = "11.0.0.0/16"

#   tags = {
#     Name = "my-vpc"
#   }

#   # lifecycle {
#   #   create_before_destroy = true
#   # }
# }


# resource "aws_subnet" "pubsub" {
#   vpc_id     = aws_vpc.terra-vpc.id
#   cidr_block = "10.0.1.0/24"

#   tags = {
#     Name = "vpc-public-subnet"
#   }
# }

# resource "aws_subnet" "prisub" {
#   vpc_id     = aws_vpc.terra-vpc.id
#   cidr_block = "10.0.2.0/24"

#   tags = {
#     Name = "vpc-private-subnet"
#   }
# }


# Create Subnet inside VPC
# resource "aws_subnet" "a_subnet" {
#   vpc_id     = aws_vpc.my_vpc.id
#   cidr_block = "10.0.1.0/24"

#   tags = {
#     Name = "subnet-a"
#   }
# }

# Create Subnet inside VPC
# resource "aws_subnet" "b_subnet" {
#   vpc_id     = aws_vpc.my_vpc.id
#   cidr_block = "10.0.2.0/24"

#   tags = {
#     Name = "subnet-b"
#   }
# }


# resource "aws_s3_bucket" "mys3-bucket" {
# #   bucket = "my-tf-test-bucket"
#   for_each = {
#     dev = "monu-bucket-1"
#     uat = "monu-bucket-2"
#   }

#   bucket = "${each.key}-${each.value}"

#   tags = {
#     Name        = "${each.key}-${each.value}"
#     Environment = "${each.key}-1"
#     eachvalue   = each.value
#   }
# }


# Create EC2 instance inside subnet
# resource "aws_instance" "my_ec2" {
#   ami           = "ami-0c02fb55956c7d316"
#   instance_type = "t3.micro"
#   # subnet_id     = aws_subnet.a_subnet.id
#   subnet_id     = aws_subnet.b_subnet.id
  

#   # depends_on = [aws_subnet.a_subnet]
#   depends_on = [aws_subnet.b_subnet]

#   lifecycle {
#     create_before_destroy = true
#   }

#   tags = {
#     Name = "my-ec2-instance"
#   }
# }

