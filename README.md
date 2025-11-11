# aws-terraform-vpc-ec2

Terraform configuration that provisions a basic AWS VPC and a public EC2 instance.  
This project is part of my DevOps portfolio and demonstrates core Infrastructure as Code (IaC) and AWS networking concepts.

## What This Project Creates

- VPC (10.0.0.0/16) with DNS support enabled
- Public subnet (10.0.1.0/24)
- Internet Gateway and public route table
- Security group allowing HTTP (80) and SSH (22) from the internet
- EC2 instance in the public subnet with a simple web page

## Files

- `main.tf` — Defines the AWS resources (VPC, subnet, Internet Gateway, route table, security group, EC2 instance, AMI data source).
- `variables.tf` — Input variables such as `aws_region` and `project_name`.
- `outputs.tf` — Useful outputs like VPC ID, subnet ID, instance public IP, and web URL.
- `.gitignore` — Ignores Terraform state files and local environment files.
- `README.md` — Project documentation (this file).

## Prerequisites

- AWS account
- Terraform installed
- AWS credentials configured locally with sufficient permissions for:
  - VPC
  - EC2
  - Internet Gateway
  - Security groups
  - Route tables

You can configure credentials using one of:
- `aws configure` (AWS CLI)
- Environment variables (`AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_DEFAULT_REGION`)
- Shared credentials file

## Usage

Initialize the working directory:

    terraform init

Review the execution plan:

    terraform plan

Apply the configuration and create the resources:

    terraform apply

Confirm with `yes` when prompted.

After a successful apply, Terraform will output:

- `vpc_id`
- `public_subnet_id`
- `instance_public_ip`
- `web_url`

Open the `web_url` in your browser to see the web page served by the EC2 instance.

## Clean Up

To destroy all resources created by this configuration:

    terraform destroy

Confirm with `yes` when prompted.

## Notes

- This setup is intended for learning and portfolio purposes.
- Security group allows SSH (22) and HTTP (80) from `0.0.0.0/0`. In production, you should restrict access to trusted IP ranges.
- The instance user data installs and starts a basic HTTP server with a simple HTML page.
