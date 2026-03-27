# Infrastructure as Code with Terraform & Ansible

## Overview
Automated provisioning and configuration of a three-tier infrastructure on AWS using Terraform and Ansible.

## Architecture
- **Web tier** — Nginx reverse proxy (Amazon Linux 2)
- **App tier** — Application server (Amazon Linux 2)
- **DB tier** — PostgreSQL 14 database (Amazon Linux 2)

## Tools Used
- Terraform — EC2 instance provisioning
- Ansible 9.x / ansible-core 2.16 — configuration management
- AWS EC2 — cloud infrastructure
- PostgreSQL 14 — database
- Nginx — web server

## What It Does
- Provisions three EC2 instances via Terraform
- Hardens all servers (disables root SSH, sets UTC timezone)
- Installs and configures Nginx on the web tier
- Installs and configures PostgreSQL on the db tier
- Creates application database and user with correct privileges
- Fully idempotent — safe to run multiple times

## How To Run
```bash
# Provision infrastructure
cd terraform/
terraform init && terraform apply

# Configure servers
cd ../ansible/
ansible-playbook site.yml
```

## Lessons Learned
- ansible-core 2.19 requires Python 3.9+ on targets — pinned to 2.16 for Amazon Linux 2 compatibility
- Amazon Linux 2 requires extras repos enabled before installing nginx and postgresql
- psycopg2 must be installed for the specific Python interpreter used by Ansible

## Author

**[Petru Astefanoaie]**
Systems Administrator → DevOps Engineer
[LinkedIn URL](https://www.linkedin.com/in/petru-astefanoaie) | [GitHub URL](https://github.com/Petru93)