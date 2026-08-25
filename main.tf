resource "aws_launch_template" "bar_project_ha_lt" {
  name_prefix   = "bar-project-app-"
  description   = "Standard template for web server instances"
  image_id      = "ami-011c04cb040289c2a"
  instance_type = "t3.micro"
  key_name      = "mine"
  user_data     = filebase64("userdata.sh")

  iam_instance_profile {
    name = aws_iam_instance_profile.ec2_profile.id
  }

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.bar_project_ha_sg.id]
  }

}

resource "aws_autoscaling_group" "bar_project_ha_asg" {
  name_prefix         = "bar-project-ha-asg-"
  min_size            = 3
  max_size            = 6
  desired_capacity    = 3 # Updated to match or exceed min_size
  vpc_zone_identifier = ["subnet-0786e56b84ef0b03f", "subnet-02b27a6ac45ce1437", "subnet-0fef3d105e522253a"]

  launch_template {
    id      = aws_launch_template.bar_project_ha_lt.id
    version = "$Latest"
  }

  tag {
    key                 = "name"
    value               = "bar-project-ha-asg"
    propagate_at_launch = true
  }
}


