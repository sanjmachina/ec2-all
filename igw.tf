resource "aws_internet_gateway" "alc_igw" {
  vpc_id = aws_vpc.alc_vpc.id

  tags = {
    Name = "${var.project_name}-igw"
  }
}