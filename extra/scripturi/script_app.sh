#!/bin/bash

echo "root:fiipractic" | chpasswd
echo "PasswordAuthentication yes" > /etc/ssh/sshd_config.d/99-vagrant.conf
echo "PermitRootLogin yes" >> /etc/ssh/sshd_config.d/99-vagrant.conf

ssh-keygen -t rsa -f /root/.ssh/id_rsa -P ""

echo "<aici va puneti cheia publica SSH de pe host os>" >> ~/.ssh/authorized_keys

systemctl restart sshd

echo "127.0.0.1 app.fiipractic.lan app" >> /etc/hosts
echo "192.168.100.20 gitlab.fiipractic.lan gitlab" >> /etc/hosts

yum install -y git
yum install -y vim

# creare user pe care il va folosi gitlab-runner pt a executa comenzile din playbook-ul deploy.yaml, am nevoie de sudo pentru a verifica si instala pachete
useradd -m ansible
echo "ansible ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/ansible
chmod 440 /etc/sudoers.d/ansible