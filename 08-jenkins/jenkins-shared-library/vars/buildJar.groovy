#!/usr/bin/env groovy

def call() {
    echo "🍞 Baking the JAR using the communal recipe..."
    sh 'mvn clean package'
    echo "✅ JAR is ready!"
}
