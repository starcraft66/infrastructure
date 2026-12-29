#!/usr/bin/env bash
# Runs in the node's mount namespace: keeps the Longhorn block volume
# (cloud/k8s-oci/longhorn.tf) mounted, formatting it only if it is blank.
set -uo pipefail
device=/dev/oracleoci/oraclevdae
dir=/var/mnt/longhorn

mkdir -p "$dir"
# Nothing may be written to the boot disk while the volume is missing
mountpoint -q "$dir" || chattr +i "$dir"

while true; do
  if ! mountpoint -q "$dir"; then
    if [ -b "$device" ]; then
      blkid -p "$device" >/dev/null
      status=$?
      # 2 means blkid found no filesystem or partition table at all
      [ "$status" = 2 ] && mkfs.ext4 -q "$device"
      uuid=$(blkid -s UUID -o value "$device")
      if [ -n "$uuid" ]; then
        sed -i "\# $dir #d" /etc/fstab
        echo "UUID=$uuid $dir ext4 defaults,nofail,_netdev 0 2" >>/etc/fstab
        systemctl daemon-reload
        mount "$dir" && echo "mounted $device on $dir"
      fi
    else
      echo "waiting for $device; see the attach init container"
    fi
  fi
  sleep 30
done
