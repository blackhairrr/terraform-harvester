terraform {
  required_version = ">= 1.3.0"
  required_providers {
    harvester = {
      source  = "harvester/harvester"
      version = "~> 0.6.0"
    }
  }
}

provider "harvester" {
  kubeconfig = var.harvester_kubeconfig_path
}
