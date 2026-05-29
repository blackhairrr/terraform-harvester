# Look up the pre-uploaded VM image
data "harvester_image" "ubuntu" {
  name      = var.image_name
  namespace = var.image_namespace
}

# Create the custom VLAN network
resource "harvester_network" "vlan" {
  name                 = var.vlan_network_name
  namespace            = var.vlan_network_namespace
  vlan_id              = var.vlan_id
  cluster_network_name = var.vlan_cluster_network
}

# Create the Virtual Machine
resource "harvester_virtualmachine" "vm" {
  name                 = var.vm_name
  namespace            = var.vm_namespace
  restart_after_update = true

  cpu    = var.cpu_cores
  memory = var.memory_size

  # Network configuration
  network_interface {
    name           = "nic-0"
    network_name   = harvester_network.vlan.id
    wait_for_lease = true
  }

  # Root disk configuration cloned from the image
  disk {
    name        = "rootdisk"
    type        = "disk"
    size        = var.disk_size
    bus         = "virtio"
    boot_order  = 1
    image       = data.harvester_image.ubuntu.id
    auto_delete = true
  }

  # Cloud-init user data configuration
  cloudinit {
    user_data = templatefile("${path.module}/cloud-config.tpl", {
      ssh_username   = var.ssh_username
      ssh_public_key = var.ssh_public_key
    })
  }
}
