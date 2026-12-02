output "cluster_name" {
  description = "Minikube cluster profile"
  value       = var.cluster_name
}
output "node_count" {
  value = var.node_count
}
output "driver" {
  value = var.driver
}