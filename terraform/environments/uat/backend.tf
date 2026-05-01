terraform {
  backend "gcs" {
    bucket = "fincore-uat-terraform-state"
    prefix = "uat"
  }
}
