# Maven deploy to Nexus

`pom.xml` has the `distributionManagement` snapshotRepository pointing at Nexus:

```xml
<distributionManagement>
    <snapshotRepository>
        <id>nexus-snapshots</id>
        <url>http://NEXUS_IP:8081/repository/maven-snapshots</url>
    </snapshotRepository>
</distributionManagement>
```

the credentials go in `~/.m2/settings.xml` — the `<id>` has to match the one in `distributionManagement`:

```bash
mkdir -p ~/.m2
cp settings.xml ~/.m2/settings.xml      # then edit username/password
```

deploy:

```bash
mvn package
mvn deploy
```
