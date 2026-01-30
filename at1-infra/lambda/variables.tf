variable "aws_region" {
  type        = string
  description = "AWS region"
  default     = "eu-west-3"
}

variable "function_name" {
  type        = string
  description = "Lambda function name"
  default     = "ecf-devops-hello-lambda"
}
