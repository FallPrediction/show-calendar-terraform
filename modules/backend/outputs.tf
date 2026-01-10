output "aws_iam_role_deploy_name" {
  description = "Name of the deploy IAM role."
  value       = aws_iam_role.deploy.name
}

output "aws_iam_role_deploy_arn" {
  description = "Arn of the deploy IAM role."
  value       = aws_iam_role.deploy.arn
}

output "vpc_id" {
  value = aws_vpc.vpc.id
}

output "public_subnet_ids" {
  description = "IDs of public subnets"
  value       = [aws_subnet.public1.id, aws_subnet.public2.id]
}

output "ec2_ids" {
  description = "IDs of EC2 instances"
  value       = [aws_instance.app.id, aws_instance.app2.id]
}
