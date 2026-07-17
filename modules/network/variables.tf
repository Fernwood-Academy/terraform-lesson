variable "profile" {
    description = "AWS profile to use for authentication"
    type = string
    default = "paul-fernwood"
}

variable "tags" {
    description = "map of tags for resources"
    type = map(string)
    default = {
        aws-apn-id = "pc:biytoe4tqjehdsa25lc534ba2"
        environment = "prod"
    }
}