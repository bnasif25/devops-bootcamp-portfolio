# Monitor our own NodeJS app

the app (same profile app as before) now also exposes Prometheus metrics with `prom-client`:

- `/metrics` endpoint with default node metrics
- `http_request_operations_total` counter (every request to `/`)
- `http_request_duration_seconds` histogram (with a fake random delay on `/`)

```bash
docker build -t your-dockerhub-user/nodeapp:1.0 .
docker push your-dockerhub-user/nodeapp:1.0
kubectl apply -f k8s-config.yaml
```

`k8s-config.yaml` has the Deployment, the Service (named port `service`) and a `ServiceMonitor` (path `/metrics`, port `service`) so the prometheus-operator starts scraping the app.

then in Grafana: query `http_request_operations_total` and `http_request_duration_seconds`.
