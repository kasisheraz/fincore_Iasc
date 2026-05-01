# UAT Environment Configuration

## Overview
User Acceptance Testing (UAT) environment for Fincore application.

## Infrastructure
- **Environment:** uat
- **Region:** europe-west2 (London)
- **Database Tier:** db-f1-micro (shared CPU, 0.6 GB RAM) - Same as NPE
- **Disk Size:** 10 GB
- **Backups:** Disabled (cost optimization)

## Resources Created
- Cloud SQL Instance: `fincore-uat-db`
- Database: `fincore_db`
- Users: `fincore_app`, `fincore_admin`
- VPC Connector: `uat-connector`
- Secrets: Stored in Secret Manager

## Terraform Commands

### Initialize
```bash
cd terraform/environments/uat
terraform init -backend-config=backend.conf
```

### Plan
```bash
terraform plan -var-file=terraform.tfvars
```

### Apply
```bash
terraform apply -var-file=terraform.tfvars
```

### Destroy
```bash
terraform destroy -var-file=terraform.tfvars
```

## Accessing the Database

### Via Cloud SQL Proxy
```bash
cloud_sql_proxy -instances=project-07a61357-b791-4255-a9e:europe-west2:fincore-uat-db=tcp:3307
mysql -h 127.0.0.1 -P 3307 -u fincore_app -p fincore_db
```

### Direct Connection (from Cloud Run)
```
Host: /cloudsql/project-07a61357-b791-4255-a9e:europe-west2:fincore-uat-db
Database: fincore_db
User: fincore_app
```

## Cost Estimate
- **Monthly:** ~$23 (Same as NPE)
  - Cloud SQL (db-f1-micro): ~$10
  - Storage (10 GB): ~$2
  - Backups: $0 (disabled)
  - VPC Connector: ~$10

## Status
- Created: 2026-05-01
- Last Updated: 2026-05-01
- Status: Active
