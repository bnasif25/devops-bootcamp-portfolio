# Dockerize the node app

The Dockerfile packages the node app (same app as `01-local-development`) into an image.

```bash
docker build -t my-app:1.0 .
```

Run it on the same docker network as the mongo container:

```bash
docker network create mongo-network          # once
docker run -d --name mongodb --net mongo-network -p 27017:27017 \
  -e MONGO_INITDB_ROOT_USERNAME=admin -e MONGO_INITDB_ROOT_PASSWORD=password mongo

docker run -d --name my-app --net mongo-network -p 3000:3000 my-app:1.0
```

then open http://localhost:3000.

Note: inside the container the app has to use the `mongodb` hostname for the database instead of `localhost` — that's `mongoUrlDockerCompose` in `app/server.js`.
