resource "aws_lb_target_group" "app" {
  port     = 8080
  protocol = "HTTP"
  vpc_id   = var.vpc_id
  slow_start = 30
  health_check {
    path = "/"
  }
}

resource "aws_lb" "app" {
  security_groups    = [var.public_security_group_id]
  subnets            = var.public_subnet_ids
}

resource "aws_lb_listener" "app" {
  load_balancer_arn = aws_lb.app.arn
  port              = "443"
  protocol          = "HTTPS"
  certificate_arn   = aws_acm_certificate.app.arn

  default_action {
    type             = "fixed-response"
    fixed_response {
      content_type = "application/json"
      status_code = 403
      message_body = "Access denied"
    }
  }
}

resource "aws_lb_target_group_attachment" "app1" {
  target_group_arn = aws_lb_target_group.app.arn
  target_id        = var.ec2_ids[0]
  port             = 8080
}

resource "aws_lb_target_group_attachment" "app2" {
  target_group_arn = aws_lb_target_group.app.arn
  target_id        = var.ec2_ids[1]
  port             = 8080
}

resource "aws_lb_listener_rule" "from_cloudfront" {
  listener_arn = aws_lb_listener.app.arn
  priority     = 100

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app.arn
  }

  condition {
    http_header {
      http_header_name = "CloudFront-Header"
      values = [var.cloudfront_custom_header]
    }
  }
}
