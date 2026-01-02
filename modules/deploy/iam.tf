data "aws_iam_policy_document" "github_action_credential" {
  statement {
    principals {
      type        = "Federated"
      identifiers = ["arn:aws:iam::${var.aws_account_id}:oidc-provider/token.actions.githubusercontent.com"]
    }

    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }

    condition {
      test     = "ForAnyValue:StringLike"
      variable = "token.actions.githubusercontent.com:sub"
      values   = ["repo:${var.github_org}/*:*"]
    }

    actions = [
      "sts:AssumeRoleWithWebIdentity",
    ]
  }
}

data "aws_iam_policy_document" "github_action_s3" {
  statement {
    effect = "Allow"
    actions = [
      "s3:ListBucket",
    ]
    resources = [
      "arn:aws:s3:::${var.frontend_revision_bucket}",
    ]
  }
  statement {
    effect = "Allow"
    actions = [
      "s3:DeleteObject",
      "s3:GetObject",
      "s3:PutObject",
    ]
    resources = [
      "arn:aws:s3:::${var.frontend_revision_bucket}/*",
    ]
  }
}

resource "aws_iam_role" "github_action_credential" {
  name               = "github_action_credential"
  assume_role_policy = data.aws_iam_policy_document.github_action_credential.json
}

resource "aws_iam_openid_connect_provider" "default" {
  url = "https://token.actions.githubusercontent.com"

  client_id_list = [
    "sts.amazonaws.com",
  ]
}

resource "aws_iam_role_policy" "github_action_s3" {
  role   = aws_iam_role.github_action_credential.name
  policy = data.aws_iam_policy_document.github_action_s3.json
}
