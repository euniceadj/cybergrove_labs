#!/bin/bash
echo "================================================"
echo "  CyberGrove Lab SEC-1.4-004"
echo "  Cryptographic solutions"
echo "  Setting up your environment..."
echo "================================================"

# Install crypto tools
sudo apt-get install -y openssl coreutils -qq

# Create lab directory and test files
mkdir -p ~/crypto_lab
echo "Thornfield patient record 001" > ~/crypto_lab/test_record.txt
echo "Patient: Jane Smith" >> ~/crypto_lab/test_record.txt
echo "Diagnosis: Type 2 Diabetes" >> ~/crypto_lab/test_record.txt

# Generate a sample key pair for demo purposes
openssl genrsa -out ~/crypto_lab/demo_private.pem 2048 2>/dev/null
openssl rsa -in ~/crypto_lab/demo_private.pem -pubout \
  -out ~/crypto_lab/demo_public.pem 2>/dev/null

echo ""
echo "================================================"
echo "  Environment ready. Go back to your lab page."
echo "================================================"
