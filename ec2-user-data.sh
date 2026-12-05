#!/bin/bash
# EC2 User Data script (Ubuntu) - runs automatically on first boot.
# Installs Docker, clones the repo, builds the image and starts the app.
# CHANGE the REPO_URL below to your GitHub repo.

REPO_URL="https://github.com/<your-username>/medical-insurance-price-pred-aws-ec2-docker.git"

apt-get update -y
apt-get install -y docker.io git
systemctl enable --now docker
usermod -aG docker ubuntu

cd /home/ubuntu
git clone "$REPO_URL" app
cd app
docker build -t fastapi-insurance:latest .
docker run -d -p 8000:8000 --name fastapi-app --restart unless-stopped fastapi-insurance:latest
