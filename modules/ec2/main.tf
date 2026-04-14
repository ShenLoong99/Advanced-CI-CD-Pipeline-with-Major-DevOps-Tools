# Fetch the latest Ubuntu 22.04 AMI dynamically
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical's Official AWS Account ID

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "nodes" {
  count                  = length(var.instance_names)
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t3.medium" # Minimum for Jenkins/Ansible
  subnet_id              = var.public_subnet_id
  vpc_security_group_ids = [var.sg_id]
  key_name               = aws_key_pair.generated_key.key_name # Ensure this exists in AWS console

  tags = {
    Name = var.instance_names[count.index]
  }

  user_data = file("${path.module}/ansible/user_data.sh")
}

# Generate a Private Key
resource "tls_private_key" "devops_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Create the Key Pair in AWS using the Public Key from Step 1
resource "aws_key_pair" "generated_key" {
  key_name   = "devops-project-key"
  public_key = tls_private_key.devops_key.public_key_openssh
}

# Save the Private Key to your local machine (so you can SSH later)
resource "local_file" "ssh_key" {
  content         = tls_private_key.devops_key.private_key_pem
  filename        = "${path.module}/devops-project-key.pem"
  file_permission = "0400" # Important: Restrict permissions for SSH security
}

# This provisioner runs on your LOCAL machine to prepare the Ansible inventory
resource "local_file" "ansible_inventory" {
  content = templatefile("${path.module}/ansible/inventory.tpl", {
    jenkins_master_ip = aws_instance.nodes[1].public_ip,
    jenkins_agent_ip  = aws_instance.nodes[2].public_ip
  })
  filename = "${path.cwd}/ansible/inventory.ini"
}
