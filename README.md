# VPC + EC2 Web Server (Terraform)

A custom AWS VPC provisioned from scratch with Terraform, running a live nginx
web server — no default VPC, no manual console clicks.

## What this builds

- A VPC (`10.0.0.0/16`) with DNS support enabled
- A **public subnet** (`10.0.1.0/24`) routed to an Internet Gateway
- A **private subnet** (`10.0.2.0/24`) with its own route table (no internet
  route yet — ready for a NAT gateway later)
- A security group allowing HTTP from anywhere and SSH only from my IP
- An EC2 instance (Amazon Linux 2023) in the public subnet, bootstrapped via
  `user_data` to install and start nginx

## Why

This project exists to demonstrate core AWS networking fundamentals
(VPC/subnets/route tables/IGW/security groups) built entirely as code, plus
basic EC2 provisioning and bootstrapping — the building blocks most other AWS
infrastructure sits on top of.

## Usage

```bash
cp terraform.tfvars.example terraform.tfvars
# edit terraform.tfvars with your IP and an existing EC2 key pair name

terraform init
terraform plan
terraform apply
```

After apply, Terraform prints the instance's public IP. Visit it in a
browser — you should see a page confirming the server is live.

```bash
terraform destroy
```

## Architecture

```
                 Internet
                     |
              Internet Gateway
                     |
   VPC (10.0.0.0/16) |
   ├── Public Subnet (10.0.1.0/24) —— EC2 (nginx) —— routed to IGW
   └── Private Subnet (10.0.2.0/24) —— no internet route (yet)
```

## Stack

Terraform · AWS (VPC, EC2, Security Groups) · Amazon Linux 2023 · nginx

## Notes / next steps

- The private subnet currently has no outbound path — adding a NAT gateway
  would be the natural next iteration.
- `terraform.tfvars` is gitignored; use the `.example` file as a template.
