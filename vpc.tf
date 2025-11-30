# Create a VPC
resource "aws_vpc" "my_vpc_001" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "my_vpc_001"
  }
}

# Create a private subnet
resource "aws_subnet" "private_subnet" {
  vpc_id = aws_vpc.my_vpc_001.id
  cidr_block = "10.0.1.0/24"
  tags = {
    Name = "private_subnet"
  }
}

# Create a public subnet
resource "aws_subnet" "public-subnet" {
  vpc_id = aws_vpc.my_vpc_001.id
  cidr_block = "10.0.2.0/24"
  map_public_ip_on_launch = true
  tags = {
    Name = "public-subnet"
  }
}

# Create a Internet Gateway
resource "aws_internet_gateway" "my_igw" {
  vpc_id = aws_vpc.my_vpc_001.id
  tags = {
    Name = "my-igw"
  }
}

# Create a Routing table
resource "aws_route_table" "my-rt" {
  vpc_id = aws_vpc.my_vpc_001.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.my_igw.id
  }
}

# Create a route table association
resource "aws_route_table_association" "public-sub" {
  route_table_id = aws_route_table.my-rt.id
  subnet_id = aws_subnet.public-subnet.id
}