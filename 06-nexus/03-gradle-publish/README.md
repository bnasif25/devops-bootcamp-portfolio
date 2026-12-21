# Gradle publish to Nexus

Java gradle app (course starter) with a `maven-publish` block pointing at the Nexus `maven-snapshots` repository:

```groovy
publishing {
    repositories {
        maven {
            name = 'nexus'
            url = "http://NEXUS_IP:8081/repository/maven-snapshots/"
            allowInsecureProtocol = true
            credentials {
                username = project.repoUser
                password = project.repoPassword
            }
        }
    }
}
```

credentials come from `gradle.properties` (placeholders here):

```
repoUser = repo-user
repoPassword = <your nexus password>
```

build + publish:

```bash
gradle build
gradle publish
```

the jar shows up under maven-snapshots in Nexus.
