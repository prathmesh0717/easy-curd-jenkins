# EC2 Public IP Addresses
output "instance_1_public_ip" {
  value = aws_instance.vm-1.public_ip
}
output "instance_2_public_ip" {
  value = aws_instance.vm-2.public_ip
}

# EC2 Private IP Addresses
output "instance_1_private_ip" {
  value = aws_instance.vm-1.private_ip

}
output "instance_2_private_ip" {
  value = aws_instance.vm-2.private_ip
}

# Database Outputs
output "db_address" {
  value = aws_db_instance.mariadb.address
}

output "db_endpoint" {
  value = aws_db_instance.mariadb.endpoint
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
resource "terraform_data" "wait_for_jenkins_password" {
  triggers_replace = [aws_instance.vm-1.id]
  depends_on       = [aws_iam_role_policy.jenkins_ssm]

  provisioner "local-exec" {
    command = <<-EOT
      for i in $(seq 1 90); do
        aws ssm get-parameter \
          --name "/jenkins/${aws_instance.vm-1.id}/initial-admin-password" \
          --region us-east-1 >/dev/null 2>&1 && exit 0
        sleep 10
      done
      echo "Timed out waiting for Jenkins password" && exit 1
    EOT
  }
}

data "aws_ssm_parameter" "jenkins_password" {
  name            = "/jenkins/${aws_instance.vm-1.id}/initial-admin-password"
  with_decryption = true
  depends_on      = [terraform_data.wait_for_jenkins_password]
}

output "jenkins_url" {
  value = "http://${aws_instance.vm-1.public_ip}:8080"
}

output "jenkins_initial_admin_password" {
  value = nonsensitive(data.aws_ssm_parameter.jenkins_password.value)
}
