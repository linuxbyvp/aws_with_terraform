locals {
    azs = slice(data.aws_availability_zones.available.names, 0, var.az_count)
}


data "aws_availability_zones" "available" { state = "available" }


resource "aws_vpc" "this" {
    cidr_block = var.vpc_cidr
    enable_dns_hostnames = true
    enable_dns_support = true
    tags = {
        Name = "${var.project}-${var.environment}-vpc"
    }
}


# Subnets
resource "aws_subnet" "public" {
    for_each = { for idx, az in local.azs : idx => az }
    vpc_id = aws_vpc.this.id
    availability_zone = each.value
    cidr_block = cidrsubnet(var.vpc_cidr, 4, each.key)
    map_public_ip_on_launch = true
    tags = {
        Name = "${var.project}-${var.environment}-public-${each.value}"
        Tier = "public"
    }
}


resource "aws_subnet" "private" {
    for_each = { for idx, az in local.azs : idx => az }
    vpc_id = aws_vpc.this.id
    availability_zone = each.value
    cidr_block = cidrsubnet(var.vpc_cidr, 4, each.key + 8)
    tags = {
        Name = "${var.project}-${var.environment}-private-${each.value}"
        Tier = "private"
    }
}


# Internet Gateway and public route
resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.this.id
    tags = { Name = "${var.project}-${var.environment}-igw" }
}


resource "aws_route_table" "public" {
    vpc_id = aws_vpc.this.id
    route { 
        cidr_block = "0.0.0.0/0" 
        gateway_id = aws_internet_gateway.igw.id 
    }
    tags = { Name = "${var.project}-${var.environment}-public-rt" }
}


resource "aws_route_table_association" "public" {
    for_each = aws_subnet.public
    subnet_id = each.value.id
    route_table_id = aws_route_table.public.id
}


# NAT Gateway (single or per-AZ)
resource "aws_eip" "nat" {
    count = var.single_nat_gateway ? 1 : length(local.azs)
    domain = "vpc"
    tags = { Name = "${var.project}-${var.environment}-nat-eip-${count.index}" }
}


resource "aws_nat_gateway" "this" {
    count = var.single_nat_gateway ? 1 : length(local.azs)
    allocation_id = aws_eip.nat[count.index].id
    subnet_id = values(aws_subnet.public)[var.single_nat_gateway ? 0 : count.index].id
    tags = { Name = "${var.project}-${var.environment}-nat-${count.index}" }
    depends_on = [aws_internet_gateway.igw]
}