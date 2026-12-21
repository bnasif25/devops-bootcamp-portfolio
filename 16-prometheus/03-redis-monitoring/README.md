# Monitor a third-party app (Redis)

1. redis + exporter: the prometheus-community `prometheus-redis-exporter` chart pointed at redis (`redis-values.yaml` sets the ServiceMonitor + redisAddress)

```bash
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm install redis-exporter prometheus-community/prometheus-redis-exporter -f redis-values.yaml -n monitoring
```

2. alert rules (`redis-rules.yaml`): RedisDown, RedisTooManyConnections

```bash
kubectl apply -f redis-rules.yaml
```

3. Grafana: import dashboard **763** (Redis Dashboard for Prometheus Redis Exporter) in Grafana.
