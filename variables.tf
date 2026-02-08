variable "vpc_id" {
  description = "VPC ID where resources will be deployed"
  type        = string
}
variable "alb_sg_id" {
  description = "Security Group ID for the Application Load Balancer"
  type        = string
}
variable "private_subnet_ids" {
  description = "List of private subnet IDs for ECS instances"
  type        = list(string)
}
variable "public_subnet_ids" {
  description = "List of private subnet IDs for ECS instances"
  type        = list(string)
}