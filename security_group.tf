resource "aws_security_group" "sg_vpc_jhooq_eu_central_1" {
  vpc_id = aws_vpc.vpc_jhooq_eu_central_1.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "SG : vpc-jhooq-eu-central-1"
  }
}
