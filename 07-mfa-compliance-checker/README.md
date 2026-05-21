# MFA Compliance Checker

## What This Does
Lambda function that scans IAM users for missing MFA devices and sends an SNS alert.
Deployed across dev and prod environments using a reusable Terraform module structure.

## Infrastructure
- EventBridge Scheduler rule (daily cron schedule)
- Lambda function (Python 3.12)
- IAM execution role (via Project 04 module)
- SNS topic with KMS encryption and email subscription

## To Deploy
```bash
cd lambda
zip handler.zip handler.py
cd ../environments/dev  # or prod
terraform init
terraform plan
terraform apply
```

## To Clean Up
```bash
terraform destroy
```

## What I Learned

**Modules**
- Reused Project 04's IAM role module for the Lambda execution role instead of re-writing IAM resources from scratch

**Lambda + Python**
- Wrote a Python handler using boto3 to list IAM users, check for MFA devices attached to user, and trigger SNS alerts for missing MFA devices

**SNS**
- Integrated SNS with Lambda for automated email alerting with KMS encryption at rest

**EventBridge Scheduler**
- Used a cron schedule to trigger Lambda daily without any manual intervention