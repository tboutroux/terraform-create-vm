 terraform {
  required_providers {
    proxmox = {
      source  = "Telmate/proxmox"
      version = "3.0.1-rc8"
    }
  }
}

provider "proxmox" {
  pm_tls_insecure     = true
  pm_api_url          = "API_URL"
  pm_parallel         = "1"
  pm_debug            = true
  pm_api_token_id     = "API_TOKEN_ID"
  pm_api_token_secret = "API_TOKEN_SECRET"
}