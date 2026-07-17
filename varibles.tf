# defining a varible of type map
variable "tags" {
    description = "Map of tags for resources"
    type = map(string)
    default = {
        aws-apn-id = "pc:biytoe4tqjehdsa25lc534ba2"
        environment = "production"
    }
}

// VARIABLE TYPES // 
# defining a varible of type string
variable "instance_type" {
    description = "Sizes and classes of EC2 instances"
    type = string
    default = "t2.micro"
}

# defining a variable of type list
variable "allowed_ports" {
    description = "List of allowed ports for security group"
    type = list(number)
    default = [22, 80, 443]
}