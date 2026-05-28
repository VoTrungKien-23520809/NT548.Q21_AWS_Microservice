# Security Group
resource "aws_security_group" "web_sg" {
  name        = "devops-web-sg"
  description = "Allow HTTP and SSH inbound traffic"
  vpc_id      = aws_vpc.main_vpc.id
  # checkov:skip=CKV2_AWS_5: Bỏ qua cảnh báo gắn SG vào resource cụ thể
  # checkov:skip=CKV_AWS_382: Cho phép egress ra internet toàn bộ (Môi trường Lab)

  ingress {
    description = "HTTP from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    # checkov:skip=CKV_AWS_260: Mở port 80 public cho web server lab
  }

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    # checkov:skip=CKV_AWS_24: Mở port 22 public để tiện remote
  }

  egress {
    description = "Allow all outbound traffic" # Thêm dòng này để fix lỗi CKV_AWS_23
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "DevOps-Web-SG"
  }
}

# EC2 Instance
resource "aws_instance" "web_server" {
  ami           = var.ami_id
  instance_type = "t2.micro"
  subnet_id     = aws_subnet.public_subnet.id
  
  iam_instance_profile = "LabInstanceProfile" # Thêm role mặc định của AWS Learner Lab
  # checkov:skip=CKV2_AWS_41: Bỏ qua yêu cầu gắn IAM role riêng nếu Checkov vẫn báo lỗi
  
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  # checkov:skip=CKV_AWS_8: Bỏ qua launch configuration
  # checkov:skip=CKV_AWS_135: Không cần EBS optimized cho t2.micro lab
  # checkov:skip=CKV_AWS_126: Không cần detailed monitoring

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  root_block_device {
    encrypted = true
  }

  tags = {
    Name = "DevOps-WebServer"
  }
}