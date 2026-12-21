terraform {
  backend "s3" {
    bucket = "myapp-terraform-state"
    key    = "infra/terraform.tfstate"
    region = "eu-central-1"
  }
}
