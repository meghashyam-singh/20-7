#!/bin/bash
set -e 

yum install git -y
yum install ansible -y

if [ -d "catalogue-ansible-playbook" ]; then
    cd catalogue-ansible-playbook
    git pull
else 
    git clone https://github.com/meghashyam-singh/catalogue-ansible-playbook.git
    cd catalogue-ansible-playbook

fi

ansible-playbook -i "localhost," -c local catalogue-playbook.yaml