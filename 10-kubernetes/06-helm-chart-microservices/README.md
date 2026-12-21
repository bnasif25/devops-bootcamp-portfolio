# One shared Helm chart for the microservices

Instead of writing a chart per service there's one chart (`charts/microservice`) with two templates — Deployment + Service — and a values file per service under `values/`.

```bash
helm lint charts/microservice
helm template adservice charts/microservice -f values/adservice-values.yaml
```

install one release by hand:

```bash
helm install adservice charts/microservice -f values/adservice-values.yaml
kubectl get pod -l app=adservice
```

what's in the chart values:

- `appName`, `appImage`, `appVersion`, `appReplicas`
- `containerPort`, `containerEnvVars`
- `servicePort`, `serviceType` (default `ClusterIP`)

The whole set of 11 services can be installed in one go with helmfile — see `../07-helmfile`.
