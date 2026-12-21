# Complete the CI/CD pipeline (docker-compose, dynamic versioning)

The full pipeline: bump the version, build the jar, build+push the image, deploy on EC2 with docker-compose, then commit the new version back to git.

`docker-compose.yaml` runs the app plus mongo and mongo-express on the EC2 instance. The pipeline `scp`s it to the instance and runs `docker compose up -d`.

Note: in the demo the Linux commands on the remote host were pulled out into a separate shell script and executed from the Jenkinsfile.
