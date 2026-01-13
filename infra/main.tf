# -------------------------------------------------------------------
# PROVIDER BLOCK
# -------------------------------------------------------------------
# This tells Terraform which cloud we are talking to.
# Terraform supports AWS, Azure, Google, etc. We must specify "aws".
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.16" # Use a stable version (4.16 or newer)
    }
  }
  required_version = ">= 1.2.0" # Ensure we use a modern Terraform version
}

provider "aws" {
  region = "us-east-1" # N. Virginia (The default AWS region)
  # Terraform automatically finds your credentials from "aws configure"
  # You do NOT need to hardcode keys here (Security Best Practice!)
}

# -------------------------------------------------------------------
# 1. UPLOAD SSH KEY
# -------------------------------------------------------------------
# This takes the "devops-key.pub" file you just created and sends it to AWS.
# We will use this key later to log into the server.
resource "aws_key_pair" "deployer" {
  key_name   = "devops-project-key"
  public_key = file("devops-key.pub")
}

# -------------------------------------------------------------------
# 2. SECURITY GROUP (FIREWALL)
# -------------------------------------------------------------------
# By default, AWS blocks all incoming traffic. We must punch holes in the firewall.
resource "aws_security_group" "allow_web" {
  name        = "allow_web_traffic"
  description = "Allow inbound SSH and Flask traffic"

  # Inbound Rule: Allow SSH (Port 22) so we can control the server
  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # 0.0.0.0/0 means "Any IP address"
  }

  # Inbound Rule: Allow Flask App (Port 5000) so users can see the API
  ingress {
    description = "Flask API"
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Outbound Rule: Allow server to talk to the internet (e.g., to download Docker)
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # "-1" means all protocols
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# -------------------------------------------------------------------
# 3. EC2 INSTANCE (THE SERVER)
# -------------------------------------------------------------------
resource "aws_instance" "app_server" {
  # AMI: Amazon Machine Image. This ID is for "Ubuntu 22.04" in us-east-1.
  # Note: AMI IDs change depending on the region. This is specific to us-east-1.
  ami           = "ami-0c7217cdde317cfec" 
  
  # Instance Type: t2.micro is the "Free Tier" server (1 CPU, 1GB RAM).
  instance_type = "t2.micro"

  # Key Name: Link the key we uploaded in Step 1.
  key_name      = aws_key_pair.deployer.key_name

  # Security Group: Attach the firewall we built in Step 2.
  vpc_security_group_ids = [aws_security_group.allow_web.id]

  # Tag: Gives the server a name in the AWS Console.
  tags = {
    Name = "Sentiment-API-Server"
  }
}

# -------------------------------------------------------------------
# 4. OUTPUTS
# -------------------------------------------------------------------
# After Terraform builds the server, we want it to print the IP address.
output "server_public_ip" {
  value = aws_instance.app_server.public_ip
  description = "The public IP address of the web server"
}