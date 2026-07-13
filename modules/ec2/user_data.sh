#!/bin/bash
set -eux

export DEBIAN_FRONTEND=noninteractive

apt-get update

apt-get install -y nginx

systemctl enable nginx

systemctl start nginx

cat <<EOF >/var/www/html/index.html
<h1>Terraform EC2 Successfully Deployed!</h1>
EOF