#!/bin/bash
echo "=== Updating system ==="
sudo apt update -y && sudo apt upgrade -y

echo "=== Installing packages ==="
sudo apt install -y git curl nginx ufw htop

echo "=== Creating user devops ==="
sudo useradd -m -s /bin/bash devops || echo "User devops already exists"
echo "devops:password123" | sudo chpasswd

echo "=== Setting firewall ==="
sudo ufw allow 22
sudo ufw allow 80
sudo ufw allow 443
sudo ufw --force enable

echo "=== Starting nginx ==="
sudo systemctl enable nginx
sudo systemctl start nginx

echo "=== DONE! Server ready ==="
echo "Check: curl localhost"
