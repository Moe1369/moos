#!/usr/bin/env bash
set -euo pipefail

K3S_VERSION="v1.XX.X+k3s1"   # pin one from github.com/k3s-io/k3s/releases

# k3s-selinux from Rancher's repo (verify the URL, see below)
cat > /etc/yum.repos.d/rancher-k3s-common.repo <<'EOF'
[rancher-k3s-common-stable]
name=Rancher K3s Common (stable)
baseurl=https://rpm.rancher.io/k3s/stable/common/coreos/noarch
enabled=1
gpgcheck=1
gpgkey=https://rpm.rancher.io/public.key
EOF
dnf install -y k3s-selinux
rm /etc/yum.repos.d/rancher-k3s-common.repo

# Binary and unit go under /usr so they ship with the image
curl -sfL https://get.k3s.io | \
  INSTALL_K3S_VERSION="$K3S_VERSION" \
  INSTALL_K3S_BIN_DIR=/usr/bin \
  INSTALL_K3S_SYSTEMD_DIR=/usr/lib/systemd/system \
  INSTALL_K3S_SKIP_START=true \
  INSTALL_K3S_SKIP_SELINUX_RPM=true \
  sh -s - server
