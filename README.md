# aws-iac

[![CI](https://github.com/eshamishra131/aws-iac/actions/workflows/ci.yml/badge.svg)](https://github.com/eshamishra131/aws-iac/actions/workflows/ci.yml)

Terraform for a small AWS setup (VPC, ALB, bastion, app Auto Scaling Group) and Ansible to configure the app servers.

```
public subnets:   ALB, bastion, NAT gateway
private subnets:  ASG running Amazon Linux 2023 + nginx
```

Two AZs. The ALB is the only way in over HTTP, and SSH to the app servers goes through the bastion.
State lives in S3, one workspace per environment.

## Layout

```
terraform/
  bootstrap/        S3 bucket for remote state (run once)
  modules/vpc       VPC, subnets, IGW, NAT, routes
  modules/alb       load balancer, target group, listener
  modules/compute   bastion, launch template, ASG, scaling policy
  envs/             dev.tfvars, prod.tfvars
ansible/
  inventories/      aws_ec2 dynamic inventory
  roles/            common, hardening, app
  site.yaml
```

## Requirements

- Terraform >= 1.10
- AWS credentials and an EC2 key pair in `ap-south-1`
- For Ansible: `pip install ansible boto3 botocore`

## Setup

Create the state bucket:

```bash
cd terraform/bootstrap
terraform init
terraform apply -var="state_bucket_name=<unique-bucket-name>"
```

Then in `terraform/`, copy the two example files and fill them in. Both are gitignored.

```bash
cp backend.hcl.example backend.hcl
cp local.auto.tfvars.example local.auto.tfvars
```

## Deploy

```bash
cd terraform
terraform init -backend-config=backend.hcl
terraform workspace select -or-create dev
terraform apply -var-file=envs/dev.tfvars
```

The site is at `http://<alb_dns_name>` once the instances pass health checks.

## Configure with Ansible

```bash
cd ansible
ansible-galaxy collection install -r requirements.yaml
ssh-add ~/.ssh/<key>.pem
export BASTION_IP=$(terraform -chdir=../terraform output -raw bastion_public_ip)
ansible-playbook site.yaml --limit env_dev
```

## Tear down

```bash
cd terraform
terraform destroy -var-file=envs/dev.tfvars
```

The NAT gateway and ALB are billed by the hour, so don't leave them running.
