variable "ssh_public_key_path" {
  description = "Path to the SSH public key for cloud-init"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}

variable "base_image_path" {
  description = "Path to vm base image"
  type        = string
  default     = "~/debian-12-generic-amd64.qcow2"
}

