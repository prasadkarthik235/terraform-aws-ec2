# Terraform AWS EC2 Infrastructure

## Overview

This project provisions AWS infrastructure using Terraform.

Resources:
- VPC
- Public Subnet
- Internet Gateway
- Route Table
- Security Group
- EC2 Instance
- IAM Role
- Remote State (S3 + DynamoDB)

## Project Structure

bootstrap/
modules/
environments/
dev/

## Prerequisites

- Terraform >= 1.7
- AWS CLI configured
- Existing AWS account

## Usage

terraform init

terraform plan

terraform apply

terraform destroy

## Features

- Modular architecture
- Remote state
- State locking
- IAM instance profile
- Security groups
- User data bootstrap
