# -------------------------
# AMI (Amazon Linux 2)
# -------------------------
data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

# -------------------------
# LAUNCH TEMPLATE
# -------------------------
resource "aws_launch_template" "this" {
  name_prefix   = "app-lt"
  image_id      = data.aws_ami.amazon_linux.id
  instance_type = "t2.micro"

  vpc_security_group_ids = [var.ec2_sg]

  user_data = base64encode(templatefile("${path.module}/user_data.sh", {
  db_endpoint = var.db_endpoint
  db_user     = var.db_user
  db_password = var.db_password
  }))
}

# -------------------------
# AUTO SCALING GROUP
# -------------------------
resource "aws_autoscaling_group" "this" {
  desired_capacity = 2
  max_size         = 3
  min_size         = 1

  vpc_zone_identifier = var.private_subnets

  launch_template {
    id      = aws_launch_template.this.id
    version = "$Latest"
  }

  target_group_arns = [var.target_group_arn]

  health_check_type = "EC2"
}