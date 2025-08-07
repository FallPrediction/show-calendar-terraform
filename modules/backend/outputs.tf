output "aws_iam_role_deploy_name" {
  description = "Name of the deploy IAM role."
  value       = aws_iam_role.deploy.name
}

output "aws_iam_role_deploy_arn" {
  description = "Arn of the deploy IAM role."
  value       = aws_iam_role.deploy.arn
}

output "aws_iam_role_deploy_id" {
  description = "Id of the deploy IAM role."
  value       = aws_iam_role.deploy.id
}

output "vpc_id" {
  value       = aws_vpc.vpc.id
}

output "subnet_id" {
  value       = aws_subnet.private.id
}

output "security_group_id" {
  value       = aws_security_group.private.id
}
