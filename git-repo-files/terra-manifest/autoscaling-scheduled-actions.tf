##Create Schedule Action
##Schedule Action-1: Increase capacity during business hours
resource "aws_autoscaling_schedule" "increase_capacity_8am" {
  scheduled_action_name  = "increase_capacity_up"
  min_size               = 2
  max_size               = 10
  desired_capacity       = 8
  start_time             = "2025-08-27T11:00:00Z"
  recurrence             = "00 09 * * *"
  autoscaling_group_name = aws_autoscaling_group.my_asg.id
}

##Schedule Action-2: Decrease capacity during business hours
resource "aws_autoscaling_schedule" "decrease_capacity_3pm" {
  scheduled_action_name  = "decrease_capacity_down"
  min_size               = 2
  max_size               = 10
  desired_capacity       = 2
  start_time             = "2025-08-27T19:00:00Z"
  recurrence             = "00 18 * * *"
  autoscaling_group_name = aws_autoscaling_group.my_asg.id
}
