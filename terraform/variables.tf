variable "node_name" {
  type        = string
  description = "Target Proxmox node"
}

variable "pool_id" {
  type        = string
  description = "Target resource pool"
}

variable "template_id" {
  type        = number
  description = "Source Cloud-Init template ID"
}

variable "datastore_id" {
  type        = string
  description = "Target VM datastore"
}

variable "network_bridge" {
  type        = string
  description = "Target network bridge"
}

variable "vm_id" {
  type        = number
  description = "Virtual machine ID"
}

variable "ssh_public_key_path" {
  type        = string
  description = "Path to the SSH public key"
  default     = "~/.ssh/homelab_ed25519.pub"
}
