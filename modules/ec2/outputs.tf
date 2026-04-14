output "instance_ips" {
  description = "Public IP addresses of the provisioned instances"
  value = {
    for instance in aws_instance.nodes :
    instance.tags["Name"] => instance.public_ip
  }
}
