# Alerting

`alert-rules.yaml` — PrometheusRule with two alerts:

- HostHighCpuLoad: `100 - (avg by(instance) (rate(node_cpu_seconds_total{mode="idle"}[2m])) * 100) > 50` for 2m
- PodCannotStart: a pod waiting in CrashLoopBackOff or ImagePullBackOff for 2m

`alertmanager-config.yaml` — AlertmanagerConfig with an email receiver (gmail smtp, password from the `gmail-auth` secret). `email-secret.yaml` creates that secret.

```bash
kubectl apply -f email-secret.yaml
kubectl apply -f alert-rules.yaml
kubectl apply -f alertmanager-config.yaml
```

the `release: monitoring` label on the rule object is what makes the prometheus-operator load it.
