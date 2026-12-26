#!/bin/bash
# Runs once, when a server starts for the first time.
set -euo pipefail

dnf install -y nginx

# Ask the metadata service which server this is.
TOKEN=$(curl -sf -X PUT "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 300")
META="http://169.254.169.254/latest/meta-data"
INSTANCE=$(curl -sf -H "X-aws-ec2-metadata-token: $TOKEN" "$META/instance-id")
ZONE=$(curl -sf -H "X-aws-ec2-metadata-token: $TOKEN" "$META/placement/availability-zone")

cat > /usr/share/nginx/html/index.html <<HTML
<!doctype html>
<title>NairaCart</title>
<h1>NairaCart</h1>
<p>Served by $INSTANCE in $ZONE</p>
HTML

systemctl enable --now nginx
