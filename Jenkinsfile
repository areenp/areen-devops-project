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
                sh 'docker run -d --rm --name areen-local-app -p 8081:8080 areen-devops-project:latest'
            }
        }

        stage('Deploy to Docker Host') {
            steps {
                sshPublisher(publishers: [
                    sshPublisherDesc(
                        configName: 'docker-host',
                        transfers: [
                            sshTransfer(
                                sourceFiles: 'target/*.jar, Dockerfile',
                                removePrefix: '',
                                remoteDirectory: '',
                                execCommand: '''
                                    cd /opt/docker
                                    docker stop my-app || true
                                    docker rm my-app || true
                                    docker build -t my-app:latest .
                                    docker run -d --name my-app -p 8085:8080 my-app:latest
                                '''
                            )
                        ]
                    )
                ])
            }
        }
    }
}
