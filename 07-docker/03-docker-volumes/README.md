# Persist data with docker volumes

Mongo container with a named volume attached to `/data/db`:

```bash
docker compose up -d
```

insert something:

```bash
docker compose exec mongodb mongosh -u admin -p password --authenticationDatabase admin \
  --eval 'db.getSiblingDB("user-account").users.insertOne({ name: "volume test" })'
```

kill and recreate the container (same as removing it and starting again):

```bash
docker compose down
docker compose up -d
docker compose exec mongodb mongosh -u admin -p password --authenticationDatabase admin \
  --eval 'db.getSiblingDB("user-account").users.find()'
```

the document is still there because the data lives in the `mongo-data` volume, not in the container.

`docker compose down -v` also removes the volume — after that the data is gone.
