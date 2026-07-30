# Creates VPC
resource "aws_vpc" "this" {
  cidr_block = var.cidr_block
  tags = var.tags
}

# Fetch all available Availability Zones (AZs) in the current region
data "aws_availability_zones" "available" {
    state = "available"
}

# Creates public subnet(s) in an AZ(s)
resource "aws_subnet" "public" {
    count = var.az_count # creates 1, 2, or 3 subnets dynamically
    vpc_id = aws_vpc.this.id
    cidr_block = cidrsubnet(var.cidr_block, 8, count.index)
    availability_zone = data.aws_availability_zones.available.names[count.index]
    map_public_ip_on_launch = true
    
    tags = merge(var.tags, {
        Name = "pub-subnet-${data.aws_availability_zones.available.names[count.index]}"
        }
        )
}

# Creates private subnet(s) in an AZ(s)
resource "aws_subnet" "private" {
    count = var.az_count # creates 1, 2, or 3 subnets dynamically
    vpc_id = aws_vpc.this.id
    cidr_block = cidrsubnet(var.cidr_block, 8, count.index + var.az_count)
    availability_zone = data.aws_availability_zones.available.names[count.index]
    
    tags = merge(var.tags, {
        Name = "priv-subnet-${data.aws_availability_zones.available.names[count.index]}"
        }
        )
}

# Create internet gateway
resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id
  
  tags = var.tags
}

# Create a public route table

resource "aws_route_table" "this" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.this.id
  }

  tags = var.tags
}

# Associate public subnets to this public route table
resource "aws_route_table_association" "this" {
    count = var.az_count
    subnet_id = aws_subnet.public[count.index].id
    route_table_id = aws_route_table.this.id
}