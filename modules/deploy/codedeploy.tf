resource "aws_codedeploy_app" "backend" {
  compute_platform = "Server"
  name             = "abackendpp"
}

resource "aws_codedeploy_deployment_group" "backend" {
  app_name              = aws_codedeploy_app.backend.name
  deployment_group_name = "backend"
  service_role_arn      = var.aws_iam_role_deploy_arn

  ec2_tag_set {
    ec2_tag_filter {
      key   = "Name"
      type  = "KEY_AND_VALUE"
      value = "app_server"
    }
  }
}
