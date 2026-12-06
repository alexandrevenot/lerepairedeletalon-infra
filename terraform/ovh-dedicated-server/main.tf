resource "ovh_dedicated_server" "lrde" {
  service_name = "ns3070787.ip-5-135-131.eu"

  display_name    = "ns3070787.ip-5-135-131.eu"
  monitoring      = true
  no_intervention = false

  keep_service_after_destroy = true
  prevent_install_on_import  = true
  prevent_install_on_create  = true

  lifecycle {
    prevent_destroy = true

    ignore_changes = [
      os,
      customizations,
      storage,
      boot_id,
      state
    ]
  }
}
