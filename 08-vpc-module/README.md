# VPC Module

## What This Does
A reusable Terraform module that creates a production-ready VPC with public and private subnets dynamically distributed across 1-3 availability zones, an internet gateway, and a NAT instance for private subnet internet access.

## Module Structure
```
08-vpc-module/
  modules/
    main.tf
    variables.tf
    outputs.tf
  examples/
    dev/
      main.tf
    prod/
      main.tf
```

## Inputs
| Variable | Type | Required | Description |
|---|---|---|---|
| cidr_block | string | yes | VPC CIDR block |
| az_count | number | no | Number of AZs to deploy into (1-3), default 2 |
| ami_id | string | yes | AMI ID for NAT instance |
| tags | map(string) | no | Tags to apply to all resources |

## Outputs
*Coming soon*

## To Deploy
```bash
cd examples/dev
terraform init
terraform plan
terraform apply
```

## To Clean Up
```bash
terraform destroy
```

## What I Learned

**Dynamic infrastructure with count**
- Used `count` and `cidrsubnet()` to dynamically create subnets across any number of AZs without repeating resource blocks
- `cidrsubnet()` automatically calculates non-overlapping CIDR blocks for each subnet

**Data sources**
- Used `data "aws_availability_zones"` to dynamically fetch available AZs in the current region — no hardcoded AZ names

**NAT Instance vs NAT Gateway**
- NAT Instance is a regular EC2 configured to forward traffic — cheaper than NAT Gateway
- Requires `source_dest_check = false` and cloud-init to configure IP forwarding and iptables

**Validation blocks**
- Added input validation on `az_count` to enforce 1-3 range with a clear error message