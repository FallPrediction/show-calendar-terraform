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
  value       = aws_subnet.private1.id
}

output "nat_public_ip" {
  description = "Public IP address of NAT"
  value       = aws_eip.nat_ip.public_ip
}
