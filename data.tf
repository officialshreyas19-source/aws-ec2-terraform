//we dont have to put values hardcoded 
//so for that we uploaded here vpc and \
//subnet id data
//ami also




data "aws_vpc" "myvpc" {
  filter {
    name   = "tag:Name"
    values = ["demo.vpc"]
  }

}



data "aws_subnet" "us-east-1a" {
  vpc_id            = data.aws_vpc.myvpc.id
  availability_zone = "us-east-1a"

}
data "aws_subnet" "us-east-1b" {
  vpc_id            = data.aws_vpc.myvpc.id
  availability_zone = "us-east-1b"

}



data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-*-${var.ubuntu_version}-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

