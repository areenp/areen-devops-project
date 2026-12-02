pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                git branch: 'main', url: 'https://github.com/areenp/areen-devops-project.git'
            }
        }

        stage('Build with Maven') {
            steps {
                sh 'mvn clean package'
            }
        }

        stage('Deploy to Docker Host') {
            steps {
                sshPublisher(
                    publishers: [
                        sshPublisherDesc(
                            configName: 'docker-host',
                            transfers: [
                                sshTransfer(
                                    sourceFiles: 'target/*.war, Dockerfile',
                                    removePrefix: 'target',
                                    remoteDirectory: '/opt/docker',
                                    flatten: true,
                                    execCommand: '''
                                        cd /opt/docker
                                        sudo docker stop registerapp 2>/dev/null || true
                                        sudo docker rm registerapp 2>/dev/null || true
                                        sudo docker build -t regapp:v1 .
                                        sudo docker run -d --name registerapp -p 8087:8080 regapp:v1
                                    '''
                                )
                            ]
                        )
                    ]
                )
            }
        }
    }
}
