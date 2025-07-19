terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.4"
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

module "media" {
  source = "./modules/media"

  app_media_bucket = var.app_media_bucket

  providers = {
    aws = aws.ap-south-1
  }
}

module "backend" {
  source = "./modules/backend"

  public_key = var.public_key

  providers = {
    aws = aws.ap-south-1
  }

  depends_on = [
    module.media
  ]
}

module "deploy" {
  source = "./modules/deploy"

  backend_revision_bucket  = var.backend_revision_bucket
  aws_iam_role_deploy_name = module.backend.aws_iam_role_deploy_name
  aws_iam_role_deploy_arn  = module.backend.aws_iam_role_deploy_arn

  providers = {
    aws = aws.ap-south-1
  }

  depends_on = [
    module.backend
  ]
}
