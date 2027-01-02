resource "libvirt_pool" "k8s" {
  name = "k8s-pool"
  type = "dir"
  target = {
    path = "/var/lib/libvirt/images/k8s"
  }
}
