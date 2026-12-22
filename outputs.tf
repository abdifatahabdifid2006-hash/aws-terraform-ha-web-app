output "vpc_id" {
  description = "ID of the project VPC"
  value       = aws_vpc.main.id
}

output "load_balancer_dns" {
  description = "Public DNS address of the Application Load Balancer"
  value       = aws_lb.main.dns_name
}

output "load_balancer_url" {
  description = "URL of the web application"
  value       = "http://${aws_lb.main.dns_name}"
}

output "autoscaling_group_name" {
  description = "Name of the Auto Scaling Group"
  value       = aws_autoscaling_group.web.name
}

output "target_group_arn" {
  description = "ARN of the EC2 target group"
  value       = aws_lb_target_group.web.arn
}
