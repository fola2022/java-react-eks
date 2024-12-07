terraform {
  required_version = ">= 1.5.7, <= 1.10.1"
  required_providers {
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.16.1" 
    }
  }
}