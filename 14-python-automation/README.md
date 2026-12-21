# 14 — Automation with Python

- [01-ec2-tags](01-ec2-tags/) — add an Environment tag to every EC2 instance
- [02-ec2-status-checks](02-ec2-status-checks/) — print EC2 status checks every few seconds
- [03-eks-status-checks](03-eks-status-checks/) — list EKS clusters with status/version/endpoint
- [04-volume-backups](04-volume-backups/) — backup EC2 volumes (snapshots), delete old ones, restore a volume
- [05-website-monitoring](05-website-monitoring/) — website monitor + email alert + restart over ssh
- [terraform](terraform/) — the EC2 instance used by the status checks demo

```bash
pip install -r requirements.txt
aws configure
```
