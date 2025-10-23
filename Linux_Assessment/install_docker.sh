#!/bin/bash

# Check if script is run as root
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (e.g., sudo ./install_docker.sh)"
  exit 1
fi

echo "Updating system packages..."
if command -v yum &> /dev/null; then
    yum update -y
    echo "Installing Docker..."
    yum install -y docker
elif command -v apt-get &> /dev/null; then
    apt-get update -y
    echo "Installing Docker..."
    apt-get install -y docker.io
else
    echo "Unsupported package manager. Exiting."
    exit 1
fi

echo "Enabling Docker service..."
systemctl enable docker

echo "Starting Docker service..."
systemctl start docker

echo "Docker installation complete!"
docker --version
