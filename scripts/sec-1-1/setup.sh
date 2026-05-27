#!/bin/bash
echo "================================================"
echo "  CyberGrove Lab SEC-1.1-001"
echo "  Security controls — identify and classify"
echo "  Setting up your environment..."
echo "================================================"

# Create lab user
sudo useradd -m thornfield_nurse 2>/dev/null || echo "User already exists"

# Install auditd
sudo apt-get install -y auditd -qq
sudo systemctl start auditd

# Create lab directory and files
mkdir -p ~/thornfield_lab
echo "Patient record 001 — Jane Smith" > ~/thornfield_lab/patient_record.txt
echo "Medication: Metformin 500mg" >> ~/thornfield_lab/patient_record.txt
echo "Attending physician: Dr. Osei" >> ~/thornfield_lab/patient_record.txt

# Set up audit rules
sudo auditctl -w ~/thornfield_lab/patient_record.txt -p rwxa -k patient_access 2>/dev/null

echo ""
echo "================================================"
echo "  Environment ready. Go back to your lab page."
echo "  Your tasks are waiting for you."
echo "================================================"
