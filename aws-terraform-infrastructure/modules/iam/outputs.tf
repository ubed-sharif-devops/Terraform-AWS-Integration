output "eks_cluster_role_arn" {
  value       = aws_iam_role.eks_cluster_role.arn
  description = "ARN for the EKS control plane IAM role"
}

output "eks_node_role_arn" {
  value       = aws_iam_role.eks_node_role.arn
  description = "ARN for the EKS node group worker role"
}

output "bastion_instance_profile_name" {
  value       = aws_iam_instance_profile.bastion_profile.name
  description = "Name of the IAM instance profile for the Bastion EC2 instance"
}
