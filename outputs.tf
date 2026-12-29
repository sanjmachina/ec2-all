output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.alc_vpc.id
}

output "public_subnet_id" {
  description = "The ID of the public subnet"
  value       = aws_subnet.alc_public_subnet.id
}

output "private_subnet_id" {
  description = "The ID of the private subnet"
  value       = aws_subnet.alc_private_subnet.id
}

output "security_group_id" {
  description = "The ID of the security group"
  value       = aws_security_group.alc_sg.id
}

output "internet_gateway_id" {
  description = "The ID of the internet gateway"
  value       = aws_internet_gateway.alc_igw.id
}

output "ec2_instance_id" {
  description = "The ID of the EC2 instance"
  value       = aws_instance.webserver.id
}

output "ec2_instance_public_ip" {
  description = "The public IP address of the EC2 instance"
  value       = aws_instance.webserver.public_ip
}

output "ec2_instance_private_ip" {
  description = "The private IP address of the EC2 instance"
  value       = aws_instance.webserver.private_ip
}

output "key_pair_name" {
  description = "The name of the key pair"
  value       = aws_key_pair.alc_keypair.key_name
}

output "key_pair_public_key" {
  description = "The public key of the key pair"
  value       = aws_key_pair.alc_keypair.public_key
}

output "ssh-command" {
  description = "The SSH command to connect to the EC2 instance"
  value       = "ssh -i ${local_sensitive_file.private_key.filename} ec2-user@${aws_instance.webserver.public_ip}"
}









