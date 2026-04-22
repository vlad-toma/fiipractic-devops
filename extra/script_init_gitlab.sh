#!/bin/bash

fis="/etc/gitlab/gitlab.rb"
sed -i "s/^#\?\s*external_url .*/external_url 'https://gitlab.fiipractic.lan'/" "$fis"
sed -i "s/^#\?\s*registry_external_url .*/registry_external_url 'https://gitlab.fiipractic.lan:5050'/" "$fis"
sed -i "s/^#\?\s*gitlab_rails\['registry_enabled'\].*/gitlab_rails['registry_enabled'] = true/" "$fis"
sed -i "s/^#\?\s*gitlab_rails\['registry_port'\].*/gitlab_rails['registry_port'] = \"5050\"/" "$fis"
sed -i "s/^#\?\s*registry_nginx\['listen_port'\] = 5050/registry_nginx\['listen_port'\] = 5050/" "$fis"

mkdir /etc/gitlab/ssl
cp /usr/share/easy-rsa/3/pki/issued/app.crt /etc/gitlab/ssl
mv /etc/gitlab/ssl/app.crt /etc/gitlab/ssl/gitlab.fiipractic.lan.crt
cp /usr/share/easy-rsa/3/pki/private/app.key /etc/gitlab/ssl
mv /etc/gitlab/ssl/app.key /etc/gitlab/ssl/gitlab.fiipractic.lan.key

gitlab-ctl reconfigure
gitlab-ctl start
