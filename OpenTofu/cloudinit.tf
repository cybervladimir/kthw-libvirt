# ssh hostname user
resource "libvirt_cloudinit_disk" "k8s_init" {
  name = "k8s-init.iso"

  meta_data = yamlencode({
    instance-id    = "k8s-test"
    local-hostname = "k8s-webserver"
  })

  user_data = <<-EOF
    #cloud-config
    users:
      - name: debian
        sudo: ALL=(ALL) NOPASSWD:ALL
        groups: sudo
        shell: /bin/bash
        ssh_authorized_keys:
          - ${trimspace(file(pathexpand(var.ssh_public_key_path)))}
  EOF
}

# upload iso to pool
resource "libvirt_volume" "k8s_init" {
  name = "k8s-init.iso"
  pool = libvirt_pool.k8s.name

  create = {
    content = {
      url = libvirt_cloudinit_disk.k8s_init.path
    }
  }
}

