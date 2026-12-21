# Deploy the microservices with helmfile

`helmfile.yaml` lists all 11 releases — each release is the shared chart (`../06-helm-chart-microservices/charts/microservice`) with its values file.

```bash
helmfile template          # render everything, no cluster needed
helmfile diff
helmfile apply
helmfile destroy
```

No extra repositories: the chart is local, images are public (`gcr.io/google-samples/microservices-demo`, redis from docker hub).
