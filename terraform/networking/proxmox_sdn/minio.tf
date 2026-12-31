# Deprecated infra, needs replacing, but is in isolated vlan for now.
data "netbox_vlan" "minio" {
  name = "minio"
}

data "netbox_prefix" "minio" {
  vlan_id = data.netbox_vlan.minio.id
}

resource "proxmox_sdn_vnet" "minio" {
  id    = "minio"
  zone  = proxmox_sdn_zone_vlan.main.id
  alias = "Minio"
  tag   = data.netbox_vlan.minio.vid
}

resource "proxmox_sdn_subnet" "minio" {
  cidr = data.netbox_prefix.minio.prefix
  vnet = proxmox_sdn_vnet.minio.id
}
