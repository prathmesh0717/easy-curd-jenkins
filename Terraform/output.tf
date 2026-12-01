# VPC Output
output "vpc_id" {
  value = aws_vpc.Demo.id
}

output "vpc_cidr" {
  value = aws_vpc.Demo.cidr_block
}
# EC2 Public IP Addresses
output "instance_1_public_ip" {
  value = aws_instance.vm-1.public_ip
}
output "instance_2_public_ip" {
  value = aws_instance.vm-2.public_ip
}

# EC2 Private IP Addresses
output "instance_private_ip" {
  value = aws_instance.vm-1.private_ip

}
output "instance_2_private_ip" {
  value = aws_instance.vm-2.private_ip
}

# Database Outputs
output "db_address" {
  value = aws_db_instance.mysql.address
}

output "db_port" {
  value = aws_db_instance.mysql.port
}

output "db_endpoint" {
  value = aws_db_instance.mysql.endpoint
}

# -------------------------
# EKS Cluster Outputs
# -------------------------

output "eks_cluster_name" {
  description = "EKS cluster name"
  value       = aws_eks_cluster.dev.name
}

output "eks_cluster_endpoint" {
  description = "EKS cluster API endpoint"
  value       = aws_eks_cluster.dev.endpoint
}

output "eks_cluster_version" {
  description = "EKS Kubernetes version"
  value       = aws_eks_cluster.dev.version
}
