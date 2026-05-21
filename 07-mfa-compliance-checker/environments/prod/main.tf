terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

locals {
  environment = "prod"
}

module "lambda_mfa_check" {
  source = "../../modules/lambda"

  environment = local.environment

  lambda_policy_arns = [
    "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
  ]

  scheduler_policy_arns = [
    "arn:aws:iam::aws:policy/service-role/AWSLambdaRole"
  ]

  cron_schedule = "cron(0 14 * * ? *)"

  email = "tashmia.anwar20@gmail.com"

  tags = {
    Environment = local.environment
    ManagedBy   = "terraform"
  }
}