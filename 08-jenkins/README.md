# 08 — Build automation & CI/CD with Jenkins

What's in here:

- `java-maven-app/` — java spring boot app + `Jenkinsfile`: bump version, build jar, build docker image, push to private Nexus registry, commit the version bump back, deploy to a local k3d cluster.
- `jenkins-shared-library/` — the reusable groovy steps (`buildJar`, `buildImage`, `pushToNexus`) used by the Jenkinsfile via `@Library('my-cookbook')`.
- `02-webhook/` — GitLab webhook → Jenkins notes
- `01-install/` — how the Jenkins container was set up (docker socket, plugins, credentials, the tool installs).
- `screenshots/ci-pipeline/` — screenshots from the first freestyle job runs.

The full story (what worked, the version-bump loop, docker.sock permissions, k3d pulling from an insecure registry) is in [`java-maven-app/WALKTHROUGH.md`](java-maven-app/WALKTHROUGH.md).
