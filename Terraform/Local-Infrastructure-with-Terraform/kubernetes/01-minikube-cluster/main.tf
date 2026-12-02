resource "terraform_data" "minikube_cluster" {
  input = {
    cluster_name = var.cluster_name
    node_count   = var.node_count
    driver       = var.driver
  }

  triggers_replace = [
    var.cluster_name,
    tostring(var.node_count),
    var.driver

  ]
  provisioner "local-exec" {
    command     = "${path.module}/scripts/create-cluster.sh"
    interpreter = ["/usr/bin/env", "bash"]
    environment = {
      CLUSTER_NAME = var.cluster_name
      NODE_COUNT   = tostring(var.node_count)
      DRIVER       = var.driver
    }
  }
  provisioner "local-exec" {

    when = destroy

    command = "${path.module}/scripts/delete-cluster.sh"

    interpreter = ["/usr/bin/env", "bash"]

    environment = {
      CLUSTER_NAME = self.input.cluster_name
    }
  }

}
