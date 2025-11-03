#!/bin/bash
# simulate_privilege_escalation.sh
# WARNING: Run only in a lab account.

AWS_PROFILE=${1:-labadmin}
USER=${2:-lab-user}
POLICY_NAME=${3:-LabAdmin}

cat > admin.json <<'JSON'
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": "*",
      "Resource": "*"
    }
  ]
}
JSON

echo "[*] Attaching policy $POLICY_NAME to user $USER (profile: $AWS_PROFILE)"
aws iam put-user-policy --user-name "$USER" --policy-name "$POLICY_NAME" --policy-document file://admin.json --profile "$AWS_PROFILE"
echo "[*] Done. Remove the policy after testing: aws iam delete-user-policy --user-name $USER --policy-name $POLICY_NAME --profile $AWS_PROFILE"
