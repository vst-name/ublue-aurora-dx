#!/usr/bin/bash

set -eoux pipefail

git-lfs install --system --skip-repo

# vector: the RPM creates its account with useradd at build time, which on bootc
# lands only in the image's /etc/passwd; the machine's own /etc wins the merge.
# Declare account and state dir so systemd creates/repairs them at boot (B27).
cat >/usr/lib/sysusers.d/vector.conf <<'EOF'
u vector - "Vector observability data router" /var/lib/vector
m vector systemd-journal
EOF
cat >/usr/lib/tmpfiles.d/vector.conf <<'EOF'
d /var/lib/vector 0755 vector vector -
Z /var/lib/vector - vector vector -
EOF

systemctl enable node_exporter
systemctl enable vector
