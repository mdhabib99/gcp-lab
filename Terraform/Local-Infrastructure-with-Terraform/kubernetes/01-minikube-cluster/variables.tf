variable "cluster_name" {
  description = "Name of the minikube cluster"
  type        = string
  default     = "devops-multinode"

}
variable "node_count" {
  description = "Total Kubernetes nodes"
  type        = number
  default     = 3

  validation {
    condition     = var.node_count >= 2 && var.node_count <= 3
    error_message = "this lab supports 2 or 3 nodes"
  }
}
variable "driver" {
  description = "Minikube infrastructure driver"
  type        = string
  default     = "docker"

}