# Stable inbound address for the mail server. The OCI cloud controller manager
# attaches it to the network load balancer of the Stalwart Service.
resource "oci_core_public_ip" "mail_nlb_ipv4" {
  compartment_id = var.compartment_id
  display_name   = "mail-nlb-ipv4"
  lifetime       = "RESERVED"

  # Assignment is owned by the cloud controller manager
  lifecycle {
    prevent_destroy = true
    ignore_changes = [private_ip_id]
  }
}

output "mail_nlb_ipv4" {
  value = oci_core_public_ip.mail_nlb_ipv4.ip_address
}

# Outbound mail addresses. The Stalwart pod claims them for whichever worker it
# runs on (k8s/apps/stalwart), so where they are assigned is not managed here.
resource "oci_core_public_ip" "mail_outbound_ipv4" {
  compartment_id = var.compartment_id
  display_name   = "mail-outbound-ipv4"
  lifetime       = "RESERVED"

  lifecycle {
    prevent_destroy = true
    ignore_changes = [private_ip_id]
  }
}

# A reserved IPv6 cannot leave its subnet, so it lives in the workers' subnet.
resource "oci_core_ipv6" "mail_ipv6" {
  display_name = "mail-ipv6"
  lifetime     = "RESERVED"
  subnet_id    = oci_core_subnet.vcn_worker_subnet.id

  lifecycle {
    prevent_destroy = true
    ignore_changes = [vnic_id]
  }
}

# The secondary private IP now belongs to the pod; forget it, don't delete it
removed {
  from = oci_core_private_ip.mail_outbound
  lifecycle {
    destroy = false
  }
}

# Lets worker nodes move the mail addresses to themselves. Any pod that can reach
# instance metadata inherits this: a basic cluster has no workload identity.
resource "oci_identity_dynamic_group" "mail_address_claim" {
  compartment_id = var.tenancy_id
  name           = "mail-address-claim"
  description    = "OKE workers that may claim the outbound mail addresses"
  matching_rule  = "instance.compartment.id = '${var.compartment_id}'"
}

resource "oci_identity_policy" "mail_address_claim" {
  compartment_id = var.tenancy_id
  name           = "mail-address-claim"
  description    = "Move the outbound mail private IP, public IP and IPv6 between workers"
  statements = [
    for grant in [
      "use private-ips in tenancy",
      "manage ipv6s in tenancy where all {request.permission != 'IPV6_CREATE', request.permission != 'IPV6_DELETE'}",
      "use vnics in tenancy",
      "use subnets in tenancy",
      "manage public-ips in tenancy where all {request.permission != 'PUBLIC_IP_CREATE', request.permission != 'PUBLIC_IP_DELETE'}",
    ] : "Allow dynamic-group ${oci_identity_dynamic_group.mail_address_claim.name} to ${grant}"
  ]
}

output "mail_ipv6" {
  value = oci_core_ipv6.mail_ipv6.ip_address
}

output "mail_outbound_ipv4" {
  value = oci_core_public_ip.mail_outbound_ipv4.ip_address
}
