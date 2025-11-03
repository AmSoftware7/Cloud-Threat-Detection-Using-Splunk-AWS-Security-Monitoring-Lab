#!/bin/bash
# simulate_login_failure.sh
# WARNING: Run only in a lab account. This script attempts failed AWS STS calls to generate ConsoleLogin-like events.

AWS_PROFILE=${1:-invalid_profile}
echo "[*] Simulating failed login using profile: $AWS_PROFILE"
aws sts get-caller-identity --profile "$AWS_PROFILE" 2>&1 || true
# Repeat a few times to generate multiple events
for i in {1..5}; do
  aws sts get-caller-identity --profile "$AWS_PROFILE" 2>&1 || true
  sleep 1
done
echo "[*] Done. Check CloudTrail and Splunk."
