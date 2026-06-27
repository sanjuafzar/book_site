provider "aws" {
  region = "eu-north-1"
}

resource "aws_instance" "web" {
  ami           = "ami-0aba19e56f3eaec05"
  instance_type = "t3.micro"
  key_name      = "jenkins"

  user_data = file("${path.module}/userdata.sh")

  tags = {
    Name = "book-site-server"
  }
}