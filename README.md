# k3s-deployments

GitOps repository for the physical 3-node k3s HA cluster (k1-k3, VLAN 50).

**Stack:** k3s (embedded etcd, HA) - Cilium (CNI + kube-proxy replacement + LB IPAM/L2) - kube-vip (API VIP 10.22.50.120) - Traefik Gateway API (ingress 10.22.50.60) - Flux.

**Structure:** Flux bootstrap lives in clusters/k3s-physical/. Secrets are SOPS-encrypted via .sops.yaml (retained from previous setup).

**Per-app pattern:** DNS record "<app>.kung.dk A 10.22.50.60" in UDM, then GitOps manifests under the bootstrap path.

*Old VM-cluster content removed 2026-12-15 - see git history.*
