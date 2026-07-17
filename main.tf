terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 5.0"
        }
    }
}

provider "aws" {
    region = "us-east-1"
    # profile = "fernwood-acad"
}

# NETWORKING RESOURCES

module "network" {
    source = "./modules/network"
}

output "vpc_id" {
    value = module.network.vpc_id
}

output "public_subnet_id" {
    value = module.network.public_subnet_id
}

# resource "aws_vpc" "prod_vpc" {
#     cidr_block = "10.0.0.0/16"
#     tags = {
#         Name = "fernwood-terraform-vpc"
#         aws-apn-id = var.tags["aws-apn-id"]
#         environment = var.tags["environment"]
#     }
# }

# resource "aws_subnet" "prod_public_subnet" {
#     cidr_block = "10.0.1.0/24"
#     vpc_id = aws_vpc.prod_vpc.id
#     map_public_ip_on_launch = true    # instances here get public IPs
#     tags = {
#         Name = "fernwood-terraform-public-subnet"
#         aws-apn-id = var.tags["aws-apn-id"]
#         environment = var.tags["environment"]
#     }
# }

# resource "aws_internet_gateway" "prod_igw" {
#     vpc_id = aws_vpc.prod_vpc.id
#     tags = {
#         Name = "fernwood-terraform-igw"
#         aws-apn-id = var.tags["aws-apn-id"]
#     }
# }

# resource "aws_route_table" "prod_route_table" {
#     vpc_id = aws_vpc.prod_vpc.id
#     tags = {
#         Name = "fernwood-terraform-route-table"
#         aws-apn-id = var.tags["aws-apn-id"]         
#     }
#     route {
#         cidr_block = "0.0.0.0/0" # all internet traffic...
#         gateway_id = aws_internet_gateway.prod_igw.id # ...goes through the IGW
# }
# }

# resource "aws_route_table_association" "prod_route_table_assoc" {
#     subnet_id = aws_subnet.prod_public_subnet.id  # attach the route table to the public subnet
#     route_table_id = aws_route_table.prod_route_table.id   # to the subnet
# }

# module "network" {
#     source = "./modules/network"
# }



# COMPUTE RESOURCES
resource "aws_instance" "terraform_instance" {
    ami = "ami-0b6d9d3d33ba97d99"
    instance_type = var.instance_type
    associate_public_ip_address = true
    subnet_id = module.network.public_subnet_id
    tags = {
        Name = "fernwood-acad-terraform-instance"
        aws-apn-id = "pc:biytoe4tqjehdsa25lc534ba2"
    }
}

