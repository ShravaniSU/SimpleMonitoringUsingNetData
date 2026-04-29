#!/bin/bash
# Install stress-ng if not present
sudo apt update && sudo apt install -y stress-ng

echo "Simulating high CPU load to trigger alerts..."
# Run 4 CPU stressors for 60 seconds
stress-ng --cpu 4 --timeout 60s --metrics-brief

echo "Check your Netdata dashboard at http://localhost:19999"