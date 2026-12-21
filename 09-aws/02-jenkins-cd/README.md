# CD: deploy from Jenkins pipeline to EC2

`Jenkinsfile` builds the jar and image, pushes to DockerHub, then copies `deploy.sh` over ssh and runs it on the EC2 instance.

Jenkins credentials needed:

- `dockerhub` — username/password
- `ec2-ssh-key` — ssh private key for the EC2 instance (Jenkins ssh agent plugin)

the EC2 security group also needs port 3000 open.
