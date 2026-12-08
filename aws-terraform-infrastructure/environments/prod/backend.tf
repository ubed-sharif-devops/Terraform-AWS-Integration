terraform {
  backend "s3" {
    bucket         = "terraform-state-prod-k8s-infra"
    key            = "prod/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks-prod"
    encrypt        = true
  }
}
