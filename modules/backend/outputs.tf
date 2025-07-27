output "aws_iam_role_deploy_name" {
  description = "Name of the deploy IAM role."
  value       = aws_iam_role.deploy.name
}

output "aws_iam_role_deploy_arn" {
  description = "Arn of the deploy IAM role."
  value       = aws_iam_role.deploy.arn
}

output "app_server_public_ip" {
  description = "Public IP address of App server"
  value       = aws_eip.app_ip.public_ip
}

output "vpc_id" {
  value       = aws_vpc.vpc.id
}
