# CD: deploy to Linode LKE from Jenkins

1. create the cluster on Linode (LKE), download the kubeconfig
2. Jenkins → manage plugins → install the **Kubernetes CLI** plugin
3. add the kubeconfig as a Jenkins credential (kind: Secret file, id `lke-kubeconfig`)
4. pipeline uses `withKubeConfig([credentialsId: 'lke-kubeconfig'])` and `kubectl apply`
