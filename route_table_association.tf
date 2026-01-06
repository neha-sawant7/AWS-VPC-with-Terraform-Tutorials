resource "aws_route_table_association" "public_subnet_association" {
  count          = length(var.cidr_public_subnet)
  subnet_id      = aws_subnet.aws_jhooq_public_subnets[count.index].id
  route_table_id = aws_route_table.jhooq_public_route_table.id
}

resource "aws_route_table_association" "private_subnet_association" {
  count          = length(var.cidr_private_subnet)
  subnet_id      = aws_subnet.aws_jhooq_private_subnets[count.index].id
  route_table_id = aws_route_table.jhooq_private_route_table[count.index].id
}
