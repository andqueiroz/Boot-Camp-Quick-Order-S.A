# --- CORREÇÃO: Busca automática da imagem correta para us-east-1 ---
data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
}

# Load Balancer
resource "aws_lb" "main" {
  name               = "${var.project_name}-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb.id]
  subnets            = aws_subnet.public[*].id
}

resource "aws_lb_target_group" "main" {
  name     = "${var.project_name}-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.main.id
  health_check {
    path = "/"
    matcher = "200"
  }
}

resource "aws_lb_listener" "front_end" {
  load_balancer_arn = aws_lb.main.arn
  port              = "80"
  protocol          = "HTTP"
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.main.arn
  }
}

# Launch Template
resource "aws_launch_template" "app" {
  name_prefix   = "${var.project_name}-lt-"
  
  # Usa o ID encontrado pelo Terraform automaticamente
  image_id      = data.aws_ami.amazon_linux_2023.id
  
  instance_type = "t3.micro"

  network_interfaces {
    associate_public_ip_address = false
    security_groups             = [aws_security_group.ec2.id]
  }

  user_data = base64encode(<<-EOF
              #!/bin/bash
              yum update -y
              yum install -y httpd
              systemctl start httpd
              systemctl enable httpd

              cat <<EOT > /var/www/html/index.html
              <!DOCTYPE html>
              <html lang="pt-BR">
              <head>
                  <meta charset="UTF-8">
                  <title>Boot Camp Quick Order S.A</title>
                  <style>
                      body { font-family: sans-serif; text-align: center; padding: 50px; background-color: #f8f9fa; }
                      .container { background: white; max-width: 800px; margin: 0 auto; padding: 40px; border-radius: 10px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
                      h1 { color: #007bff; }
                      .badge { background: #28a745; color: white; padding: 5px 10px; border-radius: 4px; }
                  </style>
              </head>
              <body>
                  <div class="container">
                      <h1>Boot Camp Quick Order S.A</h1>
                      <h2>Portal de Pedidos</h2>
                      <p><strong>Status:</strong> <span class="badge">Online</span></p>
                      <p><strong>Servidor:</strong> $(hostname -f)</p>
                      <p><strong>Região:</strong> ${var.aws_region}</p>
                  </div>
              </body>
              </html>
              EOT
              EOF
  )

  tag_specifications {
    resource_type = "instance"
    tags = { Name = "${var.project_name}-web-server" }
  }
}

# Auto Scaling Group
resource "aws_autoscaling_group" "main" {
  name                = "${var.project_name}-asg"
  vpc_zone_identifier = aws_subnet.private_app[*].id
  target_group_arns   = [aws_lb_target_group.main.arn]
  min_size            = 2
  max_size            = 4
  desired_capacity    = 2

  launch_template {
    id      = aws_launch_template.app.id
    version = "$Latest"
  }
}