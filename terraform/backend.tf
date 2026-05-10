terraform {
  backend "s3" {
    bucket = "umesh-terraform-state-bucket-467024768342"
    key    = "ecs-project/terraform.tfstate"
    region = "ap-south-1"
  }
}