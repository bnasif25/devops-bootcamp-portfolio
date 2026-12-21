# Deploy the java gradle app on the droplet

app: java gradle project (course starter `java-react-example`).

build the jar locally:

```bash
gradle build
ls build/libs/
```

copy it to the droplet and run:

```bash
scp build/libs/*.jar nasif@<droplet-ip>:~/
ssh nasif@<droplet-ip>
java -jar app.jar
```

the app listens on 8080: open `http://<droplet-ip>:8080`.

if java isn't on the droplet yet: `sudo apt install -y openjdk-17-jdk` (see 01-droplet-setup).
