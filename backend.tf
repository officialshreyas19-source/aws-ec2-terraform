terraform {
  backend "s3" {
    bucket = "aws-s3-backend1"
    key    = "dev1/ec2-terraform.tfstate"
    region = "us-east-1"
    encrypt = true
    use_lockfile = true
    endpoints_dynamodb = "aws-s3.us-east-1.amazonaws.com"
  }
}
