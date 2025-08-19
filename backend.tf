terraform {
   
  backend "s3" {
    bucket = "sapthaghiri-s3-backendtf"
    key    = "s3/terraform.tfstate"
    region = "ap-south-1"
  }
}
