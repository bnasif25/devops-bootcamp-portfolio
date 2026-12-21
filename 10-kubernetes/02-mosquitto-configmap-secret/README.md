# Mosquitto with ConfigMap and Secret volume types

Broker config (`mosquitto.conf`) comes from a ConfigMap mounted on `/mosquitto/config`, the secret value comes from a Secret mounted on `/mosquitto/secret` (read only).

```bash
kubectl apply -f mosquitto-configmap.yaml
kubectl apply -f mosquitto-secret.yaml
kubectl apply -f mosquitto.yaml

kubectl get pod
kubectl logs deployment/mosquitto
```

the logs show the broker starting with the config from the configmap (listener 9001).

to check the mounts:

```bash
kubectl exec -it deployment/mosquitto -- ls /mosquitto/config /mosquitto/secret
kubectl exec -it deployment/mosquitto -- cat /mosquitto/config/mosquitto.conf
```
