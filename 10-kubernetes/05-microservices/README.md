# Microservices on Kubernetes

Manifests for the online shop microservices (the Google microservices-demo app): 11 deployments + services.

- deployments have liveness/readiness probes
- resources requests/limits on the services that need them (adservice, redis, emailservice)
- redis-cart has an emptyDir volume for its data, cartservice points at it (`REDIS_ADDR=redis-cart:6379`)
- frontend is the entry point: Service type LoadBalancer on port 80 -> 8080

```bash
kubectl apply -f microservices.yaml
kubectl get pods
kubectl get svc
kubectl get svc frontend        # EXTERNAL-IP
```

On a cloud cluster (the demo uses Linode LKE) the `frontend` LoadBalancer gets an external IP, open `http://<external-ip>` in the browser.
