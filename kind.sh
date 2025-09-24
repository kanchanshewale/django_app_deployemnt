#!/bin/bash
# Filename: install_kind_kubectl.sh
# Usage: bash install_kind_kubectl.sh

set -e

echo "=== Installing KIND ==="
curl -Lo ./kind https://kind.sigs.k8s.io/dl/v0.25.0/kind-$(uname)-amd64
chmod +x ./kind
sudo mv ./kind /usr/local/bin/kind
kind version

echo "=== Installing kubectl ==="
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/$(uname | tr '[:upper:]' '[:lower:]')/amd64/kubectl"
chmod +x kubectl
sudo mv kubectl /usr/local/bin/
kubectl version --client

echo "=== Installation Complete ==="
echo "You can now run 'kind' and 'kubectl' commands"
