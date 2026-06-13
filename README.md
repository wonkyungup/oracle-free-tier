# oracle-free-tier

Auto-retry script to provision OCI ARM A1 instance on Oracle Free Tier.

## Requirements

- Oracle Cloud account (Free Tier)
- OCI CLI installed & configured

## OCI CLI Installation

**Mac**

First, install Homebrew (Mac package manager) if you don't have it:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Then install OCI CLI:

```bash
brew install oci-cli
```

**Linux/WSL**

```bash
bash -c "$(curl -L https://raw.githubusercontent.com/oracle/oci-cli/master/scripts/install/install.sh)"
```

**Windows**

Open PowerShell as Administrator and run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "iex ((New-Object System.Net.WebClient).DownloadString('https://raw.githubusercontent.com/oracle/oci-cli/master/scripts/install/install.ps1'))"
```

## OCI CLI Configuration

Run the following command to set up your credentials:

```bash
oci setup config
```

You will be prompted for the following. You can find these in the OCI Console:

- **User OCID** → Click your profile icon (top right) → User Settings
- **Tenancy OCID** → Administration → Tenancy Details
- **Region** → e.g. `ap-seoul-1` (choose the region closest to you)
- **API Key** → Auto-generated during setup. After setup, go to OCI Console → User Settings → API Keys → Add API Key and paste the generated public key.

## Setup

1. Clone this repo

```bash
git clone https://github.com/username/oracle-free-tier.git
cd oracle-free-tier
```

2. Open the script for your OS and fill in your OCIDs:

- **Linux/Mac/WSL** → `launch.sh`
- **Windows** → `launch.ps1`

```
COMPARTMENT_ID  → your compartment OCID
IMAGE_ID        → your OS image OCID
SUBNET_ID       → your subnet OCID
AVAILABILITY_DOMAIN → e.g. AD-1
```

> You can find all OCIDs in the OCI Console under the respective resource pages.

## Usage

Both scripts run **in the background** — the terminal can be closed and the script will keep retrying.

**Linux/Mac/WSL**

```bash
# Make the script executable
chmod +x launch.sh

# Run in background
nohup ./launch.sh &
```

**Windows (PowerShell)**

```powershell
# Run in background (opens a separate window that keeps running)
Start-Process powershell -ArgumentList "-NoExit -File .\launch.ps1"
```

## Logs

Both scripts automatically write logs to `launch.log` in the cloned folder:

```
oracle-free-tier/       ← git clone된 폴더
├── launch.sh
├── launch.ps1
└── launch.log          ← 스크립트 실행 시 자동 생성
```

**Linux/Mac/WSL** — watch the log in real time:

```bash
tail -f launch.log
```

**Windows (PowerShell)** — watch the log in real time:

```powershell
Get-Content launch.log -Wait
```

Log output looks like this:

```
[2024-01-01 22:01:00] Starting OCI A1 instance provisioning...
[2024-01-01 22:01:05] Failed, retrying in 60s...
[2024-01-01 22:02:05] Failed, retrying in 60s...
[2024-01-01 22:03:10] Success! Instance created.
```

## Why?

Oracle Free Tier A1 (ARM) instances are frequently out of capacity.
This script retries every 60s until provisioning succeeds.
