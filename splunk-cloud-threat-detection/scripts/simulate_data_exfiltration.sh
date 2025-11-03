#!/bin/bash
# simulate_data_exfiltration.sh
# WARNING: Run only in a lab account and use a small test bucket to avoid charges.

AWS_PROFILE=${1:-labuser}
BUCKET=${2:-lab-sensitive-bucket}
DEST_DIR=${3:-./download_test}

echo "[*] Syncing from s3://$BUCKET to $DEST_DIR using profile $AWS_PROFILE"
mkdir -p "$DEST_DIR"
aws s3 sync "s3://$BUCKET" "$DEST_DIR" --profile "$AWS_PROFILE"
echo "[*] Done. Check VPC Flow Logs, CloudTrail and Splunk for large GET events."
