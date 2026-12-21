# Ansible integration in Jenkins

`Jenkinsfile` runs the playbook from a Jenkins job: it copies the ansible files to a remote ansible control node, installs ansible there and runs the playbook against the managed nodes.

- Jenkins credentials: ssh key for the ansible control node (id `ansible-ssh-key`)
- the control node needs the ssh key for the managed EC2 instances (copied the same way in the demo)
- the playbook is the one from `03-ansible-docker`

the stages copy the playbook + config, install `ansible python3-boto3`, and execute `ansible-playbook --inventory hosts deploy-docker.yaml` remotely.
