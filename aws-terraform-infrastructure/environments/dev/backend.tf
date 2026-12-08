terraform {
  backend "s3" {
    bucket         = "terraform-state-dev-k8s-infra"
    key            = "dev/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks-dev"
    encrypt        = true
  }
}
