resource "libvirt_domain" "k8s_test" {
  name        = "k8s-test"
  memory      = 1024
  memory_unit = "MiB"
  vcpu        = 1
  type        = "kvm"
  running     = true

  features = {
    acpi = true
    apic = {}
  }

  os = {
    type         = "hvm"
    type_arch    = "x86_64"
    type_machine = "q35"
  }

  devices = {
    disks = [
      {
        driver = {
          name = "qemu"
          type = "qcow2"
        }
        source = {
          volume = {
            pool   = libvirt_pool.k8s.name
            volume = libvirt_volume.k8s.name
          }
        }
        target = {
          dev = "vda"
          bus = "virtio"
        }
      },

      {
        device = "cdrom"
        source = {
          volume = {
            pool   = libvirt_pool.k8s.name
            volume = libvirt_volume.k8s_init.name
          }
        }
        target = {
          dev = "sda"
          bus = "sata"
        }
      }
    ]

    interfaces = [
      {
        model = {
          type = "virtio"
        }
        source = {
          network = {
            network = libvirt_network.k8s.name
          }
        }
      }
    ]

    consoles = [
      {
        type = "pty"
        target = {
          type = "serial"
          port = 0
        }
      }
    ]
  }
}
