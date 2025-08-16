output "rds_endpoint" {
  value       = module.rds.rds_endpoint
}

output "nat_public_ip" {
  value       = module.backend.nat_public_ip
}
