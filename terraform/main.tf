resource "proxmox_virtual_environment_vm" "management" {
  name                                 = "management-01"
  description                          = "Management VM managed by Terraform"
  node_name                            = var.node_name
  vm_id                                = var.vm_id
  pool_id                              = var.pool_id
  delete_unreferenced_disks_on_destroy = false

  clone {
    vm_id = var.template_id
    full  = true
  }

  cpu {
    cores = 2
  }

  memory {
    dedicated = 2048
  }

  scsi_hardware = "virtio-scsi-pci"
  boot_order    = ["scsi0"]

  disk {
    datastore_id = var.datastore_id
    interface    = "scsi0"
    size         = 25
    discard      = "on"
  }

  network_device {
    bridge = var.network_bridge
    model  = "virtio"
  }

  initialization {
    datastore_id = var.datastore_id

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }

    user_account {
      username = "ubuntu"
      keys = [
        trimspace(file(pathexpand(var.ssh_public_key_path)))
      ]
    }
  }

  agent {
    enabled = false
  }

  started = true
  on_boot = true
}
