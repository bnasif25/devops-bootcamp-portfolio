# MongoDB stateful service with Helm

MongoDB from the bitnami chart, as a replica set (3 pods), with persistence on a cloud storage class. Written against a Linode LKE cluster where the storage class is `linode-block-storage`.

```bash
helm install mongodb oci://registry-1.docker.io/bitnamicharts/mongodb -f mongodb-values.yaml

kubectl get pods
kubectl get secret mongodb          # chart creates this, with the root password
kubectl get pvc                     # 3 volumes in Bound state
```

mongo-express as the UI, reading the root password from the chart's secret and talking to the headless service:

```bash
kubectl apply -f mongo-express.yaml
kubectl port-forward svc/mongo-express-service 8081:8081     # then http://localhost:8081
```

Ingress (needs an ingress controller in the cluster, nginx):

```bash
helm repo add ingress-nginx https://kubernetes.github.io/ingress-nginx
helm install ingress-nginx ingress-nginx/ingress-nginx
kubectl apply -f ingress.yaml
```

`ingress.yaml` has a placeholder host name (`mongo-express.example.com`) — in the demo it's a real domain pointed at the cluster's load balancer IP.
