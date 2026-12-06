#!/bin/bash
# FLYTTET — det kanoniske bootstrap-sæt bor nu i k3s-gitops:
#
#   hostconfig/bootstrap/10-kernel.sh        kernel-prereqs (alle noder)
#   hostconfig/bootstrap/20-k3s-config.sh   config.yaml (bootstrap|join)
#   hostconfig/bootstrap/30-k3s-install.sh  k3s-install (join kræver token)
#   hostconfig/bootstrap/40-keepalived.sh   VIP 10.22.50.120
#   hostconfig/bootstrap/50-cilium.sh       Cilium (én gang, fra k1)
#
# Rettede fejl i denne version: join uden token, manglende flannel-backend:
# none, L2-policy med fysiske interface-navn (sorterede .60 på VMs),
# manglende IPAM pod-CIDR. Se k3s-gitops docs/12 DR-fund.
echo "Brug i stedet: k3s-gitops/hostconfig/bootstrap/ (se README.md der)" >&2
exit 1
