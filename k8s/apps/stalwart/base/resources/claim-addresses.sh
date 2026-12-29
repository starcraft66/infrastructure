#!/usr/bin/env bash
# Moves the outbound mail addresses (cloud/k8s-oci/mail.tf) to the worker this
# pod landed on, using the node's instance principal. Safe to run repeatedly.
set -euo pipefail
export OCI_CLI_AUTH=instance_principal

vnic=$(python3 -c '
import json, urllib.request as u
r = u.Request("http://169.254.169.254/opc/v2/vnics/", headers={"Authorization": "Bearer Oracle"})
print(json.load(u.urlopen(r, timeout=10))[0]["vnicId"])')

private_ip() { # field
  oci network private-ip list --subnet-id "$SUBNET_ID" --ip-address "$PRIVATE_IP" \
    --query "data[0].\"$1\"" --raw-output 2>/dev/null || true
}

# The secondary private IP moves between nodes, and vanishes with a deleted one
if [ "$(private_ip vnic-id)" != "$vnic" ]; then
  oci network vnic assign-private-ip --vnic-id "$vnic" --ip-address "$PRIVATE_IP" \
    --display-name mail-outbound --unassign-if-already-assigned >/dev/null
  echo "moved private IP here"
fi
pip_id=$(private_ip id)

assigned=$(oci network public-ip get --public-ip-id "$PUBLIC_IP_ID" \
  --query 'data."assigned-entity-id"' --raw-output 2>/dev/null || true)
if [ "$assigned" != "$pip_id" ]; then
  oci network public-ip update --public-ip-id "$PUBLIC_IP_ID" --private-ip-id "$pip_id" \
    --wait-for-state ASSIGNED >/dev/null
  echo "attached public IPv4"
fi

current=$(oci network ipv6 get --ipv6-id "$IPV6_ID" --query 'data."vnic-id"' --raw-output 2>/dev/null || true)
if [ "$current" != "$vnic" ]; then
  oci network ipv6 update --ipv6-id "$IPV6_ID" --vnic-id "$vnic" >/dev/null
  echo "moved IPv6 here"
fi
echo "mail addresses are on this node"
