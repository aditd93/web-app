#!/bin/bash
yum update -y
yum install -y docker
systemctl enable docker
systemctl start docker
echo 'yo this is nginx' > /home/ec2-user/index.html
docker run -d -p 80:80 -v /home/ec2-user/index.html:/usr/share/nginx/html/index.html nginx

