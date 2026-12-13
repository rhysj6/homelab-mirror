resource "talos_image_factory_schematic" "machine" {
  for_each = local.nodes
  schematic = yamlencode(
    {
      customization = {
        systemExtensions = {
          officialExtensions = concat(
            each.value.storage_enabled ? [
              "siderolabs/iscsi-tools",
              "siderolabs/util-linux-tools",
            ] : [],
            each.value.vm ? ["siderolabs/qemu-guest-agent"] : []
          )
        }
      }
    }
  )
}

data "talos_machine_configuration" "this" {
  for_each         = local.nodes
  cluster_name     = var.cluster
  cluster_endpoint = "https://${var.network.ips.kubevip}:6443"
  machine_type     = each.value.control_plane ? "controlplane" : "worker"
  machine_secrets  = talos_machine_secrets.machine_secrets.machine_secrets
  docs             = true
  examples         = true
  config_patches = compact([
    templatefile("${path.module}/patches/all.yml.tftpl", {
      installer_image = "factory.talos.dev/metal-installer/${talos_image_factory_schematic.machine[each.key].id}:${var.talos_version}"
      ip              = each.value.ip_address,
      gateway         = var.network.node_gateway,
      subnet_size     = var.network.node_subnet_size,
      hostname        = each.key,
      dns_server      = var.network.node_dns == "" ? var.network.node_gateway : var.network.node_dns,
      storage_enabled = each.value.storage_enabled,
      control_plane   = each.value.control_plane
    }),

    each.value.storage_enabled ? file("${path.module}/patches/longhorn.yml") : "",

    each.value.control_plane ? templatefile("${path.module}/patches/control_plane.yml.tftpl", {
      vip = var.network.ips.kubevip,
    }) : "",
  ])
  talos_version      = var.talos_version
  kubernetes_version = var.kubernetes_version
}

output "node_images" {
  value = {
    for node in local.nodes :
    node.name => "factory.talos.dev/metal-installer/${talos_image_factory_schematic.machine[node.name].id}:${var.talos_version}"
  }
}

