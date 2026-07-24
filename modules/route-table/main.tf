resource "aws_route_table" "rt" {
  vpc_id = var.vpc_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = var.igw_id
  }

  tags = { Name = var.rt_name }
}

resource "aws_route_table_association" "rta1" {
  subnet_id      = var.subnet1_id
  route_table_id = aws_route_table.rt.id
}

resource "aws_route_table_association" "rta2" {
  subnet_id      = var.subnet2_id
  route_table_id = aws_route_table.rt.id
}
