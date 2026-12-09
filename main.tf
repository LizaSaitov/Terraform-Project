resource "aws_instance" "builder" {
  ami           = var.AMIS[var.AWS_REGION]
  instance_type = "t3.micro"

  key_name               = aws_key_pair.builder_key.key_name
  vpc_security_group_ids = [aws_security_group.main.id]
  subnet_id              = aws_subnet.public.id

  user_data = <<-EOF
    #!/bin/bash

    dnf update -y
    dnf install -y docker
    systemctl enable --now docker
    usermod -aG docker ec2-user
    mkdir -p /usr/local/lib/docker/cli-plugins
    curl -SL https://github.com/docker/compose/releases/latest/download/docker-compose-linux-x86_64 \
    -o /usr/local/lib/docker/cli-plugins/docker-compose
    chmod +x /usr/local/lib/docker/cli-plugins/docker-compose 
    curl -sfL https://get.k3s.io | sh -
    systemctl enable k3s
    systemctl start k3s
 EOF

  tags = {
    Name = "builder"
  }
}

