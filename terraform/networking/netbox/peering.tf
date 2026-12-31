resource "netbox_rir" "internal" {
  name        = "Internal"
  description = "Internal RIR for private IP address management."
}

resource "netbox_aggregate" "private_ipv4" {
  prefix      = "10.0.0.0/24"
  rir_id      = netbox_rir.internal.id
  description = "Aggregate for private IPv4 addresses."
}

resource "netbox_asn" "gh_asn" {
  asn         = 65551
  rir_id      = netbox_rir.internal.id
  description = "GH opnsense ASN"
  comments    = "GH ASN for peering with internal networks."
}
