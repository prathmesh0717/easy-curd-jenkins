vpc_cidr_block = "192.168.0.0/16"
aws_subnet     = "192.168.1.0/24"
aws_az         = ["us-east-1a", "us-east-1b", "us-east-1c"]
sg_ports       = [22, 80, 8080, 9000, 8081, 3306, 0]
instance_type  = "c7i-flex.large"
key_name       = "personal-key"
instance_tags = {
  Name = "Jenkins-Master"
}
instance_tags_agent = {
  Name = "Jenkins-Agent"
}

# Database values
db_subnet_cidrs      = ["192.168.2.0/24", "192.168.3.0/24"]
db_name              = "student"
db_username          = "admin"
db_engine_version    = "8.4"
db_instance_class    = "db.t4g.micro"
db_allocated_storage = 20
db_port              = 3306
db_password          = "redhat123"

#eks Cluster values
eks_cluster_role_name  = "eks-cluster-cloud"
eks_cluster_policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"

# Second public subnet (must be inside your VPC CIDR and not overlap)
aws_subnet_2 = "192.168.4.0/24"

eks_cluster_name    = "dev-eks-cluster"
eks_cluster_service = "eks.amazonaws.com"
eks_cluster_action  = "sts:AssumeRole"

eks_node_role_name = "eks-node-group-cloud"
eks_node_service   = "ec2.amazonaws.com"
eks_node_action    = "sts:AssumeRole"

eks_node_worker_policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
eks_node_cni_policy_arn    = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
eks_node_ecr_policy_arn    = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"

eks_node_group_name     = "dev-node-group-1"
eks_node_instance_types = ["c7i-flex.large"]
eks_node_desired_size   = 1
eks_node_max_size       = 2
eks_node_min_size       = 1

eks_node_group_name_2     = "dev-node-group-2"
eks_node_instance_types_2 = ["c7i-flex.large"]
eks_node_desired_size_2   = 1
eks_node_max_size_2       = 2
eks_node_min_size_2       = 1