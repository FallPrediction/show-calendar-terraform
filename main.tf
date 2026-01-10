terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.2"
    }
  }

  required_version = ">= 1.9"
}

provider "aws" {
  alias  = "ap-south-1"
  region = "ap-south-1"

  default_tags {
    tags = {
      Creator     = "FallPrediction"
      Environment = "Test"
      Service     = "Souflair"
    }
  }
}
provider "aws" {
  alias  = "us-east-1"
  region = "us-east-1"

  default_tags {
    tags = {
      Creator     = "FallPrediction"
      Environment = "Test"
      Service     = "Souflair Frontend CloudFront"
    }
  }
}

module "backend" {
  source = "./modules/backend"

  public_key = var.public_key

  providers = {
    aws = aws.ap-south-1
  }
}

module "alb" {
  source = "./modules/alb"

  public_subnet_ids        = module.backend.public_subnet_ids
  vpc_id                   = module.backend.vpc_id
  ec2_ids                  = module.backend.ec2_ids

  providers = {
    aws = aws.ap-south-1
  }

  depends_on = [
    module.backend
  ]
}
