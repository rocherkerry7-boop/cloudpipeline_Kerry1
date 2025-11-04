#!/usr/bin/env bash
set -euo pipefail

if command -v apt-get >/dev/null 2>&1; then
  sudo apt-get update -y
  sudo apt-get install -y nginx
elif command -v yum >/dev/null 2>&1; then
  sudo yum install -y nginx || sudo amazon-linux-extras install -y nginx1
fi

sudo systemctl enable nginx
sudo systemctl start nginx
echo "<h1>Hello from CloudTopia!</h1>" | sudo tee /var/www/html/index.html