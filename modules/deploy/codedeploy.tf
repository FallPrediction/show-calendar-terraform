resource "aws_codedeploy_app" "app" {
  compute_platform = "Server"
  name             = "souflair"
}

resource "aws_codedeploy_deployment_group" "backend" {
  app_name              = aws_codedeploy_app.app.name
  deployment_group_name = "backend"
  service_role_arn      = var.aws_iam_role_deploy_arn

  ec2_tag_set {
    ec2_tag_filter {
      key   = "Name"
      type  = "KEY_AND_VALUE"
      value = "souflair"
    }
  }
}
