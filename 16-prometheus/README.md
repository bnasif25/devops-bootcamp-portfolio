# 16 — Monitoring with Prometheus

- [01-prometheus-stack](01-prometheus-stack/) — prometheus + alertmanager + grafana on EKS with the kube-prometheus-stack helm chart
- [02-alerting](02-alerting/) — alert rules (CPU > 50%, pod can't start) + alertmanager email receiver
- [03-redis-monitoring](03-redis-monitoring/) — redis exporter, alert rules, grafana dashboard
- [04-nodejs-monitoring](04-nodejs-monitoring/) — nodejs app exposing prom-client metrics + ServiceMonitor
