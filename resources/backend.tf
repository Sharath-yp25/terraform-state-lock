terraform {
  backend "s3" {
    bucket = "state-lock-bucket-012345"
    key = "project/terraform.tfstate" #object-name
    region = "ap-northeast-3"
    dynamodb_table = "terraform-lock"
  }
}