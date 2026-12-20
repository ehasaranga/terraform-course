terraform {
  # Assumes s3 bucket and dynamo DB table already set up
  # See /code/03-basics/aws-backend
  backend "s3" {
    bucket         = "devops-directive-tf-state"
    key            = "06-organization-and-modules/consul/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-locking"
    encrypt        = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.75"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

############################################################
##
## NOTE: if you are deploying this in your production setup
## follow the instructions in the github repo on how to modify
## deploying with the defaults here as an example of the power
## of modules.
##
## REPO: https://registry.terraform.io/modules/hashicorp/consul/aws/0.11.0
##
############################################################
# Local copy of hashicorp/consul/aws v0.11.0, patched for AWS provider v6
module "consul_cluster" {
  source = "./modules/consul"

  cluster_name = "demo"
  vpc_id       = "vpc-default-us-east-1"
  num_servers  = 5
  num_clients  = 3
}
