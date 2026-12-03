variable "vpc_cidr_block" {
  type = string
}
variable "aws_subnet" {
  type = string
}
variable "aws_az" {
  type = list(string)
}
variable "sg_ports" {
  type = list(string)
}
variable "instance_type" {
  type = string
}
variable "key_name" {
  type = string
}
variable "instance_tags" {
  type = map(string)
}
variable "instance_tags_agent" {
  type = map(string)
}

# Database variables
variable "db_subnet_cidrs" {
  type = list(string)
}
variable "db_name" {
  type = string
}
variable "db_username" {
  type = string
}
variable "db_engine_version" {
  type = string
}
variable "db_instance_class" {
  type = string
}
variable "db_allocated_storage" {
  type = number
}
variable "db_port" {
  type = number
}
variable "db_password" {
  type      = string
  sensitive = true

  validation {
    condition     = length(var.db_password) >= 8 && length(var.db_password) <= 41
    error_message = "db_password must be 8 to 41 characters."
  }
}

# EKS Cluster IAM Role

variable "eks_cluster_role_name" {
  type = string
}

variable "eks_cluster_policy_arn" {
  type = string
}

variable "eks_cluster_service" {
  type = string
}

variable "eks_cluster_action" {
  type = string
}

# Networking

variable "aws_subnet_2" {
  type = string
}

# EKS Cluster

variable "eks_cluster_name" {
  type = string
}

# EKS Node Group IAM Role

variable "eks_node_role_name" {
  type = string
}

variable "eks_node_service" {
  type = string
}

variable "eks_node_action" {
  type = string
}

variable "eks_node_worker_policy_arn" {
  type = string
}

variable "eks_node_cni_policy_arn" {
  type = string
}

variable "eks_node_ecr_policy_arn" {
  type = string
}

# EKS Node Group 1

variable "eks_node_group_name" {
  type = string
}

variable "eks_node_instance_types" {
  type = list(string)
}

variable "eks_node_desired_size" {
  type = number
}

variable "eks_node_max_size" {
  type = number
}

variable "eks_node_min_size" {
  type = number
}

# EKS Node Group 2

variable "eks_node_group_name_2" {
  type = string
}

variable "eks_node_instance_types_2" {
  type = list(string)
}

variable "eks_node_desired_size_2" {
  type = number
}

variable "eks_node_max_size_2" {
  type = number
}

variable "eks_node_min_size_2" {
  type = number
}
