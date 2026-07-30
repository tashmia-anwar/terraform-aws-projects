# Terraform AWS Projects
Learning how to use Terraform and automate cloud infrastructure deployment for AWS.

## Projects

### [01 - Load Balanced Web App](./01-load-balanced-web-app)
Multi-tier application with VPC, EC2 instances, Application Load Balancer (ALB), and S3. Demonstrates high availability across multiple availability zones.

### [02 - Organizations with SCPs](./02-organizations-with-scps)
AWS Organization with Service Control Policies for multi-account governance. Implements regional restrictions and service access controls across organizational units.

### [03 - Remote State Backend](./03-remote-state)
S3 bucket to store Terraform state remotely and prevent concurrent state modifications in team environments using S3 native state locking.

### [04 - IAM Role Module](./04-iam-role-module)
Terraform module that creates IAM roles with configurable trust policies and policy attachments.

### [05 - IAM Access Key Rotation Alerter](./05-iam-access-key-rotation-alerter)
Lambda function that scans for IAM access keys older than 90 days and sends an alert via SNS.

### [06 - GitHub Actions CI/CD](./06-github-actions-cicd)
GitHub Actions workflow that validates and plans Terraform code.

### [07 - MFA Compliance Checker](./07-mfa-compliance-checker)
Lambda function that scans IAM users for missing MFA devices and sends an SNS alert.
Deployed across dev and prod environments using a reusable Terraform module structure.

### [08 - VPC Module](./08-vpc-module)
Terraform module that creates a production-ready VPC with public and private subnets dynamically distributed across 1-3 availability zones, an internet gateway, and a NAT instance for private subnet internet access.

## Tools Used
- Terraform
- AWS (EC2, VPC, ALB, S3, Lambda, SNS, IAM, EventBridge, CloudWatch)
- Python (boto3)
- GitHub Actions
- Git/GitHub
- VS Code

## About
Cloud Engineer with 4+ years of experience across AWS, Azure, and GCP. Building infrastructure automation skills through hands-on Terraform projects.