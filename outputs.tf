output "instance_ips" {
  description = "Public IP addresses of the DevOps tools instances"
  value       = module.devops.instance_ips
}
