#!/usr/bin/env bash
cat <<'OS_EOF' > /etc/os-release
NAME="Nitro OS"
VERSION="1.0 (Gaming Edition)"
ID=nitroos
VERSION_ID=1.0
PRETTY_NAME="Nitro OS 1.0"
LOGO=distributor-logo-nitroos
HOME_URL="https://github.com/NitroOS-Linux/nitro-os"
SUPPORT_URL="https://github.com/NitroOS-Linux/nitro-os"
BUG_REPORT_URL="https://github.com/NitroOS-Linux/nitro-os/issues"
VARIANT="Gaming Edition"
VARIANT_ID=gaming
OS_EOF
