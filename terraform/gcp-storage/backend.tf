terraform {
  backend "gcs" {
    bucket = "lrde-terraform-state"
    prefix = "gcp-storage"
  }
}