#!/bin/bash

# ==========================================
# Fill in your OCIDs before running
# ==========================================
COMPARTMENT_ID="ocid1.compartment.oc1..xxx"
IMAGE_ID="ocid1.image.oc1..xxx"
SUBNET_ID="ocid1.subnet.oc1..xxx"
AVAILABILITY_DOMAIN="AD-1"
# ==========================================

LOG_FILE="$(dirname "$0")/launch.log"

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

log "Starting OCI A1 instance provisioning..."

while true; do
  oci compute instance launch \
    --availability-domain "$AVAILABILITY_DOMAIN" \
    --compartment-id "$COMPARTMENT_ID" \
    --shape "VM.Standard.A1.Flex" \
    --shape-config '{"ocpus":4,"memoryInGBs":24}' \
    --image-id "$IMAGE_ID" \
    --subnet-id "$SUBNET_ID" \
    --assign-public-ip true \
    >> "$LOG_FILE" 2>&1 \
    && { log "Success! Instance created."; break; }

  log "Failed, retrying in 60s..."
  sleep 60
done
