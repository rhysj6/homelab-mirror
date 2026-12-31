data "netbox_vlan" "notrust" {
  name = "No Trust"
}

data "netbox_prefix" "notrust" {
  vlan_id = data.netbox_vlan.notrust.id
}

resource "proxmox_sdn_vnet" "notrust" {
  id    = "notrust"
  zone  = proxmox_sdn_zone_vlan.main.id
  alias = "Third party DMZ"
  tag   = data.netbox_vlan.notrust.vid
}

resource "proxmox_sdn_subnet" "notrust" {
  cidr    = data.netbox_prefix.notrust.prefix
  vnet    = proxmox_sdn_vnet.notrust.id
}
