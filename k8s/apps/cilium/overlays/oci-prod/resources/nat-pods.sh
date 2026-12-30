# Runs in the node's namespaces: pod IPv4 leaving the VCN goes out as the node.
# Only pod addresses match, so other host traffic (the mail address) is untouched.
# Cilium's own masquerading has no such source limit with multi-pool IPAM.

while true; do
  if [ -f /run/cilium-blocks/env ]; then
    . /run/cilium-blocks/env
    out=$(ip route show default | awk '{print $5; exit}')
    for block in $BLOCKS; do
      rule=(POSTROUTING -s "$block" ! -d 10.233.192.0/18 -o "$out" -j MASQUERADE)
      iptables -t nat -C "${rule[@]}" 2>/dev/null || iptables -t nat -A "${rule[@]}"
    done
  fi
  sleep 30
done
