# Jenkins install

I ran Jenkins as a docker container on my machine, with the docker socket mounted so the pipeline could build images. Also ran k3d for the deploy stage.

## Run it

```bash
docker run -d -p 8080:8080 \
  -v jenkins_home:/var/jenkins_home \
  -v /var/run/docker.sock:/var/run/docker.sock \
  --name jenkins jenkins/jenkins:lts
```

Unlock password:

```bash
docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
```

The jenkins image doesn't ship with docker CLI or kubectl, so those went in the container too (also maven as a tool in Manage Jenkins → Tools).

## Plugins

- Pipeline
- Docker Pipeline
- Git
- Ignore Committer Strategy (see walkthrough — stops the version bump commit from retriggering the build)

## Credentials

- `nexus` — username/password for the docker registry
- `gitlab` — username/password so the pipeline can push the version bump commit back

## Global pipeline library

Manage Jenkins → System → Global Pipeline Libraries

- name: `my-cookbook`
- source: git → `jenkins-shared-library` repo
- default branch: `main`

Then a Jenkinsfile only needs:

```groovy
@Library('my-cookbook') _
```

## On a DigitalOcean droplet (course demo)

Same setup on an Ubuntu droplet — the demo steps I followed for the server part:

```bash
# ssh into the droplet
ssh root@<droplet-ip>

apt update && apt upgrade -y

# docker
curl -fsSL https://get.docker.com -o get-docker.sh && sh get-docker.sh

# jenkins (as a container on the droplet)
docker run -d -p 8080:8080 -p 50000:50000 \
  -v jenkins_home:/var/jenkins_home \
  -v /var/run/docker.sock:/var/run/docker.sock \
  jenkins/jenkins:lts
```

Open port 8080 in the droplet firewall / DigitalOcean firewall, then the wizard on `http://<droplet-ip>:8080`.
