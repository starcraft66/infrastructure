#!/usr/bin/env bash
# Attaches a free Longhorn volume (cloud/k8s-oci/longhorn.tf) to this node
# unless it already holds one, using the node's instance principal.
set -uo pipefail
export OCI_CLI_AUTH=instance_principal
device=/dev/oracleoci/oraclevdae # also used by mount-volume.sh

read -r node compartment < <(python3 -c '
import json, urllib.request as u
r = u.Request("http://169.254.169.254/opc/v2/instance/", headers={"Authorization": "Bearer Oracle"})
i = json.load(u.urlopen(r, timeout=10))
print(i["id"], i["compartmentId"])')

q() { oci "$@" --compartment-id "$compartment" --all --raw-output; }

while true; do
  # A failed listing must not read as "nothing attached"
  if volumes=$(q bv volume list --query 'join(`" "`, data[?starts_with("display-name", `"longhorn-"`) && "lifecycle-state"==`"AVAILABLE"`].id)') &&
    mine=$(q compute volume-attachment list --instance-id "$node" --query 'join(`" "`, data[?"lifecycle-state"==`"ATTACHED"`]."volume-id")'); then
    for volume in $volumes; do
      if [[ " $mine " == *" $volume "* ]]; then
        echo "a Longhorn volume is attached to this node"
        exit 0
      fi
    done
    # OCI refuses a volume that another node holds, so just try each in turn
    for volume in $volumes; do
      # Losing a race with the other node ends in DETACHED rather than an error
      state=$(oci compute volume-attachment attach --type paravirtualized --instance-id "$node" \
        --volume-id "$volume" --device "$device" --wait-for-state ATTACHED --wait-for-state DETACHED \
        --max-wait-seconds 300 --query 'data."lifecycle-state"' --raw-output 2>/tmp/err)
      if [ "$state" = ATTACHED ]; then
        echo "attached $volume"
        exit 0
      fi
      echo "could not attach $volume: $(grep -m1 '"message"' /tmp/err)"
    done
  fi
  echo "no Longhorn volume yet, retrying"
  sleep 30
done
