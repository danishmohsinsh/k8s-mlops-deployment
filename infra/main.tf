resource "null_resource" "minikube_cluster" {
  provisioner "local-exec" {
    command = "minikube start --cpus=2 --memory=4096 --driver=docker -p ${var.cluster_name}"
  }
}

resource "kubernetes_namespace" "mlops_ns" {
  depends_on = [null_resource.minikube_cluster]
  metadata {
    name = var.namespace
  }
}

resource "kubernetes_persistent_volume_claim" "ml_storage" {
  depends_on = [kubernetes_namespace.mlops_ns]
  metadata {
    name      = "ml-models-pvc"
    namespace = var.namespace
  }
  spec {
    access_modes = ["ReadWriteOnce"]
    resources {
      requests = {
        storage = "2Gi"
      }
    }
  }
}
