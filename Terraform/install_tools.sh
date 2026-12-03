#!/bin/bash

# Update system and install core packages
sudo apt update
sudo apt install -y fontconfig openjdk-21-jre

# Jenkins installation
export PATH=$PATH:/snap/bin
sudo mkdir -p /etc/apt/keyrings
  sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null
sudo apt update
sudo apt install jenkins -y
sudo apt-get update
sudo apt-get -y install jenkins

sudo systemctl start jenkins
sudo systemctl enable jenkins

# Docker installation
sudo apt-get update
sudo apt-get install docker.io -y

# User group permission
sudo usermod -aG docker ubuntu
sudo usermod -aG docker jenkins

sudo systemctl restart docker
sudo systemctl restart jenkins

# Mar client installation (database server runs on RDS)
sudo apt install -y mariadb-client


# AWS CLI installation
sudo snap install aws-cli --classic

# Helm installation
sudo snap install helm --classic

# Kubectl installation
sudo snap install kubectl --classic

# eksctl installation
cd /tmp
ARCH=amd64
PLATFORM=$(uname -s)_$ARCH
curl -sLO "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_$PLATFORM.tar.gz"
curl -sL "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_checksums.txt" | grep $PLATFORM | sha256sum --check \
  && tar -xzf eksctl_$PLATFORM.tar.gz -C /tmp \
  && sudo install -m 0755 /tmp/eksctl /usr/local/bin
rm -f eksctl_$PLATFORM.tar.gz /tmp/eksctl

echo "===== STORE JENKINS PASSWORD IN SSM ====="

IMDS_TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 300")
INSTANCE_ID=$(curl -s -H "X-aws-ec2-metadata-token: $IMDS_TOKEN" \
  http://169.254.169.254/latest/meta-data/instance-id)

for i in $(seq 1 60); do
  [ -s /var/lib/jenkins/secrets/initialAdminPassword ] && break
  sleep 5
done

set +x
aws ssm put-parameter \
  --name "/jenkins/$INSTANCE_ID/initial-admin-password" \
  --type SecureString --overwrite --region us-east-1 \
  --value "$(cat /var/lib/jenkins/secrets/initialAdminPassword)"
set -x
