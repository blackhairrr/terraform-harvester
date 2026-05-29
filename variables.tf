variable "harvester_kubeconfig_path" {
  description = "The local path to the Harvester kubeconfig file"
  type        = string
  default     = "~/.kube/config"
}

variable "vm_name" {
  description = "The name of the Virtual Machine"
  type        = string
  default     = "ubuntu24-vm"
}

variable "vm_namespace" {
  description = "The namespace where the VM will be provisioned"
  type        = string
  default     = "default"
}

variable "image_name" {
  description = "The resource name of the pre-uploaded VM image (e.g., image-xxxxx)"
  type        = string
}

variable "image_namespace" {
  description = "The namespace where the VM image is located"
  type        = string
  default     = "harvester-public"
}

variable "vlan_network_name" {
  description = "The name of the VLAN network to create and attach the VM to"
  type        = string
  default     = "vlan100"
}

variable "vlan_network_namespace" {
  description = "The namespace for the VLAN network resource"
  type        = string
  default     = "default"
}

variable "vlan_id" {
  description = "The VLAN ID (between 1 and 4094)"
  type        = number
  default     = 100
}

variable "vlan_cluster_network" {
  description = "The physical cluster network to associate the VLAN network with"
  type        = string
  default     = "mgmt"
}

variable "cpu_cores" {
  description = "Number of CPU cores for the VM"
  type        = number
  default     = 2
}

variable "memory_size" {
  description = "Memory size for the VM (e.g., 2Gi, 4Gi)"
  type        = string
  default     = "4Gi"
}

variable "disk_size" {
  description = "The storage size of the VM's OS root disk (e.g., 20Gi)"
  type        = string
  default     = "20Gi"
}

variable "ssh_username" {
  description = "The username created in the VM via cloud-init"
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_key" {
  description = "The SSH public key to inject into the VM for cloud-init access"
  type        = string
}
