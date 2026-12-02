pipeline {
    agent any

    tools {
        maven 'maven-3'
        jdk 'java-21'
    }

    stages {
        stage('Checkout') {
            steps {
                echo 'Cloning repository...'
            }
        }

        stage('Build with Maven') {
            steps {
                sh 'mvn clean package'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t areen-devops-project:latest .'
            }
        }

        stage('Run Container') {
            steps {
                sh 'docker run --rm areen-devops-project:latest'
            }
        }
    }
}
