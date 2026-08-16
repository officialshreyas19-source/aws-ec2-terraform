resource "aws_instance" "webserver-1" {
  ami             = data.aws_ami.ubuntu.id
  instance_type   = "t3.micro"
  key_name        = var.key_name
  subnet_id       = data.aws_subnet.us-east-1a.id
  security_groups = [aws_security_group.web12.id]
  depends_on      = [aws_security_group.web12, aws_security_group_rule.web1-rule]
}

resource "aws_security_group" "web12" {
  name        = "webserver-1"
  description = "demo"
  vpc_id      = data.aws_vpc.myvpc.id
}

resource "aws_security_group_rule" "web1-rule" {
  type              = "ingress"
  from_port         = var.ssh_port
  to_port           = var.ssh_port
  protocol          = "tcp"
  cidr_blocks       = [var.cidr_block]
  security_group_id = aws_security_group.web12.id
  depends_on        = [aws_security_group.web12]
}