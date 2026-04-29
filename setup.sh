#!/bin/bash
# Install Netdata
echo "Installing Netdata..."
wget -O /tmp/netdata-kickstart.sh https://get.netdata.cloud/kickstart.sh
sudo sh /tmp/netdata-kickstart.sh --stable-channel --non-interactive

# Basic check
if systemctl is-active --quiet netdata; then
    echo "Netdata installed and running successfully."
else
    echo "Installation failed."
    exit 1
fi