# Docker basics → KCNA: fast start

Verified against official sources on 5 October 2026. Start with three focused Docker sessions of about 45–60 minutes each. These times are a suggested learning pace, not an exam-readiness promise.

## 1. Read these first

1. [Docker: What is a container?](https://docs.docker.com/get-started/docker-concepts/the-basics/what-is-a-container/) — understand an isolated process running an application.
2. [Docker: What is an image?](https://docs.docker.com/get-started/docker-concepts/the-basics/what-is-an-image/) — understand the package used to create containers.
3. [Docker's short application tutorial](https://docs.docker.com/get-started/tutorials/run-an-app/) — a practical overview of running, composing and building. For your first pass, stop before publishing to Docker Hub.

## 2. The seven ideas to understand

| Idea | Plain meaning | Example / official reading |
|---|---|---|
| Image | A packaged application and its dependencies; a template for containers. | `nginx:alpine`; [Docker overview](https://docs.docker.com/get-started/docker-overview/) |
| Container | An instance of an image with its own runtime configuration and writable layer; it can be running or stopped. | Two containers can use the same image; [container basics](https://docs.docker.com/get-started/docker-concepts/the-basics/what-is-a-container/) |
| Dockerfile | Instructions for building an image. | `FROM`, `COPY`, `RUN`, `CMD`; [writing a Dockerfile](https://docs.docker.com/get-started/docker-concepts/building-images/writing-a-dockerfile/) |
| Registry | A place to store and share images. A repository groups related images inside it. | Docker Hub; [registry basics](https://docs.docker.com/get-started/docker-concepts/the-basics/what-is-a-registry/) |
| Port publishing | Forward a port on your computer to a port where the container application listens. | `127.0.0.1:8080:80`; [ports](https://docs.docker.com/get-started/docker-concepts/running-containers/publishing-ports/) |
| Volume | Docker-managed storage that can survive container removal. A bind mount instead connects a particular host path. | Database data in a volume, local source files in a bind mount; [persistence](https://docs.docker.com/get-started/docker-concepts/running-containers/persisting-container-data/), [bind mounts](https://docs.docker.com/engine/storage/bind-mounts/) |
| Compose | A YAML file plus commands to manage an application's services, networking and storage together. | Web app + database; [Compose basics](https://docs.docker.com/get-started/docker-concepts/the-basics/what-is-docker-compose/) |

Think: **Dockerfile → build an image → run a container**. A registry distributes images. Ports connect to the app; storage keeps its data. Compose records the setup in a file.

`RUN` executes while building an image. `CMD` gives the default command when a container starts. `EXPOSE` documents an intended port; it does not publish that port to your computer. [Dockerfile instructions](https://docs.docker.com/get-started/docker-concepts/building-images/writing-a-dockerfile/), [publishing ports](https://docs.docker.com/get-started/docker-concepts/running-containers/publishing-ports/)

## 3. Three short sessions

| Session | Do | Finish when you can… |
|---|---|---|
| 1: Run and inspect | Read container/image basics; do lab A below. | Explain the image/container difference, find logs, stop and restart a container, interpret the port mapping. |
| 2: Build | Read Dockerfile basics; do lab B. | Explain `FROM`, `COPY`, build versus run, and why changing source requires rebuilding this image. |
| 3: Keep data and use Compose | Read persistence and Compose basics; do lab C and its volume exercise. | Explain volume versus container storage; start/stop the app from its YAML file. |

Prerequisite for the optional hands-on work: a working Docker installation with its engine running, plus Compose for lab C. Check with `docker version` and `docker compose version`. If the first command shows a connection error, start your Docker engine before continuing. The guide does not install software or execute the lab for you.

## 4. Mini lab: a tiny web page

The examples deliberately publish to `127.0.0.1`, keeping the web port local to your computer. The final number is nginx's container port. [Official port syntax](https://docs.docker.com/get-started/docker-concepts/running-containers/publishing-ports/)

### A. Run somebody else's image

```sh
docker run -d --name kcna-web -p 127.0.0.1:8080:80 nginx:alpine
docker ps
curl http://127.0.0.1:8080
docker logs kcna-web
docker stop kcna-web
docker ps -a
docker start kcna-web
```

Expected: nginx's welcome page; after stopping, the container remains listed by `docker ps -a`. `-d` runs it in the background; `--name` supplies a convenient name. You can also open `http://127.0.0.1:8080` in your browser. If that port is occupied, choose `127.0.0.1:8081:80` and use port 8081 in the URL.

Clean up only the container you just created:

```sh
docker stop kcna-web
docker rm kcna-web
```

### B. Build your own image

Create a fresh folder and work inside it:

```sh
mkdir kcna-docker-lab
cd kcna-docker-lab
```

Create `index.html`:

```html
<!doctype html>
<html lang="en"><meta charset="utf-8"><title>My Docker lab</title>
<h1>Hello from my Docker image</h1></html>
```

Create `Dockerfile` (no filename extension):

```dockerfile
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
```

Build and run:

```sh
docker build -t kcna-page:1 .
docker run -d --name kcna-page -p 127.0.0.1:8080:80 kcna-page:1
curl http://127.0.0.1:8080
docker logs kcna-page
docker stop kcna-page
docker rm kcna-page
```

Expected: your heading. `-t` names/tags the image; `.` selects the current directory as the build context. nginx's base image already supplies its startup command. Editing `index.html` later does not change an existing image: rebuild and create a container from the new build. [Dockerfile guide](https://docs.docker.com/get-started/docker-concepts/building-images/writing-a-dockerfile/)

### C. Record it in Compose and observe persistence

In the same folder create `compose.yaml`:

```yaml
services:
  web:
    build: .
    ports:
      - "127.0.0.1:8080:80"
    volumes:
      - lab-data:/practice
volumes:
  lab-data:
```

```sh
docker compose up -d --build
docker compose ps
curl http://127.0.0.1:8080
docker compose exec web sh -c 'echo hello > /practice/note.txt'
docker compose down
docker compose up -d
docker compose exec web cat /practice/note.txt
docker compose down
```

Expected: `hello` remains after the first `down` and recreation because it is in the named volume. The final `down` stops/removes this Compose app but keeps its volume. When finished with the practice data, `docker compose down --volumes` removes this project's volume as well. [Compose model](https://docs.docker.com/compose/intro/compose-application-model/), [Compose cleanup](https://docs.docker.com/get-started/docker-concepts/the-basics/what-is-docker-compose/)

## 5. Move from Docker to KCNA

Docker practice gives you the container foundation. KCNA also covers Kubernetes and the wider cloud native ecosystem; it is a conceptual multiple-choice exam. Current official domain weights are below. Use these rather than older five-domain study plans. [CNCF KCNA page](https://www.cncf.io/training/certification/KCNA/), [CNCF curriculum README](https://github.com/cncf/curriculum/tree/master/kcna)

| Official domain | Weight | Suggested first study targets |
|---|---:|---|
| Kubernetes Fundamentals | 44% | Cluster, node, control plane, Pod, Deployment, Service, namespace, ConfigMap and Secret. |
| Container Orchestration | 28% | Why orchestration is needed; scheduling, desired state, scaling, storage, networking and basic security. |
| Cloud Native Application Delivery | 16% | CI/CD, GitOps, application deployment and how telemetry helps operate applications. |
| Cloud Native Architecture | 12% | Microservices, resilience, portability, cloud native principles and the CNCF ecosystem. |

The targets above are a beginner reading sequence, not a transcription of every exam objective. Check the [official curriculum PDF](https://github.com/cncf/curriculum/blob/master/KCNA_Curriculum.pdf) for the complete scope before exam preparation.

Read next:

1. [Kubernetes Basics](https://kubernetes.io/docs/tutorials/kubernetes-basics/) — deploy, explore, expose, scale and update an app.
2. [Linux Foundation Introduction to Kubernetes (LFS158)](https://training.linuxfoundation.org/training/introduction-to-kubernetes/) — currently listed as free ($0), beginner level, with 15–20 hours of material. Enrollment requires login; no enrollment was performed here.
3. [Kubernetes overview](https://kubernetes.io/docs/concepts/overview/) — orchestration and desired state.
4. [CNCF Cloud Native Glossary](https://glossary.cncf.io/) — look up unfamiliar terms as they appear.

The older LFS151 cloud infrastructure course link currently redirects to an inactive-course page, so it is not included as an available course. [Linux Foundation course status](https://training.linuxfoundation.org/training/introduction-to-cloud-infrastructure-technologies/)

## 6. Quick readiness check

Before moving on, explain without looking:

- Image versus container; build versus run.
- Why `8080:80` has two numbers.
- Why deleting a container can lose files, and how a volume changes that.
- What a registry does and why a Dockerfile is useful.
- What Compose saves you from typing repeatedly.

For KCNA, then explain why a system needs orchestration when it has many containers across machines. Kubernetes manages containerized workloads; it supports container runtimes such as containerd and CRI-O, so learning Docker does not mean every Kubernetes cluster runs Docker Engine. [Kubernetes containers](https://kubernetes.io/docs/concepts/containers/)

## 7. Self quiz — try before reading answers

1. Can one image create several containers?
2. In `127.0.0.1:8080:80`, which port do you visit?
3. Does `EXPOSE 80` publish the application to your computer?
4. Does stopping a container remove it?
5. Does removing a container automatically remove its named volume?
6. Does editing your local HTML change an image already built with `COPY`?
7. What runs at build time: `RUN` or `CMD`?
8. Is Docker knowledge alone the complete KCNA scope?

Answers: **1** Yes. **2** 8080, at `127.0.0.1`. **3** No; publish with `-p` or Compose `ports`. **4** No. **5** No. **6** No; rebuild. **7** `RUN`; `CMD` supplies the runtime default. **8** No; study all four official domains.

Verification note: learning links and domain weights were checked against live official pages. The lab was written from documented commands but was not executed in this session.
