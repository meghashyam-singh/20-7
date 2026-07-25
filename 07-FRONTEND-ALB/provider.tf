terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.55.0"
    }
  }
  backend "s3" {
    bucket = "20-7"
    region = "us-east-1"
    key = "20-7-frontend-alb"
    use_lockfile = true
    encrypt = true
  }
}

provider "aws" {
  region = "us-east-1"
}