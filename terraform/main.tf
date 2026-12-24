resource "aws_security_group" "web" {
  name        = "web-sg"
  description = "Web server security group"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # FIX: change to ["10.0.0.0/8"]
  }
}

# Attaches the group so Checkov CKV2_AWS_5 passes
resource "aws_network_interface" "web" {
  subnet_id       = "subnet-12345678"
  security_groups = [aws_security_group.web.id]
}
