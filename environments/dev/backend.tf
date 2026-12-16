terraform {
  backend "s3" {
    bucket         = "hungtp-tfstate"
    key            = "dev/terraform.tfstate"
    region         = "ap-southeast-1"
    dynamodb_table = "hungtp-tfstate-lock"
    encrypt        = true
  }
}
