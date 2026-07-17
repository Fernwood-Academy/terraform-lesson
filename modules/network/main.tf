resource "aws_vpc" "test_vpc" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name  = "fernwood-terraform-vpc"
        aws-apn-id = var.tags["aws-apn-id"]
    }
}

resource "aws_subnet" "test_public_subnet" {
    cidr_block = "10.0.1.0/24"
    vpc_id = aws_vpc.test_vpc.id
    map_public_ip_on_launch = true    # instances here get public IPs
    tags = {
        Name = "fernwood-terraform-public-subnet"
        aws-apn-id = var.tags["aws-apn-id"]
    }
}

resource "aws_subnet" "test_private_subnet" {
    cidr_block = "10.0.2.0/24"
    vpc_id = aws_vpc.test_vpc.id
    map_public_ip_on_launch = false    # instances here do not get public IPs
    tags = {
        Name = "fernwood-terraform-private-subnet"
        aws-apn-id = var.tags["aws-apn-id"]
    }
}

resource "aws_internet_gateway" "test_igw" {
    vpc_id = aws_vpc.test_vpc.id
    tags = {
        Name = "fernwood-terraform-igw"
        aws-apn-id = var.tags["aws-apn-id"]
    }
}

resource "aws_route_table" "test_route_table" {
    vpc_id = aws_vpc.test_vpc.id
    tags = {
        Name = "fernwood-terraform-route-table"
        aws-apn-id = var.tags["aws-apn-id"]         
    }
    route {
        cidr_block = "0.0.0.0/0" # all internet traffic...
        gateway_id = aws_internet_gateway.test_igw.id # ...goes through the IGW
    }           
}

resource "aws_route_table_association" "test_route_table_assoc" {
    subnet_id = aws_subnet.test_public_subnet.id  # attach the route table to the public subnet
    route_table_id = aws_route_table.test_route_table.id   # to the subnet
}

