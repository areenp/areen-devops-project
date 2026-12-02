# End-to-End CI/CD Pipeline for Java Web Application using GitHub, Jenkins, Maven & Docker on AWS EC2

![Build Tool](https://img.shields.io/badge/Build-Apache%20Maven-C71A36?logo=apachemaven&logoColor=white)
![CI/CD](https://img.shields.io/badge/CI%2FCD-Jenkins%20Pipeline-D24939?logo=jenkins&logoColor=white)
![Container](https://img.shields.io/badge/Container-Docker%20%26%20Tomcat-2496ED?logo=docker&logoColor=white)
![Cloud](https://img.shields.io/badge/Cloud-AWS%20EC2-FF9900?logo=amazonec2&logoColor=white)

## Table of Contents
1. [Project Overview]
2. [System Architecture & CI/CD Workflow]
3. [Technology Stack]
4. [Repository Structure]
5. [Infrastructure & Network Setup (AWS EC2)]
6. [Step-by-Step Configuration Guide]
7. [Pipeline Breakdown (`Jenkinsfile`)]
8. [Verification & Accessing the Application]
9. [Real-World Challenges & Troubleshooting Log]
10. [Future Enhancements]

---

## Project Overview

This project demonstrates a complete, automated **Continuous Integration and Continuous Deployment (CI/CD)** pipeline built on **AWS EC2**. Whenever code changes are pushed to GitHub, **Jenkins** automatically pulls the repository, compiles and packages the Java web application into a deployable Web Application Archive (`webapp.war`) using **Apache Maven**, transfers the build artifact along with the `Dockerfile` over SSH to a separate **Docker Host EC2 instance**, builds a custom **Apache Tomcat** Docker image, and deploys the live containerized web application.

The application itself is a **DevOps Learning User Registration Web Application** built with JSP, HTML5, and CSS3, served via Apache Tomcat inside a Docker container.

---

## System Architecture & CI/CD Workflow

The architecture decouples the CI/build server from the runtime container host across two dedicated AWS EC2 instances:

```text
+-------------------+       1. Git Push        +-----------------------------------+
|                   | -----------------------> |                                   |
|     Developer     |                          |        GitHub Repository          |
|                   |                          |  (areenp/areen-devops-project)    |
+-------------------+                          +-----------------------------------+
                                                                 |
                                                                 | 2. Poll / Trigger Build
                                                                 v
                                               +-----------------------------------+
                                               |      Jenkins Server (EC2 #1)      |
                                               |  - Stage 1: Git Checkout          |
                                               |  - Stage 2: Maven Clean Package   |
                                               |    -> Generates target/webapp.war |
                                               |  - Stage 3: Publish Over SSH      |
                                               +-----------------------------------+
                                                                 |
                                                                 | 3. SCP/SSH Transfer
                                                                 |    (webapp.war + Dockerfile)
                                                                 v
                                               +-----------------------------------+
                                               |       Docker Host (EC2 #2)        |
                                               |  - Directory: /opt/docker         |
                                               |  - Stop/Remove Old Container      |
                                               |  - Build Image: regapp:v1         |
                                               |  - Run Container: registerapp     |
                                               |    (Host 8087 -> Container 8080)  |
                                               +-----------------------------------+
                                                                 |
                                                                 | 4. HTTP Access
                                                                 v
                                               +-----------------------------------+
                                               |           End User Browser        |
                                               | http://<EC2-PUBLIC-IP>:8087/webapp|
                                               +-----------------------------------+


#Screeshots
![AWS EC2 Jenkins Server](screenshots/01-ec2-jenkins-server.png)
![Java & Git Setup on Jenkins Server](screenshots/02-jenkins-java-git-setup.png)
![AWS EC2 Docker Host](screenshots/03-ec2-docker-host.png)
![Jenkins Pipeline Job](screenshots/04-jenkins-pipeline-job.png)
![Maven WAR Build & SSH Deployment Success](screenshots/05-maven-build-ssh-deploy-success.png)
![Live DevOps Learning Registration App](screenshots/06-live-registration-app.png)
