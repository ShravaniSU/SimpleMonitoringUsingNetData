#!/bin/bash
# Uninstall Netdata
echo "Uninstalling Netdata..."
wget -O /tmp/netdata-kickstart.sh https://get.netdata.cloud/kickstart.sh
sudo sh /tmp/netdata-kickstart.sh --uninstall --yes

echo "Netdata has been removed from the system."