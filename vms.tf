resource "proxmox_vm_qemu" "troudukube" {
    count = 2
    vmid = var.vmids[count.index]
    name = "i1-dev3-${count.index + 1}"
    desc = "vm terraform kube group 3"
    target_node = var.nodes_name[count.index]

    pool = "I1"

    cpu_type = "x86-64-v2-AES"
    cores = 2
    memory = 4096

    os_type = "cloudinit"

    ciuser = "troudukube"
    sshkeys = "SSH_KEY"

    full_clone = false
    clone = "deb-trixie-cloudinit-I1-12T"

    serial {
        id = 0
    }

    scsihw = "virtio-scsi-single"

    disks {
        ide {
            ide3 {
                cloudinit {
                    storage = "I1-12T"
                }
            }
        }
        scsi {
            scsi0 {
                disk {
                    storage = "I1-12T"
                    size = 25
                    format = "qcow2"
                }
            }
        }
    }

    network {
        id = 0
        model = "virtio"
        bridge = "vmbr0"
    }

    ipconfig0 = "ip=${var.ips[count.index]},gw=172.16.255.254"
}