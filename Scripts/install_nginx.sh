#!/bin/bash

# Update system
sudo yum update -y

# Install Nginx
sudo yum install nginx -y

# Start Nginx
sudo systemctl start nginx

# Enable Nginx at boot
sudo systemctl enable nginx

# Check Nginx status
sudo systemctl status nginx