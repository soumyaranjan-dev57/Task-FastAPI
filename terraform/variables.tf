variable "aws_region" {
  description = "AWS region for the Task Manager infrastructure"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "taskmanager"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}