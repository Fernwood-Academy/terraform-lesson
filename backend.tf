terraform {
    backend "s3" {
        bucket = "fernwood-terraform-state-346"
        key = "projects/fernwood-acad/terraform.tfstate"
        region = "us-east-1"
        encrypt = true
        use_lockfile = true
        # profile = "fernwood-acad"
    }
}