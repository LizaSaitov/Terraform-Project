resource "aws_instance" "builder" {
  ami           = var.AMIS[var.AWS_REGION]
  instance_type = "t3.micro"

  key_name               = aws_key_pair.builder_key.key_name
  vpc_security_group_ids = [aws_security_group.main.id]
  subnet_id              = aws_subnet.public.id

  tags = {
    Name = "builder"
  }
}

