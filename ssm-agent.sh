#!/bin/bash
sudo apt update
sudo apt install -y ruby-full
sudo apt install -y wget
cd /home/ubuntu
wget https://aws-codedeploy-ap-south-1.s3.ap-south-1.amazonaws.com/latest/install
sudo chmod +x ./install
sudo ./install auto
sudo systemctl start codedeploy-agent

sudo snap install aws-cli --classic

# Install apache
apt-get update -y
apt-get install -y apache2

systemctl start apache2
systemctl enable apache2

echo "<h1>Hello World from $(hostname -f)</h1>" > /var/www/html/index.html
