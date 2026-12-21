# Install Nexus on a droplet

Steps for an Ubuntu droplet (DigitalOcean):

```bash
ssh root@<droplet-ip>
apt update && apt upgrade -y
apt install -y openjdk-17-jre-headless wget

cd /opt
wget https://download.sonatype.com/nexus/3/latest-unix.tar.gz
tar -xvf latest-unix.tar.gz
ls          # nexus-3.x.x-x  sonatype-work
```

create a nexus user and give it the directories:

```bash
useradd -M -d /opt/nexus -s /bin/false nexus
mv nexus-3.* nexus
chown -R nexus:nexus /opt/nexus
chown -R nexus:nexus /opt/sonatype-work
sed -i 's/#run_as_user=""/run_as_user="nexus"/' /opt/nexus/bin/nexus.rc
```

systemd unit (`nexus.service` is in this folder):

```bash
cp nexus.service /etc/systemd/system/nexus.service
systemctl daemon-reload
systemctl enable --now nexus
systemctl status nexus
```

open the port:

```bash
ufw allow 8081
# or add 8081/tcp in the DigitalOcean firewall
```

first-time admin password:

```bash
cat /opt/sonatype-work/nexus3/admin.password
```

then open http://<droplet-ip>:8081
