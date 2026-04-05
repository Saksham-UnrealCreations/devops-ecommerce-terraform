resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name    = "${var.project_name}-igw"
    Project = var.project_name
  }
}

# resource "aws_eip" "nat_eip" {
#   domain = "vpc"

#   tags = {
#     Name    = "${var.project_name}-nat-eip"
#     Project = var.project_name
#   }
# }

# resource "aws_nat_gateway" "nat" {
#   allocation_id = aws_eip.nat_eip.id
#   subnet_id     = aws_subnet.public_1.id

#   tags = {
#     Name    = "${var.project_name}-nat-gateway"
#     Project = var.project_name
#   }

#   depends_on = [aws_internet_gateway.igw]
# }