# Launch Template outputs
## launch_template_id
output "launch_template_id" {
  description = "Launch Template ID"
  value       = aws_launch_template.my_launch_template.id
}

## launch template latset version
output "launch_template_latest_version" {
  description = "Launch Template latest version number"
  value       = aws_launch_template.my_launch_template.latest_version
}

#Autoscaling outputs
## autoscaling_group_id
output "autoscaling_group_id" {
  description = "Autoscaling Group ID"
  value       = aws_autoscaling_group.my_asg.id
}

## autoscaling_group_name
output "autoscaling_group_name" {
  description = "Autoscaling Group name"
  value       = aws_autoscaling_group.my_asg.name
}

## autoscaling_group_arn
output "autoscaling_group_arn" {
  description = "Autoscaling Group ARN"
  value       = aws_autoscaling_group.my_asg.arn
}