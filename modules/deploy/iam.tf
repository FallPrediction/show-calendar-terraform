data "aws_iam_policy" "codedeploy" {
  name = "AWSCodeDeployRole"
}

resource "aws_iam_role_policy_attachment" "codedeploy" {
  role       = var.aws_iam_role_deploy_name
  policy_arn = data.aws_iam_policy.codedeploy.arn
}
