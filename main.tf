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
}

module "rds" {
  source = "./modules/rds"

  vpc_id      = module.backend.vpc_id
  db_password = var.db_password

  providers = {
    aws = aws.ap-south-1
  }

  depends_on = [
    module.backend
  ]
}

module "frontend" {
  source = "./modules/frontend"

  acm_domain_name          = var.acm_domain_name
  host_zone_id             = var.host_zone_id
  aws_acm_certificate_arn  = module.acm.aws_acm_certificate_arn
  frontend_revision_bucket = var.frontend_revision_bucket
  alb_dns_name             = module.alb.alb_dns_name
  cloudfront_custom_header = var.cloudfront_custom_header

  providers = {
    aws = aws.ap-south-1
  }

  depends_on = [
    module.acm,
    module.backend
  ]
}

module "deploy" {
  source = "./modules/deploy"

  backend_revision_bucket  = var.backend_revision_bucket
  aws_iam_role_deploy_name = module.backend.aws_iam_role_deploy_name
  aws_iam_role_deploy_arn  = module.backend.aws_iam_role_deploy_arn
  aws_account_id           = var.aws_account_id
  github_org               = var.github_org
  github_repository        = var.github_repository
  github_branch            = var.github_branch
  frontend_revision_bucket = var.frontend_revision_bucket

  providers = {
    aws = aws.ap-south-1
  }

  depends_on = [
    module.backend
  ]
}

module "alb" {
  source = "./modules/alb"

  public_subnet_ids        = module.backend.public_subnet_ids
  vpc_id                   = module.backend.vpc_id
  public_security_group_id = module.backend.public_security_group_id
  ec2_ids                  = module.backend.ec2_ids
  acm_domain_name          = var.acm_domain_name
  host_zone_id             = var.host_zone_id
  cloudfront_custom_header = var.cloudfront_custom_header

  providers = {
    aws = aws.ap-south-1
  }

  depends_on = [
    module.backend
  ]
}
