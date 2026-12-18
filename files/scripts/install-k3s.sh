#!/usr/bin/env bash
set -euo pipefail

K3S_VERSION="v1.37.4+k3s1"   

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

curl -sfL https://get.k3s.io | \
  INSTALL_K3S_VERSION="$K3S_VERSION" \
  INSTALL_K3S_BIN_DIR=/usr/bin \
  INSTALL_K3S_SYSTEMD_DIR=/usr/lib/systemd/system \
  INSTALL_K3S_SKIP_ENABLE=true \
  INSTALL_K3S_SKIP_SELINUX_RPM=true \
  sh -s - server
