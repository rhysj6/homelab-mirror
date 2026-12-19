terraform {
  required_version = ">= 1.11.1"
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "2.38.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "3.3.0"
    }
    minio = {
      source  = "aminueza/minio"
      version = "3.48.2"
    }
    b2 = {
      source  = "Backblaze/b2"
      version = "0.15.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.9.1"
    }
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "5.30.0"
    }
    infisical = {
      source  = "Infisical/infisical"
      version = "0.20.32"
    }
    talos = {
      source  = "siderolabs/talos"
      version = "0.12.0"
    }
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.127.0"
    }
    authentik = {
      source  = "goauthentik/authentik"
      version = "2026.11.0"
    }
    netbox = {
      source  = "e-breuninger/netbox"
      version = "6.0.1"
    }
  }
}
