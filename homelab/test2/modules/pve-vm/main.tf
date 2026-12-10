terraform {

  required_providers {
    proxmox = {
      source  = "telmate/proxmox"
      version = "3.0.2-rc10"
    }
  }
}

resource "proxmox_vm_qemu" "k3s" {
  target_node = "ph-jht-cl02-pve01"
  clone       = "Ubuntu-26.04-Template"
  full_clone  = true

  name = "test"
  vmid = var.vm-id

  agent              = 1
  power_state        = "running"
  start_at_node_boot = true

  startup_shutdown {
    order = -1
  }

  vga {
    type = "serial0"
  }
  serial {
    id   = 0
    type = "socket"
  }

  cpu {
    cores = 2
  }
  memory = 4092

  scsihw = "virtio-scsi-pci"

  cicustom = "user=local:snippets/test.yaml"
#  ciuser = "serveradmin"
#  cipassword = "serveradmin"
#  ipconfig0 = "ip=10.101.0.2/28,gw=10.101.0.1"
#  ciupgrade  = false
#  nameserver = "1.1.1.1"

  disk {
    type    = "cloudinit"
    storage = "local-lvm"
    slot    = "ide2"
  }
  disk {
    size    = "10G"
    type    = "disk"
    storage = "local-lvm"
    discard = false
    slot    = "scsi0"
  }

  network {
    model     = "virtio"
    bridge    = "vmbr0"
    firewall  = false
    link_down = false
    id        = 0
  }
}