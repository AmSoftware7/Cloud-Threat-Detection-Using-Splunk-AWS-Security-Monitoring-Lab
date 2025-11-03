# Attack Scenarios (Lab)

**Note:** Perform these in a controlled lab AWS account only.

## 1. Unauthorized Login (ConsoleLogin)
- Goal: Create failed ConsoleLogin events to test detection.
- Example (AWS CLI using an invalid profile):
  ```bash
  aws sts get-caller-identity --profile invalid_profile
  ```
- Expected: CloudTrail records ConsoleLogin with error details; Splunk rule `Unauthorized_Login_Attempt` should trigger.

## 2. Data Exfiltration (S3)
- Goal: Simulate large data download from S3 to model exfiltration.
- Example (use a test bucket with non-sensitive files):
  ```bash
  aws s3 sync s3://lab-sensitive-bucket ./download_test --profile labuser
  ```
- Expected: VPC Flow Logs / CloudTrail show large data transfer or many GET requests; `Data_Exfiltration_S3` should trigger.

## 3. Privilege Escalation (IAM)
- Goal: Simulate attaching a policy that grants elevated privileges to a user.
- Example (create a test policy file `admin.json` then attach):
  ```bash
  aws iam put-user-policy --user-name lab-user --policy-name LabAdmin --policy-document file://admin.json --profile labadmin
  ```
- Expected: CloudTrail logs IAM modification events; `Privilege_Escalation_IAM` should trigger.
