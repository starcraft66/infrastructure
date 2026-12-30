# Each worker takes blocks of pod addresses on its own VNIC. IPv4 blocks are
# covered by the private-ips grant in mail.tf; IPv6 needs create.
resource "oci_identity_policy" "pod_blocks" {
  compartment_id = var.tenancy_id
  name           = "pod-blocks"
  description    = "Lets OKE workers create the IPv6 blocks their pods use"
  statements = [
    "Allow dynamic-group ${oci_identity_dynamic_group.mail_address_claim.name} to manage ipv6s in tenancy where request.permission = 'IPV6_CREATE'",
  ]
}
