output "server_name" {
  description = "OVH dedicated server service name"
  value       = ovh_dedicated_server.lrde.service_name
}

output "server_ip" {
  description = "Dedicated server public IPv4 address"
  value       = ovh_dedicated_server.lrde.ip
}

output "server_datacenter" {
  description = "Dedicated server datacenter"
  value       = ovh_dedicated_server.lrde.datacenter
}
