terraform {
  required_version = ">= 1.10.0"

  backend "s3" {
    bucket       = "mynextplan-terraform-stat-31456789"
    key          = "ec2/terraform.tfstate"
    region       = "eu-west-1"
    encrypt      = true
    use_lockfile = true
  }
}