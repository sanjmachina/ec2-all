resource "aws_security_group" "alc_sg" {
  name        = "${var.project_name}-web-sg"
  description = "Security group for ${var.project_name}"
  vpc_id      = aws_vpc.alc_vpc.id

  tags = {
    Name = "${var.project_name}-web-sg"
  }
}
resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.alc_sg.id
  cidr_ipv4         = var.ssh_allowed_cidr
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.alc_sg.id
  cidr_ipv4         = var.ssh_allowed_cidr
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "outbound" {
  security_group_id = aws_security_group.alc_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

