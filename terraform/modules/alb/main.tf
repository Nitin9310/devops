resource "aws_lb" "this" {
  name="${var.env}-alb"
  load_balancer_type = "application"
    security_groups = [var.security_group_id]
    subnets = var.subnets
}

resource "aws_lb_target_group" "this" {
  name="${var.env}-alb-tg"
  port=80
  protocol = "HTTP"
    vpc_id = var.vpc_id

    health_check {
      path = "/"
      interval = 30
      timeout = 5
      healthy_threshold = 2
      unhealthy_threshold = 2
    }
}

resource "aws_lb_listener" "this" {
  load_balancer_arn = aws_lb.this.arn
  port=80
  protocol="HTTP"

  default_action {
    type = "forward"
    target_group_arn = aws_lb_target_group.this.arn
  }
}

resource "aws_autoscaling_attachment" "this" {
  autoscaling_group_name = var.asg_name
  lb_target_group_arn = aws_lb_target_group.this.arn
}