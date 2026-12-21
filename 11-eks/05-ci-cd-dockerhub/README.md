# Complete CI/CD pipeline with EKS and private DockerHub registry

- `deployment.yaml` + `service.yaml` for the app (LoadBalancer on 80 -> 3000), image from DockerHub, pull secret `my-registry-key`
- Jenkinsfile: version bump → jar → image → push → `kubectl set image` → rollout status → commit version back

```bash
kubectl create secret docker-registry my-registry-key \
  --docker-server=https://index.docker.io/v1/ \
  --docker-username=<user> --docker-password=<pass>
kubectl apply -f deployment.yaml -f service.yaml
```
