resource "aws_route_table" "alc_public_rt" {
  vpc_id = aws_vpc.alc_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.alc_igw.id
  }
  tags = {
    Name = "${var.project_name}-public-rt"
  }
}

resource "aws_route_table_association" "alc_public_rt_assoc" {
  subnet_id      = aws_subnet.alc_public_subnet.id
  route_table_id = aws_route_table.alc_public_rt.id
}
