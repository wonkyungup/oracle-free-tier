# ==========================================
# Fill in your OCIDs before running
# ==========================================
$COMPARTMENT_ID = "ocid1.compartment.oc1..xxx"
$IMAGE_ID = "ocid1.image.oc1..xxx"
$SUBNET_ID = "ocid1.subnet.oc1..xxx"
$AVAILABILITY_DOMAIN = "AD-1"
# ==========================================

$LogFile = Join-Path $PSScriptRoot "launch.log"

function Log($msg) {
    $line = "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] $msg"
    Write-Host $line
    Add-Content -Path $LogFile -Value $line
}

Log "Starting OCI A1 instance provisioning..."

while ($true) {
    $output = oci compute instance launch `
        --availability-domain $AVAILABILITY_DOMAIN `
        --compartment-id $COMPARTMENT_ID `
        --shape "VM.Standard.A1.Flex" `
        --shape-config '{"ocpus":4,"memoryInGBs":24}' `
        --image-id $IMAGE_ID `
        --subnet-id $SUBNET_ID `
        --assign-public-ip true 2>&1

    Add-Content -Path $LogFile -Value $output

    if ($LASTEXITCODE -eq 0) {
        Log "Success! Instance created."
        break
    }

    Log "Failed, retrying in 60s..."
    Start-Sleep -Seconds 60
}
