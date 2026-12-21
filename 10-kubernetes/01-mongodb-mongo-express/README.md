# MongoDB + Mongo Express on minikube

Config and credentials are kept out of the deployment yamls:

- `mongo-configmap.yaml` — the mongo address (`mongodb-service:27017`)
- `mongo-secret.yaml` — root username + password (base64, `admin` / `password`)
- `mongo.yaml` — mongodb Deployment + Service
- `mongo-express.yaml` — mongo-express Deployment + Service (NodePort 30000)

```bash
minikube start
kubectl apply -f mongo-secret.yaml
kubectl apply -f mongo-configmap.yaml
kubectl apply -f mongo.yaml
kubectl apply -f mongo-express.yaml

kubectl get pod
kubectl get svc
kubectl logs deployment/mongo-express

minikube service mongo-express-service
```

the last command opens mongo-express in the browser (`minikube service --url mongo-express-service` prints the URL).

note: the current mongo-express image doesn't accept a host:port in `ME_CONFIG_MONGODB_SERVER` (it crashes with `Unable to parse mongodb-service:27017:27017`), so the deployment builds `ME_CONFIG_MONGODB_URL` from the configmap value + secret instead: `mongodb://$(user):$(pass)@$(database_url)`.
