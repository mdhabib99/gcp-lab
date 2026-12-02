output "instance_name" {
  description = "Name of the Compute Engine instance."
  value       = google_compute_instance.terraform.name
}

output "instance_zone" {
  description = "Zone of the Compute Engine instance."
  value       = google_compute_instance.terraform.zone
}

output "instance_external_ip" {
  description = "Ephemeral external IPv4 address, when assigned."
  value       = google_compute_instance.terraform.network_interface[0].access_config[0].nat_ip
}
