resource "aws_instance" "nginx_server" {
  ami = "ami-02399b0336267bbd4"
  instance_type = "t3.micro"
  subnet_id = aws_subnet.public-subnet.id
  security_groups = [aws_security_group.nginx_sg.id]
  associate_public_ip_address = true
  user_data = <<-EOF
                #!/bin/bash
                sudo yum install nginx -y
                sudo systemctl start nginx
                EOF
  tags = {
    Name = "NgnixServer"
  }
}