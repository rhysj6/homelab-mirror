resource "netbox_vlan" "personal" {
  vid  = 11
  name = "GH personal"
}

resource "netbox_prefix" "personal" {
  prefix      = "10.10.1.0/24"
  status      = "active"
  description = "GH personal servers"
  vlan_id     = netbox_vlan.personal.id
}

resource "netbox_ip_address" "personal_gw" {
  ip_address          = "10.10.1.1/24"
  description         = "GH personal servers Gateway"
  device_interface_id = netbox_device_interface.opnsense_lan.id
  status              = "active"
}

resource "netbox_vlan" "temple" {
  vid  = 10
  name = "GH Temple"
}

resource "netbox_prefix" "temple" {
  prefix      = "10.10.2.0/24"
  status      = "active"
  description = "GH Temple"
  vlan_id     = netbox_vlan.temple.id
}

resource "netbox_ip_address" "temple_gw" {
  ip_address          = "10.10.2.1/24"
  description         = "GH Temple Gateway"
  device_interface_id = netbox_device_interface.opnsense_lan.id
  status              = "active"
}


resource "netbox_vlan" "notrust" {
  vid  = 1910
  name = "No Trust"
}

resource "netbox_prefix" "notrust" {
  prefix      = "10.48.17.0/24"
  status      = "active"
  description = "No Trust"
  vlan_id     = netbox_vlan.notrust.id
}

resource "netbox_ip_address" "notrust_gw" {
  ip_address          = "10.48.17.1/24"
  description         = "No Trust Gateway"
  device_interface_id = netbox_device_interface.opnsense_lan.id
  status              = "active"
}

# Legacy VLAN for Minio, will be decommed in the future
resource "netbox_vlan" "minio" {
  vid  = 13
  name = "minio"
}

resource "netbox_prefix" "minio" {
  prefix      = "10.10.0.136/29"
  status      = "active"
  description = "Minio - Legacy"
  vlan_id     = netbox_vlan.minio.id
}

resource "netbox_ip_address" "minio_gw" {
  ip_address          = "10.10.0.137/29"
  description         = "Minio - Legacy Gateway"
  device_interface_id = netbox_device_interface.opnsense_lan.id
  status              = "active"
}
