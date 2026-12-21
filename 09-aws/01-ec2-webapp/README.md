# Deploy a web application on an EC2 instance

1. EC2 → launch instance: Ubuntu, t2.micro, security group allowing 22, 8080 and 3000
2. ssh in:

```bash
ssh ubuntu@<ec2-public-ip>
```

3. install docker:

```bash
sudo apt update && sudo apt install -y docker.io
sudo service docker start
sudo usermod -aG docker ubuntu   # then log out/in
```

4. log in to the private docker registry and run the app image:

```bash
docker login
docker pull <dockerhub-user>/my-app:1.0
docker run -d -p 3000:3000 <dockerhub-user>/my-app:1.0
```

5. open http://<ec2-public-ip>:3000
