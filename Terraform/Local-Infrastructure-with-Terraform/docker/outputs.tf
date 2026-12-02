
output "container_name" {
  value = docker_container.nginx.name
}

output "container_id" {
  value = docker_container.nginx.id
}

output "network_name" {
  value = docker_network.lab.name
}

output "nginx_url" {
  value = "http://127.0.0.1:18080"
}

