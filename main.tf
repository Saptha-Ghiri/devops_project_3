provider "aws" {
  region = "ap-south-1"
}




resource "aws_security_group" "terraform_sg" {
  name        = "terraform-sg"
  description = "Allow SSH and HTTP"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

   ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "example" {
  ami           = "ami-0f918f7e67a3323f0"
  instance_type = "t2.micro"
  key_name      = "demo_website_key"

  vpc_security_group_ids = [aws_security_group.terraform_sg.id]
  iam_instance_profile = "s3_access_role"
  user_data = <<-EOF
                #!/bin/bash
                apt update -y
                apt install -y python3-pip python3-venv git
                cd /home/ubuntu
                git clone https://github.com/Saptha-Ghiri/devops_project_2.git flaskapp
                cd flaskapp
                python3 -m venv venv
                source venv/bin/activate
                pip install -r requirements.txt
                nohup python3 app.py > flask.log 2>&1 &
                EOF

  tags = {
    Name = "Terraform-EC2"
    Project = "DevOps_Project_3"
    new = "123"
  }


}

resource "aws_s3_bucket" "s3_bucket" {
  bucket = "sapthaghiri-s3-backendtf"
}


output "instance_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.example.public_ip
}

output "instance_public_dns" {
  description = "Public DNS of the EC2 instance"
  value       = aws_instance.example.public_dns
}

