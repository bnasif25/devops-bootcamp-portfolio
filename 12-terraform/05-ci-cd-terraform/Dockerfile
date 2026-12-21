FROM jenkins/jenkins:lts-jdk17
USER root

# docker cli
RUN apt-get update && apt-get install -y ca-certificates curl unzip && \
    curl -fsSL https://get.docker.com -o get-docker.sh && sh get-docker.sh && rm get-docker.sh

# terraform
RUN curl -fsSL https://releases.hashicorp.com/terraform/1.9.8/terraform_1.9.8_linux_amd64.zip -o tf.zip && \
    unzip tf.zip -d /usr/local/bin && rm tf.zip
