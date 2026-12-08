output "bastion_instance_id" {
  value       = aws_instance.bastion.id
  description = "Instance ID of the Bastion host"
}

output "bastion_public_ip" {
  value       = aws_instance.bastion.public_ip
  description = "Public IP address assigned to the Bastion host"
}

output "bastion_security_group_id" {
  value       = aws_security_group.bastion.id
  description = "Security Group ID associated with the Bastion host"
}
