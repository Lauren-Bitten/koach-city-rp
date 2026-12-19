# Server infrastructure plan

Status: planning only. No dedicated server has been downloaded, deployed or exposed to the internet as part of this project.

Proposed architecture: isolated lab VM, dedicated service identity, least privilege, restricted management access, minimal inbound rules, centralized logging and backups. Validate resource requirements and licensing before deployment. Proxmox is a possible platform; Wazuh integration is a future goal. Do not publish credentials, public IP addresses, tokens or live configuration secrets.
