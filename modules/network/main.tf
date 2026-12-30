resource "aws_vpc" "this" {
  cidr_block = var.vpc_cidr
  enable_dns_support = true
  enable_dns_hostnames = true
  tags = { Name = "${var.name}-vpc" }
}
resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id
  tags = { Name = "${var.name}-igw" }
}
resource "aws_subnet" "public" {
  for_each = { for i, az in var.availability_zones : az => i }
  vpc_id = aws_vpc.this.id
  availability_zone = each.key
  cidr_block = cidrsubnet(var.vpc_cidr, 4, each.value)
  map_public_ip_on_launch = false
  tags = { Name = "${var.name}-public-${each.key}", "kubernetes.io/role/elb" = "1" }
}
resource "aws_subnet" "private" {
  for_each = { for i, az in var.availability_zones : az => i }
  vpc_id = aws_vpc.this.id
  availability_zone = each.key
  cidr_block = cidrsubnet(var.vpc_cidr, 4, each.value + 4)
  tags = { Name = "${var.name}-private-${each.key}", "kubernetes.io/role/internal-elb" = "1" }
}
resource "aws_subnet" "data" {
  for_each = { for i, az in var.availability_zones : az => i }
  vpc_id = aws_vpc.this.id
  availability_zone = each.key
  cidr_block = cidrsubnet(var.vpc_cidr, 4, each.value + 8)
  tags = { Name = "${var.name}-data-${each.key}", Tier = "restricted-data" }
}
resource "aws_eip" "nat" {
  domain = "vpc"
  tags = { Name = "${var.name}-nat-eip" }
}
resource "aws_nat_gateway" "this" {
  allocation_id = aws_eip.nat.id
  subnet_id = values(aws_subnet.public)[0].id
  depends_on = [aws_internet_gateway.this]
  tags = { Name = "${var.name}-nat" }
}
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.this.id
  }
}
resource "aws_route_table_association" "public" {
  for_each = aws_subnet.public
  subnet_id = each.value.id
  route_table_id = aws_route_table.public.id
}
resource "aws_route_table" "private" {
  for_each = aws_subnet.private
  vpc_id = aws_vpc.this.id
  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.this.id
  }
}
resource "aws_route_table_association" "private" {
  for_each = aws_subnet.private
  subnet_id = each.value.id
  route_table_id = aws_route_table.private[each.key].id
}
resource "aws_route_table" "data" {
  for_each = aws_subnet.data
  vpc_id = aws_vpc.this.id
}
resource "aws_route_table_association" "data" {
  for_each = aws_subnet.data
  subnet_id = each.value.id
  route_table_id = aws_route_table.data[each.key].id
}
resource "aws_flow_log" "this" {
  vpc_id = aws_vpc.this.id
  traffic_type = "ALL"
  log_destination_type = "cloud-watch-logs"
  log_destination = aws_cloudwatch_log_group.flow.arn
  iam_role_arn = aws_iam_role.flow.arn
}
resource "aws_cloudwatch_log_group" "flow" {
  name = "/${var.name}/vpc-flow-logs"
  retention_in_days = 90
}
resource "aws_iam_role" "flow" {
  name = "${var.name}-vpc-flow-logs"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = { Service = "vpc-flow-logs.amazonaws.com" }
      Action = "sts:AssumeRole"
    }]
  })
}
resource "aws_iam_role_policy" "flow" {
  role = aws_iam_role.flow.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = ["logs:CreateLogGroup", "logs:CreateLogStream", "logs:PutLogEvents", "logs:DescribeLogGroups", "logs:DescribeLogStreams"]
      Resource = "*"
    }]
  })
}