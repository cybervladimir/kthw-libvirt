resource "libvirt_network" "k8s" {
  name      = "k8snet"
  autostart = true

  forward = {
    mode = "nat"
  }

  domain = {
    name = "k8s.local"
  }

  ips = [
    {
      address = "10.17.3.1"
      prefix  = 24
      dhcp = {
        ranges = [
          {
            start = "10.17.3.10"
            end   = "10.17.3.100"
          }
        ]
      }
    }
  ]
}

