# Complete CI/CD with Terraform

The pipeline provisions the server itself instead of deploying to one that already exists:

1. build the jar
2. build + push the docker image
3. `terraform apply` — provisions the EC2 instance
4. deploy the new version on the provisioned instance with docker compose

extras the demo goes through: create an SSH key pair (for the provisioned server), install terraform inside the Jenkins container (`Dockerfile` here adds the terraform binary), add the terraform config to the app repo, add the `provision` stage to the Jenkinsfile.
