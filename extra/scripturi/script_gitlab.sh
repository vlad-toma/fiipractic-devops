#!/bin/bash

echo "root:fiipractic" | chpasswd
echo "PasswordAuthentication yes" > /etc/ssh/sshd_config.d/99-vagrant.conf
echo "PermitRootLogin yes" >> /etc/ssh/sshd_config.d/99-vagrant.conf

ssh-keygen -t rsa -f /root/.ssh/id_rsa -P ""
cat /root/.ssh/id_rsa.pub >> /root/.ssh/authorized_keys

echo "<aici va puneti cheia publica SSH de pe host os>" >> ~/.ssh/authorized_keys

systemctl restart sshd

echo "127.0.0.1 gitlab.fiipractic.lan gitlab" >> /etc/hosts
echo "192.168.100.10 app.fiipractic.lan app" >> /etc/hosts

yum install -y git
yum install -y vim
yum install -y epel-release
yum install -y ansible
yum install -y easy-rsa

ansible-galaxy collection install community.general
ansible-galaxy collection install ansible.posix
ansible-galaxy collection install community.docker

cd /usr/share/easy-rsa/3
./easyrsa init-pki
echo "Vlad" | ./easyrsa build-ca nopass
echo "yes" | ./easyrsa --subject-alt-name=DNS:*.fiipractic.lan build-server-full app nopass


