##### Tearget Tracking Scaling Policy ####
# TTS - Scaling Policy-1 - Based on CPU Utilization
# Define Autoscaling Policies and Associate them to Autoscaling Group
resource "aws_autoscaling_policy" "avg_cpu_policy_greater_than_xx" {
  name = "${local.name}-avg-cpu-policy-greater-than-xx"
  autoscaling_group_name = aws_autoscaling_group.my_asg.id
  policy_type            = "TargetTrackingScaling"
  estimated_instance_warmup = 180 # default 300 second
  # CPU Utilization is above 50 
  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
    target_value = 50.0
  }
}

# TTS - Scaling Policy-2 - Based on ALB Target Requests
resource "aws_autoscaling_policy" "alb_target_requests_greater_than_yy" {
  name = "${local.name}-alb-target-requests-greater-than-yy"
  autoscaling_group_name = aws_autoscaling_group.my_asg.id
  policy_type            = "TargetTrackingScaling"
  estimated_instance_warmup = 120 # default 300 second
  # Number of requests > 10 completed per target in an Application Load Balancer target group.
  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ALBRequestCountPerTarget"
      resource_label = "${module.alb.arn_suffix}/${module.alb.target_groups["mytg1"].arn_suffix}"
    }
    target_value = 10.0
  }
}

output "asg_build_resource_label" {
  value = "${module.alb.arn_suffix}/${module.alb.target_groups["mytg1"].arn_suffix}"
}