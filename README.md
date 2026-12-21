# DevOps Bootcamp Portfolio

Labs and demo projects from the TechWorld with Nana DevOps Bootcamp, one folder per module.

| Module | Folder | What's inside |
|---|---|---|
| 05 — Cloud & IaaS basics | [05-cloud](05-cloud/) | droplet setup + new linux user, java gradle app deploy |
| 06 — Artifact repository manager with Nexus | [06-nexus](06-nexus/) | nexus install on droplet (systemd), repo/user setup, gradle + maven publish config |
| 07 — Containers with Docker | [07-docker](07-docker/) | node + mongo + mongo-express local dev, Dockerfile, volumes |
| 08 — Build automation & CI/CD with Jenkins | [08-jenkins](08-jenkins/) | java-maven-app pipeline (Jenkinsfile), jenkins-shared-library, install notes, job screenshots |
| 09 — AWS services | [09-aws](09-aws/) | ec2 webapp, jenkins cd to ec2, docker-compose pipeline, aws cli, ecr |
| 10 — Container orchestration with Kubernetes | [10-kubernetes](10-kubernetes/) | mongodb + mongo-express on minikube (configmap/secret), mosquitto volumes, helm chart, private registry, microservices manifests, helmfile |
| 11 — Kubernetes on AWS EKS | [11-eks](11-eks/) | fargate profile, eksctl cluster, jenkins cd to eks/lke, ci/cd with dockerhub + ecr |
| 12 — Infrastructure as Code with Terraform | [12-terraform](12-terraform/) | aws infra, modules, eks, s3 remote state, ci/cd with terraform |
| 13 — Programming with Python | [13-python](13-python/) | countdown app, spreadsheet automation, GitLab API project list |
| 14 — Automation with Python | [14-python-automation](14-python-automation/) | ec2 tags, ec2 status checks, eks info, volume backups/restore, website monitoring, terraform ec2 |
| 15 — Configuration management with Ansible | [15-ansible](15-ansible/) | nodejs + nexus deploy playbooks, docker, terraform integration, dynamic inventory, k8s, jenkins, roles |
| 16 — Monitoring with Prometheus | [16-prometheus](16-prometheus/) | kube-prometheus-stack install, alert rules + alertmanager email, redis exporter, nodejs prom-client app |

Submission map (demo → folder): [submission.md](submission.md). Study notes: [notes/](notes/).

Application code in the labs comes from the course's demo repos ([twn-devops-bootcamp](https://gitlab.com/twn-devops-bootcamp/latest)). The Dockerfiles, Jenkinsfiles, manifests and everything else are what I built while following the demos.
