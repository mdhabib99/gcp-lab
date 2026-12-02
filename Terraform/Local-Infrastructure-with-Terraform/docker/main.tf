#nginx-docker
resource "docker_image" "nginx" {
  name         = "nginx:alpine"
  keep_locally = true

}
resource "docker_network" "lab" {
  name   = "tf-lab-network"
  driver = "bridge"
}
resource "docker_container" "nginx" {
  name    = "tf-lab-nginx"
  image   = docker_image.nginx.image_id
  restart = "unless-stopped"
  memory  = 256

  networks_advanced {
    name = docker_network.lab.name
  }
  ports {
    internal = 80
    external = 18080
    ip       = "127.0.0.1"
    protocol = "tcp"
  }
  labels {
    label = "managed-by"
    value = "terraform"
  }
  labels {
    label = "environment"
    value = "local-lab"
  }
}
