resource "aws_internet_gateway" "public_internet_gateway" {
  vpc_id = aws_vpc.vpc_jhooq_eu_central_1.id
  tags = {
    Name = "IGW: For Jhooq EU Central Project"
  }
}