provider "vault" {
  address = "http://vault-internal.gdevops72.com:8200"
  token = var.token
}
terraform {
  backend "s3"{
    bucket       = "terraform-173"
    key          = "roboshop-config-values/terraform.tfstate"
    region       = "us-east-1"
  }
}
