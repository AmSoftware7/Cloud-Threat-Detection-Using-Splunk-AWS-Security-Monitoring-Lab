# ☁️ Cloud Threat Detection Using Splunk - AWS Security Monitoring Lab

A hands-on lab integrating AWS CloudTrail, VPC Flow Logs, and GuardDuty into Splunk to detect cloud-based attacks.

## 🎯 Goal
Detect and investigate credential misuse, privilege escalation, and data exfiltration using Splunk dashboards.

## 🧰 Tools
- Splunk Enterprise / Splunk Cloud
- Splunk Add-on for AWS / Splunk App for AWS
- AWS CloudTrail, GuardDuty, VPC Flow Logs
- MITRE ATT&CK Framework
- Kali Linux (attacker VM)

## 🧩 Quick Setup
1. Provision Splunk Enterprise (or use Splunk Cloud) and install the **Splunk Add-on for AWS** and **Splunk App for AWS**.
2. Create indexes in Splunk: `aws_cloudtrail`, `vpc_logs`, `guardduty`.
3. Configure AWS: enable CloudTrail (deliver to S3), enable VPC Flow Logs (to CloudWatch or S3), enable GuardDuty.
4. Use the Splunk Add-on for AWS to ingest data from the S3 bucket or CloudWatch.
5. Import `detection_rules.conf` into your Splunk saved searches or alert framework, and import the dashboard XML.

## 🧠 Simulated Attacks (safe testing guidance)
- **Unauthorized login**: simulate failed ConsoleLogin events (do not use real credentials).
- **Data exfiltration**: use a small test bucket and simulate large GET/Sync operations to model exfiltration (use a dedicated lab account).
- **Privilege escalation**: create and revoke test IAM policies in a controlled lab environment.

## 📁 Repo Structure
See the repository layout in this ZIP. Important files include:
- `detection_rules.conf` - detection rules and searches to import.
- `dashboards/aws_security_dashboard.xml` - Splunk SimpleXML dashboard export.
- `scripts/` - helper scripts to simulate attack scenarios (for a lab environment).
- `docs/` - architecture diagram (draw.io file placeholder), attack scenarios, and screenshots (placeholders).

## ⚠️ Safety & Ethics
- Run all simulations only in **your own lab accounts**. Never attack or test on production or accounts you do not own.
- These scripts are for demonstration and auditing use in controlled environments only.

## 📄 License
MIT
