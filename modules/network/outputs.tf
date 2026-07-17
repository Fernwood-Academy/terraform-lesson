output "vpc_id" {
    value = aws_vpc.test_vpc.id
}

output "public_subnet_id" {
    value = aws_subnet.test_public_subnet.id
}

output "internet_gateway_id" {
    value = aws_internet_gateway.test_igw.id
}