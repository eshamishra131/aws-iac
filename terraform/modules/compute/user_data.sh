#!/bin/bash
set -euo pipefail

dnf install -y nginx

TOKEN=$(curl -s -X PUT http://169.254.169.254/latest/api/token -H "X-aws-ec2-metadata-token-ttl-seconds: 60")
INSTANCE_ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id)

echo "<h1>${env} app</h1><p>Instance: $INSTANCE_ID</p>" > /usr/share/nginx/html/index.html

systemctl enable --now nginx
