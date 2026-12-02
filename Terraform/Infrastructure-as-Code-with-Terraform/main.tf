resource "google_compute_instance" "terraform" {
  name         = var.instance_name
  machine_type = var.machine_type

  # The lab changes machine type after the instance is created.
  # Google Cloud requires the instance to stop for this update.
  allow_stopping_for_update = true

  tags = var.network_tags

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    network = var.network_name

    access_config {
      # Allocates an ephemeral external IPv4 address.
    }
  }
}
