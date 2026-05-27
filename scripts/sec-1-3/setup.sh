#!/bin/bash
echo "================================================"
echo "  CyberGrove Lab SEC-1.3-003"
echo "  Change management"
echo "  Setting up your environment..."
echo "================================================"

# Install and configure ufw
sudo apt-get install -y ufw -qq
sudo ufw --force enable

# Create working directories
mkdir -p ~/firewall_backups
mkdir -p ~/change_management/docs

# Create a sample change request template
cat > ~/change_management/docs/change_request_template.txt << 'TEMPLATE'
THORNFIELD MEDICAL GROUP
Change Request Form

Date:
Requested by:
Change description:
Systems affected:
Impact analysis:
Rollback plan:
Maintenance window:
CAB approval:
TEMPLATE

echo ""
echo "================================================"
echo "  Environment ready. Go back to your lab page."
echo "================================================"
