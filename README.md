# AWS Highly Available Web Application with Terraform

## Project Overview

This project demonstrates how to build and deploy a highly available web application on AWS using Terraform.

The infrastructure distributes incoming HTTP traffic through an Application Load Balancer and runs EC2 web servers across two Availability Zones. An Auto Scaling Group maintains the desired number of instances and can scale based on CPU utilization.

The infrastructure is managed as code using Terraform.

## Architecture

The project includes:

- **Amazon VPC:** Custom VPC with a `10.0.0.0/16` CIDR block.
- **Public Subnets:** Two public subnets across separate Availability Zones.
- **Internet Gateway:** Provides internet connectivity.
- **Application Load Balancer:** Distributes incoming HTTP traffic.
- **EC2 Instances:** Amazon Linux 2023 running Apache HTTP Server.
- **Auto Scaling Group:** Maintains two instances, with a maximum capacity of three.
- **Target Tracking Scaling:** Targets average CPU utilization of 50%.
- **CloudWatch Alarm:** Monitors CPU utilization and triggers an alarm above 80%.
- **AWS Systems Manager:** Allows instance management without SSH access.
- **IAM:** Provides EC2 instances with the permissions required for Systems Manager.

## AWS Services and Technologies

- Amazon EC2
- Amazon VPC
- Application Load Balancer
- EC2 Auto Scaling
- Amazon CloudWatch
- AWS Systems Manager
- AWS IAM
- Terraform
- Amazon Linux 2023
- Apache HTTP Server

## Deployment

The infrastructure was provisioned using Terraform through AWS CloudShell.

### Terraform Commands

Initialize Terraform:

```bash
terraform init
```

Format the configuration:

```bash
terraform fmt
```

Validate the configuration:

```bash
terraform validate
```

Review the deployment plan:

```bash
terraform plan
```

Deploy the infrastructure:

```bash
terraform apply
```

Retrieve the application URL:

```bash
terraform output load_balancer_url
```

To remove the infrastructure and stop ongoing resource charges:

```bash
terraform destroy
```

## Screenshots

Screenshots of the deployed application, AWS resources, and Terraform configuration will be included in the `screenshots/` directory.

## What I Learned

Through this project, I gained hands-on experience with:

- Building AWS infrastructure using Infrastructure as Code.
- Deploying resources across multiple Availability Zones.
- Configuring an Application Load Balancer and target groups.
- Managing EC2 instances with Auto Scaling.
- Implementing CPU-based scaling policies.
- Monitoring infrastructure with CloudWatch.
- Using IAM roles and Systems Manager for instance management.
- Validating and deploying infrastructure with Terraform.

## Project Goal

The goal was to gain practical cloud engineering experience by designing, deploying, and managing AWS infrastructure using Terraform.
