# UAT Environment Configuration
# Testing environment with moderate security settings

# Basic Infrastructure
project_id  = "project-07a61357-b791-4255-a9e"
region      = "europe-west2"
environment = "uat"
name_prefix = "fincore"

# Database Configuration
database_name = "fincore_db"
app_username  = "fincore_app"

# Cloud SQL Configuration (Same as NPE for cost optimization)
cloud_sql_tier                  = "db-f1-micro"  # Same as NPE
cloud_sql_disk_size             = 10             # Same as NPE
cloud_sql_backup_enabled        = false          # Disabled for cost savings
cloud_sql_backup_retention_days = 1              # Minimal retention
cloud_sql_require_ssl           = false          # Relaxed for UAT
delete_protection_enabled       = false          # Disabled for UAT flexibility

# Database Permissions (Similar to NPE for testing)
app_privileges = [
  "SELECT", "INSERT", "UPDATE", "DELETE",
  "CREATE", "DROP", "INDEX", "ALTER",
  "CREATE TEMPORARY TABLES", "LOCK TABLES"
]

# Admin User Configuration
create_admin_user = true # Enable admin user for schema management
