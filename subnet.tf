resource "aws_subnet" "alc_public_subnet" {
  vpc_id                  = aws_vpc.alc_vpc.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = var.Availability_zone
  map_public_ip_on_launch = true
  tags = {
    Name = "${var.project_name}-public-subnet"
  }

}

resource "aws_subnet" "alc_private_subnet" {
  vpc_id                  = aws_vpc.alc_vpc.id
  cidr_block              = var.private_subnet_cidr
  availability_zone       = var.Availability_zone
  map_public_ip_on_launch = false
  tags = {
    Name = "${var.project_name}-private-subnet"
  }

}
