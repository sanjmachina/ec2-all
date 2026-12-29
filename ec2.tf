data "aws_ami" "amazon_linux" {

  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]

  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "webserver" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
  subnet_id     = aws_subnet.alc_public_subnet.id
  key_name      = aws_key_pair.alc_keypair.key_name

  vpc_security_group_ids      = [aws_security_group.alc_sg.id]
  associate_public_ip_address = true

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 10
    encrypted             = true
    delete_on_termination = true
  }

  tags = {
    Name        = "${var.project_name}-ec2"
    Environment = "Demo"
    ManagedBy   = "Terraform"

  }

  depends_on = [
    aws_internet_gateway.alc_igw,
    aws_route_table_association.alc_public_rt_assoc,
    local_sensitive_file.private_key
  ]
}