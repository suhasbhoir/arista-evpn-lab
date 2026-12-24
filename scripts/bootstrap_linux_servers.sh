#!/usr/bin/env bash
set -euo pipefail

PUBLIC_KEY="$HOME/.ssh/arista_lab.pub"

SERVERS=(
  "clab-arista-evpn-fabric-server1"
  "clab-arista-evpn-fabric-server2"
)

if [[ ! -f "$PUBLIC_KEY" ]]; then
    echo "ERROR: Public key not found: $PUBLIC_KEY"
    exit 1
fi

for SERVER in "${SERVERS[@]}"; do
    echo "Bootstrapping SSH access on $SERVER..."

    sudo docker exec "$SERVER" sh -c \
      "mkdir -p /root/.ssh && chmod 700 /root/.ssh"

    sudo docker cp "$PUBLIC_KEY" "$SERVER:/tmp/arista_lab.pub"

    sudo docker exec "$SERVER" sh -c '
      touch /root/.ssh/authorized_keys
      grep -qxF "$(cat /tmp/arista_lab.pub)" /root/.ssh/authorized_keys ||
        cat /tmp/arista_lab.pub >> /root/.ssh/authorized_keys
      chmod 600 /root/.ssh/authorized_keys
      rm -f /tmp/arista_lab.pub
    '

    echo "SSH public key installed on $SERVER"
done

echo "SSH bootstrap completed."
