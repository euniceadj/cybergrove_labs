#!/bin/bash
echo "================================================"
echo "  CyberGrove Lab SEC-1.2-002"
echo "  CIA triad and fundamental security concepts"
echo "  Setting up your environment..."
echo "================================================"

# Create lab user
sudo useradd -m thornfield_nurse 2>/dev/null || echo "User already exists"

# Install auditd
sudo apt-get install -y auditd -qq
sudo systemctl start auditd

# Create lab files
mkdir -p ~/thornfield_lab
echo "Patient record 001 — Jane Smith" > ~/thornfield_lab/patient_record.txt
echo "Lab results: Blood glucose 5.4 mmol/L" >> ~/thornfield_lab/patient_record.txt

# Simulate login history
sudo touch /var/log/auth.log 2>/dev/null

echo ""
echo "================================================"
echo "  Environment ready. Go back to your lab page."
echo "================================================"
