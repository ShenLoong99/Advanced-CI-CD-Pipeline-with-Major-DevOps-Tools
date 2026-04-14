[jenkins_master]
master-node ansible_host=<MASTER_PUBLIC_IP> ansible_user=ubuntu

[jenkins_agents]
agent-node-1 ansible_host=<AGENT_PUBLIC_IP> ansible_user=ubuntu

[all:vars]
# Tell Ansible to use the private key we generated in Step 1
ansible_ssh_private_key_file=./devops-project-key.pem
# Ignore host key checking for the first run (Senior shortcut for testing)
ansible_ssh_common_args='-o StrictHostKeyChecking=no'
