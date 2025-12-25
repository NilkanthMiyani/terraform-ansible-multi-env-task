#!/bin/bash
set -e

########################################
# Paths (relative to ansible/ directory)
########################################

TERRAFORM_OUTPUT_DIR="../terraform-modules-app"
ANSIBLE_INVENTORY_DIR="./inventories"

########################################
# Safety checks
########################################

if ! command -v terraform >/dev/null 2>&1; then
  echo "❌ terraform not found in PATH"
  exit 1
fi

if ! command -v jq >/dev/null 2>&1; then
  echo "❌ jq not found. Install jq first."
  exit 1
fi

########################################
# Go to Terraform directory
########################################

cd "$TERRAFORM_OUTPUT_DIR" || {
  echo "❌ Terraform directory not found: $TERRAFORM_OUTPUT_DIR"
  exit 1
}

########################################
# Read Terraform outputs
########################################

DEV_IPS=$(terraform output -json dev_infra_ec2_public_ips | jq -r '.[]')
STG_IPS=$(terraform output -json stg_infra_ec2_public_ips | jq -r '.[]')
PRD_IPS=$(terraform output -json prd_infra_ec2_public_ips | jq -r '.[]')

########################################
# Go back to ansible directory
########################################

cd - >/dev/null

########################################
# Ensure inventory directory exists
########################################

mkdir -p "$ANSIBLE_INVENTORY_DIR"

########################################
# Function to generate inventory file
########################################

update_inventory_file() {
  local ips="$1"
  local inventory_file="$2"
  local env="$3"

  # Ensure file exists
  mkdir -p "$(dirname "$inventory_file")"
  : > "$inventory_file"

  echo "[servers]" >> "$inventory_file"

  local count=1
  for ip in $ips; do
    echo "server${count} ansible_host=${ip}" >> "$inventory_file"
    count=$((count + 1))
  done

  echo "" >> "$inventory_file"
  echo "[servers:vars]" >> "$inventory_file"
  echo "ansible_user=ubuntu" >> "$inventory_file"
  echo "ansible_ssh_private_key_file=/home/$USER/.ssh/terra-key-ec2" >> "$inventory_file"
  echo "ansible_python_interpreter=/usr/bin/python3" >> "$inventory_file"

  echo "✅ Updated ${env} inventory → ${inventory_file}"
}

########################################
# Generate inventories
########################################

update_inventory_file "$DEV_IPS" "$ANSIBLE_INVENTORY_DIR/dev" "dev"
update_inventory_file "$STG_IPS" "$ANSIBLE_INVENTORY_DIR/stg" "stg"
update_inventory_file "$PRD_IPS" "$ANSIBLE_INVENTORY_DIR/prd" "prd"

echo "🎉 All inventory files updated successfully!"
