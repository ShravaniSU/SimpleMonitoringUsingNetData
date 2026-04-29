# Netdata Monitoring Dashboard Automation

This project provides a robust, automated workflow to install, test, and clean up a **Netdata** monitoring agent on a Linux system. It serves as a practical implementation for learning infrastructure management, alert configuration, and automation scripting.

## Project Reference
This project was developed based on the **[Simple Monitoring Dashboard](https://roadmap.sh/projects/simple-monitoring-dashboard)** project from roadmap.sh.

## Prerequisites
* A Linux server (e.g., Ubuntu).
* `sudo` privileges.
* Port `19999` must be open in your cloud provider’s security group or local firewall to access the dashboard.

## Included Scripts

| Script | Description |
| :--- | :--- |
| `setup.sh` | Installs Netdata (static binary), copies default configs, sets custom alert thresholds, and reloads the service. |
| `test_dashboard.sh` | Installs `stress-ng` and generates CPU load to verify that alert thresholds are triggered. |
| `cleanup.sh` | Safely uninstalls the Netdata agent and removes related files. |

## Quick Start

### 1. Permissions
Ensure all scripts are executable:
```bash
chmod +x setup.sh test_dashboard.sh cleanup.sh