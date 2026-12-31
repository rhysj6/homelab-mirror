resource "proxmox_sdn_zone_vlan" "main" {
  id     = "main"
  bridge = "vmbr0"
  mtu    = 1500
  ipam   = "pve"
}
