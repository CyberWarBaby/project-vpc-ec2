#!/bin/bash
dnf update -y
dnf install -y nginx
cat > /usr/share/nginx/html/index.html << 'HTML'
<!DOCTYPE html>
<html>
<head><title>VPC + EC2 Demo</title></head>
<body style="font-family: sans-serif; text-align: center; margin-top: 10%;">
  <h1>It works!</h1>
  <p>Provisioned entirely with Terraform — VPC, subnets, route tables, security group, and this EC2 instance.</p>
</body>
</html>
HTML
systemctl enable nginx
systemctl start nginx
