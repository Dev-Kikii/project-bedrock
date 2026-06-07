terraform {
  backend "s3" {
    bucket  = "project-bedrock-tfstate-alt-soe-025-3622"
    key     = "terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}
