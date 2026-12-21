# EC2 status checks

`ec2-status-checks.py` prints every instance's state plus its instance/system status, then repeats every 5 seconds with `schedule`.

```bash
python ec2-status-checks.py
```

the `terraform/` folder has the EC2 instance used for this one (`entry-script.sh` installs nginx on first boot).
