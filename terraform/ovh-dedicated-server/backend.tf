terraform {
  backend "gcs" {
    bucket = "lrde-terraform-state"
    prefix = "ovh-dedicated-server"
  }
}
