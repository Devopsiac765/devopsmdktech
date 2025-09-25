output "instance_ids" {
  description = "IDs of EC2 instances"
  value       = [for instance in aws_instance.this : instance.id]
}

output "public_ips" {
  description = "Public IPs of EC2 instances"
  value       = [for instance in aws_instance.this : instance.public_ip]
}
