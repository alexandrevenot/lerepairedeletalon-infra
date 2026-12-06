terraform {
  backend "gcs" {
    bucket = "lrde-terraform-state"
    prefix = "mongodb-atlas"
  }
}
