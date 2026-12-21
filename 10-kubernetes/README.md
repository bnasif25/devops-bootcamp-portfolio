# 10 — Kubernetes

Demos from the Kubernetes module, run on a local minikube cluster unless noted:

- [01-mongodb-mongo-express](01-mongodb-mongo-express/) — mongodb + mongo-express deployment, configmap + secret
- [02-mosquitto-configmap-secret](02-mosquitto-configmap-secret/) — mosquitto with configmap and secret volume types
- [03-mongodb-helm](03-mongodb-helm/) — mongodb chart with helm, mongo-express, ingress (LKE values)
- [04-private-registry](04-private-registry/) — pull the app image from a private registry (imagePullSecret)
- [05-microservices](05-microservices/) — manifests for all the online shop microservices
- [06-helm-chart-microservices](06-helm-chart-microservices/) — one shared helm chart for all services
- [07-helmfile](07-helmfile/) — deploy the whole thing with helmfile
