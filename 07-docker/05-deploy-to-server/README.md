# Deploy the docker app with compose on a server

The app image is built by the Jenkins pipeline and pushed to a private registry (the course demo uses Amazon ECR). On the server you log in to the registry and start everything with the compose file.

```bash
scp docker-compose.yaml root@<server-ip>:~
ssh root@<server-ip>

# log in to the private registry (ECR example)
aws ecr get-login-password --region us-east-1 \
  | docker login --username AWS --password-stdin <aws-account-id>.dkr.ecr.us-east-1.amazonaws.com

# in the compose file the app image is <aws-account-id>.dkr.ecr.us-east-1.amazonaws.com/my-app:1.0
# (here as ${DOCKER_REGISTRY}/my-app:1.0 — export DOCKER_REGISTRY first)
export DOCKER_REGISTRY=<aws-account-id>.dkr.ecr.us-east-1.amazonaws.com
docker compose -f docker-compose.yaml up -d
```

- app: http://<server-ip>:3000
- mongo-express: http://<server-ip>:8081

On the server the compose file starts three containers: `my-app`, `mongodb` and `mongo-express`. The app image comes from the registry, the other two straight from Docker Hub.
