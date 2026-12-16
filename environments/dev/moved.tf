moved {
  from = aws_vpc.main
  to   = module.vpc.aws_vpc.main
}
moved {
  from = aws_internet_gateway.main
  to   = module.vpc.aws_internet_gateway.main
}
moved {
  from = aws_subnet.public
  to   = module.vpc.aws_subnet.public
}
moved {
  from = aws_subnet.private
  to   = module.vpc.aws_subnet.private
}
moved {
  from = aws_route_table.public
  to   = module.vpc.aws_route_table.public
}
moved {
  from = aws_route_table.private
  to   = module.vpc.aws_route_table.private
}
moved {
  from = aws_route_table_association.public
  to   = module.vpc.aws_route_table_association.public
}
moved {
  from = aws_route_table_association.private
  to   = module.vpc.aws_route_table_association.private
}
