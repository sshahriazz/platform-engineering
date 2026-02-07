terraform {
  required_version = ">= 1.0"
  required_providers {
    kind = {
      source = "tehcyx/kind"
      version = "0.10.0"
    }
    helm = {
      source = "hashicorp/helm"
      version = "2.17.0"
    }
    kubernetes = {
      source = "hashicorp/kubernetes"
      version = "2.35.1"
    }
  }
}
