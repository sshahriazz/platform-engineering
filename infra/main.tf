provider "kind" {}
provider "helm" {
  kubernetes {
    config_path = "~/.kube/config"
  }
}

# 1. Create the Cluster
resource "kind_cluster" "default" {
  name = "production-cluster"
  node_image = "kindest/node:v1.35.0"
  
  kind_config {
    kind = "Cluster"
    api_version = "kind.x-k8s.io/v1alpha4"
    node {
      role = "control-plane"
      # IMPORTANT: Map ports so Traefik (Ingress) can listen on localhost
      extra_port_mappings {
        container_port = 80
        host_port      = 80
      }
      extra_port_mappings {
        container_port = 443
        host_port      = 443
      }
    }
  }
}

# 2. Bootstrap Argo CD (The only thing Terraform installs)
resource "helm_release" "argocd" {
  name       = "argocd"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  namespace  = "argocd"
  create_namespace = true
  version    = "6.7.11"

  # Minimal settings for local dev
  set {
    name  = "redis-ha.enabled"
    value = "false"
  }
  
  depends_on = [kind_cluster.default]
}