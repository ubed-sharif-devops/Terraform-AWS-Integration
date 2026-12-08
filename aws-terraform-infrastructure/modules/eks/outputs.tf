output "cluster_name" {
  value       = aws_eks_cluster.this.name
  description = "Name of the provisioned EKS cluster"
}

output "cluster_endpoint" {
  value       = aws_eks_cluster.this.endpoint
  description = "API Server Endpoint URL for Kubernetes control plane"
}

output "cluster_security_group_id" {
  value       = aws_security_group.cluster.id
  description = "Security Group ID assigned to the control plane"
}

output "node_group_id" {
  value       = aws_eks_node_group.managed_nodes.id
  description = "EKS Managed Node Group ID"
}
