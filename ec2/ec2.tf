resource "aws_instance" "example" {
  ami           = "ami-0220d79f3f480ecf5"
  vpc_security_group_ids = [aws_security_group.all_allow.id]
  instance_type = "t3.micro"

  tags = {
    Name = "HelloWorld"
  }
}

resource "aws_security_group" "all_allow" {
  name   = "all_allow"

  ingress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags = {
    Name = "all_allow"
}

}