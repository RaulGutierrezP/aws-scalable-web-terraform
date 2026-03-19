# -------------------------
# LOAD BALANCER
# -------------------------
resource "aws_lb" "this" {
  name               = "app-alb"
  load_balancer_type = "application"
  internal           = false # Confirmamos que es público
  subnets            = var.public_subnets
  security_groups    = [var.alb_sg]

  tags = { Name = "app-alb" }
}

# -------------------------
# TARGET GROUP
# -------------------------
resource "aws_lb_target_group" "this" {
  name     = "app-tg-v2"
  port     = 3000
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  # Importante para actualizaciones sin downtime (Zero Downtime)
  lifecycle {
    create_before_destroy = true
  }

  health_check {
    path                = "/health"
    protocol            = "HTTP"
    matcher             = "200-302" # Más flexible para redirecciones
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }
}

# -------------------------
# LISTENER
# -------------------------
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.this.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.this.arn
  }
}