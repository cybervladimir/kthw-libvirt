resource "libvirt_volume" "base" {
  name = "main.qcow2"
  pool = libvirt_pool.k8s.name
  target = {
    format = {
      type = "qcow2"
    }
  }

  create = {
    content = {
      url = pathexpand(var.base_image_path)
    }
  }
}

# cow volume for optimization
resource "libvirt_volume" "k8s" {
  name     = "overlay.qcow2"
  pool     = libvirt_pool.k8s.name
  capacity = 10737418240 # 10 GB
  target = {
    format = {
      type = "qcow2"
    }
  }

  backing_store = {
    path = libvirt_volume.base.path
    format = {
      type = "qcow2"
    }
  }
}
