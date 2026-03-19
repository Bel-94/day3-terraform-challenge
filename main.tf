# Provider Block, tells Terraform we are using AWS and which region

provider "aws" {
  region = "us-east-1"
}

# Security Group Resource, controls inbound and outbound traffic to the EC2 instance

resource "aws_security_group" "belinda_web_sg" {
  name        = "belinda-web-server-sg"
  description = "Security group for Belinda web server - Day 3 Terraform Challenge"

  ingress {
    description = "Allow HTTP traffic"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "belinda-web-server-sg"
    Project = "30-Day Terraform Challenge"
    Day     = "Day 3"
  }
}

# EC2 Instance Resource, the actual web server running on AWS

resource "aws_instance" "belinda_web_server" {
  ami                    = "ami-0c02fb55956c7d316" # Amazon Linux 2 - us-east-1
  instance_type          = "t2.micro"
  vpc_security_group_ids = [aws_security_group.belinda_web_sg.id]

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install -y httpd
              systemctl start httpd
              systemctl enable httpd
              cat > /var/www/html/index.html <<'HTML'
              <!DOCTYPE html>
              <html lang="en">
              <head>
                <meta charset="UTF-8" />
                <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
                <title>Day 3 - Terraform Challenge</title>
                <style>
                  * { margin: 0; padding: 0; box-sizing: border-box; }
                  body {
                    background-color: #0a1628;
                    color: #ffffff;
                    font-family: Georgia, serif;
                    display: flex;
                    justify-content: center;
                    align-items: center;
                    min-height: 100vh;
                    text-align: center;
                    padding: 2rem;
                  }
                  .container {
                    max-width: 700px;
                  }
                  .badge {
                    display: inline-block;
                    background-color: #1a3a5c;
                    color: #7eb8f7;
                    font-size: 0.85rem;
                    letter-spacing: 0.15em;
                    text-transform: uppercase;
                    padding: 0.4rem 1.2rem;
                    border-radius: 20px;
                    margin-bottom: 2rem;
                    border: 1px solid #2a5a8c;
                  }
                  h1 {
                    font-size: 2.8rem;
                    font-weight: normal;
                    line-height: 1.3;
                    margin-bottom: 1rem;
                    color: #ffffff;
                  }
                  h1 span {
                    color: #7eb8f7;
                  }
                  .subtitle {
                    font-size: 1.1rem;
                    color: #a0b8d0;
                    margin-bottom: 2.5rem;
                    line-height: 1.6;
                  }
                  .divider {
                    width: 60px;
                    height: 2px;
                    background-color: #7eb8f7;
                    margin: 0 auto 2.5rem;
                  }
                  .author {
                    font-size: 1rem;
                    color: #7eb8f7;
                    letter-spacing: 0.05em;
                    margin-bottom: 0.5rem;
                  }
                  .meta {
                    font-size: 0.85rem;
                    color: #5a7a9a;
                  }
                </style>
              </head>
              <body>
                <div class="container">
                  <div class="badge">30-Day Terraform Challenge</div>
                  <h1>First Web Server<br/>with <span>Terraform</span></h1>
                  <div class="divider"></div>
                  <p class="subtitle">
                    Provisioned entirely through Infrastructure as Code.<br/>
                    No clicking. No console. Just code.
                  </p>
                  <p class="author">Belinda Ntinyari</p>
                  <p class="meta">Day 3 &mdash; Deployed on AWS EC2 &bull; us-east-1</p>
                </div>
              </body>
              </html>
              HTML
              EOF

  tags = {
    Name    = "belinda-web-server"
    Project = "30-Day Terraform Challenge"
    Day     = "Day 3"
    Owner   = "Belinda Ntinyari"
  }
}

# Output Block, prints the public IP of the server after terraform apply

output "public_ip" {
  description = "The public IP address of Belinda's web server"
  value       = aws_instance.belinda_web_server.public_ip
}

output "website_url" {
  description = "The full URL to access the web server"
  value       = "http://${aws_instance.belinda_web_server.public_ip}"
}
