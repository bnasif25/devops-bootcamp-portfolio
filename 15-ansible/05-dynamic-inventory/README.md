# Configure dynamic inventory

The `aws_ec2` inventory plugin builds the host list straight from AWS — no IPs in a file.

`aws_ec2.yaml`:

```yaml
plugin: amazon.aws.aws_ec2
regions:
  - eu-central-1
filters:
  tag:Name: dev*
keyed_groups:
  - key: tags.Environment
    prefix: env
```

`ansible.cfg` points `inventory` at the yaml and enables the plugin. Test the inventory:

```bash
ansible-inventory --graph
ansible-inventory --host <instance-id>
```
