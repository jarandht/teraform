terraform {

  required_providers {
    proxmox = {
      source  = "telmate/proxmox"
      version = "3.0.2-rc10"
    }
  }

  backend "s3" {}
}

provider "proxmox" {
    pm_api_url          = "https://10.101.0.11:8006/api2/json"
    pm_api_token_id     = "root@pam!test"
    pm_api_token_secret = "ceb6f182-08db-4fce-b9f9-91a5366029b7"
    pm_tls_insecure     = true
}

module "vm" {
  source         = "./modules/pve-vm"
  vm-id = 100
}