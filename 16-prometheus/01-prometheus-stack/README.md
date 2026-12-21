# Install the Prometheus stack in Kubernetes

Cluster first (eksctl), then the kube-prometheus-stack helm chart (Prometheus Operator + Alertmanager + Grafana):

```bash
eksctl create cluster --name monitoring --region eu-central-1 --nodes 3 --node-type t3.medium

helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update

helm install monitoring prometheus-community/kube-prometheus-stack -n monitoring --create-namespace
```

check the pods:

```bash
kubectl get pods -n monitoring
```

Grafana (admin password from the secret):

```bash
kubectl get secret monitoring-grafana -n monitoring -o jsonpath="{.data.admin-password}" | base64 -d
kubectl port-forward -n monitoring svc/monitoring-grafana 8080:80
```

the alert rules and alertmanager config from `02-alerting` are applied on top of this release (they need the `release: monitoring` label so the operator picks them up).
