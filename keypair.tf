resource "tls_private_key" "ec2_keypair" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "alc_keypair" {
  key_name   = "${var.project_name}-keypair"
  public_key = tls_private_key.ec2_keypair.public_key_openssh

  tags = {
    Name = "${var.project_name}-keypair"
  }
}

resource "local_sensitive_file" "private_key" {
  content         = tls_private_key.ec2_keypair.private_key_pem
  filename        = "${path.module}/private_key.pem"
  file_permission = "0600"
}   