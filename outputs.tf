output "aws_instance_public_ip" {
  description = "aws instance public ip"  
  value = aws_instance.nginx_server.public_ip
}

output "aws_instance_public_ip_url" {
  description = "aws instance public ip url"
  value = "http://${aws_instance.nginx_server.public_ip}"
}