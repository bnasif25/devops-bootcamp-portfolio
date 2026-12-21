# Create a droplet and a new linux user

1. DigitalOcean → Create droplet: Ubuntu 22.04, 2GB RAM, region closest, add your SSH key.
2. ssh in:

```bash
ssh root@<droplet-ip>
```

3. update and install java (the app needs a JVM):

```bash
apt update && apt upgrade -y
apt install -y openjdk-17-jdk
```

4. create a linux user (security best practice — don't run the app as root):

```bash
adduser nasif
usermod -aG sudo nasif

# copy the root ssh key for the new user
rsync --archive --chown=nasif:nasif ~/.ssh /home/nasif
```

5. from now on: `ssh nasif@<droplet-ip>`

6. firewall (if ufw is enabled):

```bash
ufw allow OpenSSH
ufw allow 8080
ufw enable
```
