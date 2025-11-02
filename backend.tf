terraform {
  backend "s3" {
    bucket = "levinnn"
    key    = "terraform.tfstate"
    region = "ap-south-1"
  }
}
