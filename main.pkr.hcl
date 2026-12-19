packer {
  required_plugins {
    qemu = {
      source  = "github.com/hashicorp/qemu"
      version = ">= 1.1.0"
    }
    ansible = {
      source  = "github.com/hashicorp/ansible"
      version = "1.1.3"
    }
  }
}

source "qemu" "ubuntu" {
  iso_url          = "https://cloud-images.ubuntu.com/jammy/current/jammy-server-cloudimg-amd64.img"
  iso_checksum     = "sha256:9d01286c70ac21a4ba3753e207d972644c4da213d1e71daa26e5544e94a25c91"
  disk_image       = true
  format           = "qcow2"
  disk_size        = "12G"
  accelerator      = "tcg"
  headless         = true
  memory           = 2048
  cpus             = 2
  disk_interface   = "virtio"
  net_device       = "virtio-net"
  output_directory = "${path.root}/artifacts/qemu"
  vm_name          = "cloud-hw13.qcow2"

  cd_files = [
    "${path.root}/packer/cloud-init/user-data",
    "${path.root}/packer/cloud-init/meta-data"
  ]
  cd_label = "cidata"

  ssh_username           = "packer"
  ssh_private_key_file   = "${path.root}/packer/keys/packer_ed25519"
  ssh_timeout            = "30m"
  ssh_handshake_attempts = 100

  shutdown_command = "sudo shutdown -P now"
}

build {
  name    = "cloud-hw13"
  sources = ["source.qemu.ubuntu"]

  provisioner "ansible" {
    playbook_file = "${path.root}/ansible/site.yml"
    ansible_env_vars = [
      "ANSIBLE_HOST_KEY_CHECKING=False"
    ]
  }
}
