resource "aws_launch_template" "this" {
  name_prefix = "${var.env}-ec2"
  image_id = var.ami_id
  instance_type = var.instance_type
  iam_instance_profile {
    name = var.instance_profile_name
  }
  
  network_interfaces {
device_index                = 0
  security_groups             = [var.security_group_id]
  associate_public_ip_address = false
    }
  tag_specifications {
    resource_type = "instance"

    tags = {
      name= "${var.env}-ec2"
      environment=var.env
      role="web"
    }
  }
}

resource "aws_autoscaling_group" "this" {
  name_prefix = "${var.env}-asg"
  max_size = 3
  min_size = 1
  desired_capacity = 2

  vpc_zone_identifier=var.subnets

  launch_template {
    id = aws_launch_template.this.id
    version = "$Latest"
  }

  health_check_type = "EC2"
  health_check_grace_period = 60

  tag{
    key = "environment"
    value = var.env
    propagate_at_launch = true
  }
}


