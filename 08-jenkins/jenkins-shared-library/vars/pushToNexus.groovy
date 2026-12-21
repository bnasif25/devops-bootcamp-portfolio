#!/usr/bin/env groovy

def call(String registry, String imageName, String tag) {
    echo "📤 Pushing to Nexus at ${registry}"
    // Nexus registry credentials are injected from Jenkins via the
    // usernamePassword credential with id 'nexus' — never hardcode them here.
    withCredentials([usernamePassword(credentialsId: 'nexus', usernameVariable: 'NEXUS_USER', passwordVariable: 'NEXUS_PASS')]) {
        sh "echo \$NEXUS_PASS | docker login ${registry} -u \$NEXUS_USER --password-stdin"
        sh "docker tag ${imageName}:${tag} ${registry}/${imageName}:${tag}"
        sh "docker push ${registry}/${imageName}:${tag}"
    }
}
