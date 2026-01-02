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

module "acm" {
  source = "./modules/acm"

  acm_domain_name = var.acm_domain_name
  host_zone_id    = var.host_zone_id

  providers = {
    aws = aws.us-east-1
  }
}

module "frontend" {
  source = "./modules/frontend"

  acm_domain_name          = var.acm_domain_name
  # host_zone_id             = var.host_zone_id
  aws_acm_certificate_arn  = module.acm.aws_acm_certificate_arn
  frontend_revision_bucket = var.frontend_revision_bucket
  # alb_dns_name             = module.alb.alb_dns_name
  # cloudfront_custom_header = var.cloudfront_custom_header

  providers = {
    aws = aws.ap-south-1
  }

  depends_on = [
    module.acm,
  ]
}

module "deploy" {
  source = "./modules/deploy"

  aws_account_id = var.aws_account_id
  github_org = var.github_org
  # github_repository = var.github_repository
  frontend_revision_bucket = var.frontend_revision_bucket

  providers = {
    aws = aws.ap-south-1
  }
}
