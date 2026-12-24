#!/bin/sh
set -e

# Create LACP bond
ip link add bond0 type bond mode 802.3ad

# Configure LACP
ip link set bond0 type bond miimon 100 lacp_rate fast

# Attach physical interfaces
ip link set eth1 down
ip link set eth2 down

ip link set eth1 master bond0
ip link set eth2 master bond0

# Bring interfaces up
ip link set bond0 up
ip link set eth1 up
ip link set eth2 up

# Configure server IP
ip addr add 172.16.10.10/24 dev bond0

echo "Server1 LACP bond configured successfully"
