# One Always Free block volume per worker for Longhorn. Each worker attaches a
# free one itself (k8s/apps/longhorn): node order changes when a node is
# replaced, so index-based attachments here would move a volume off a healthy one.
resource "oci_core_volume" "longhorn" {
  count               = 2
  compartment_id      = var.compartment_id
  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[0].name
  display_name        = "longhorn-${count.index}"
  size_in_gbs         = 50
  vpus_per_gb         = 10

  lifecycle {
    prevent_destroy = true
  }
}

# Attach only: no detaching or deleting, and nothing else on instances. Uses the
# dynamic group from mail.tf, which already matches the workers.
resource "oci_identity_policy" "longhorn_attach" {
  compartment_id = var.tenancy_id
  name           = "longhorn-attach"
  description    = "Lets OKE workers attach the Longhorn volumes to themselves"
  statements = [
    for rule in [
      "use volumes in tenancy where any {request.permission = 'VOLUME_INSPECT', request.permission = 'VOLUME_WRITE'}",
      "manage volume-attachments in tenancy where request.permission != 'VOLUME_ATTACHMENT_DELETE'",
      "use instances in tenancy where any {request.permission = 'INSTANCE_INSPECT', request.permission = 'INSTANCE_READ', request.permission = 'INSTANCE_ATTACH_VOLUME'}",
    ] : "Allow dynamic-group ${oci_identity_dynamic_group.mail_address_claim.name} to ${rule}"
  ]
}
