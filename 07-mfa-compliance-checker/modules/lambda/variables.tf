variable "environment" {
  description = "Environment name"
  type        = string
}

variable "scheduler_policy_arns" {
  description = "Policies to attach to EventBridge Scheduler IAM role"
  type        = list(string)
}

variable "lambda_policy_arns" {
  description = "Policies to attach to Lambda IAM role"
  type        = list(string)
}

variable "description" {
  description = "Description of the IAM role"
  type        = string
  default     = ""
}

variable "cron_schedule" {
  description = "Schedule name for Lambda function trigger"
  type        = string
}

variable "email" {
  description = "Email address to subscribe to SNS alerts"
  type        = string
}

variable "tags" {
  description = "Tags to apply"
  type        = map(string)
  default     = {}
}