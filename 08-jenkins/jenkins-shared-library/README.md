# jenkins-shared-library

shared pipeline steps for my jenkins setup so I dont have to copy paste the same build logic into every Jenkinsfile.

loaded in a Jenkinsfile with:

```groovy
@Library('my-cookbook') _
```

configured under manage jenkins -> system -> global pipeline libraries, pointing at this repo, default branch `main`.

## steps

- `buildJar()` - runs `mvn clean package`
- `buildImage(imageName, tag)` - docker build
- `pushToNexus(registry, imageName, tag)` - docker login + tag + push to the nexus registry. credentials come from the jenkins credential with id `nexus`, nothing hardcoded here (learned that lesson)

used by [java-maven-app](https://github.com/bnasif25/java-maven-app)
