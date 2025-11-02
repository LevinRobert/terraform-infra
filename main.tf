resource "aws_vpc" "levin" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = var.vpc-name
  }
}

resource "aws_subnet" "main-1" {
  vpc_id     = aws_vpc.levin.id
  cidr_block = var.subnet-1-cidr

  tags = {
    Name = "pub-sub-tf"
  }
}

resource "aws_subnet" "main-2" {
  vpc_id     = aws_vpc.levin.id
  cidr_block = var.subnet-2-cidr

  tags = {
    Name = "priv-sub-tf"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.levin.id

  tags = {
    Name = "igw-tf"
  }
}

resource "aws_route_table" "example" {
  vpc_id = aws_vpc.levin.id


  tags = {
    Name = "tf-rt"
  }
}

resource "aws_route_table_association" "a" {
  subnet_id      = "${aws_subnet.main-2.id}"
  route_table_id = "${aws_route_table.example.id}"
}