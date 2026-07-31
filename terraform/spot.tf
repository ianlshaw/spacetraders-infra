#data "aws_ami" "example" {
#  most_recent = true
#  owners      = ["self"]
#  filter {
#    name   = "architecture"
#    values = ["arm64"]
#  }
#  filter {
#    name   = "name"
#    values = ["spacetraders-1785270034"]
#  }
#}

resource "aws_launch_template" "example" {
  name_prefix   = "example-lt-"
#  image_id      = data.aws_ami.example.id # replace with a real AMI
  image_id      = "ami-0c73fdcf194cec24c"
  instance_type = "t4g.nano"
  iam_instance_profile {
    arn = aws_iam_instance_profile.this.arn
  }
}

resource "aws_autoscaling_group" "spot_singleton" {
  availability_zones = [ "eu-west-2a", "eu-west-2b", "eu-west-2c" ]
  min_size         = 1
  max_size         = 1
  desired_capacity = 1

  mixed_instances_policy {
    launch_template {
      launch_template_specification {
        launch_template_id = aws_launch_template.example.id
        version            = "$Latest"
      }

      override { instance_type = "t2.micro" }
      override { instance_type = "t3.micro" }
      override { instance_type = "t3a.micro" }

      
    }

    instances_distribution {
      spot_allocation_strategy = "price-capacity-optimized"
      on_demand_percentage_above_base_capacity = 0
    }
  }

  capacity_rebalance = false
  ignore_failed_scaling_activities = true
  wait_for_capacity_timeout = 0
  health_check_type = "EC2"
}
