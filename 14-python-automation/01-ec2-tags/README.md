# Add environment tags to EC2 instances

`add-env-tags.py` goes through the instances in `eu-central-1` and `eu-west-3` and creates/overwrites the `Environment` tag on all of them.

```bash
python add-env-tags.py
```

needs AWS credentials with ec2:CreateTags / DescribeInstances.
