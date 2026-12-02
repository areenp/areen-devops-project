# areen-devops-project

An end-to-end automated Java build and containerized deployment pipeline built with **GitHub**, **Jenkins**, **Maven**, **Docker**, and **AWS EC2**.

---

## Project Overview

This project demonstrates how code changes pushed to a GitHub repository can automatically trigger a Jenkins pipeline to compile a Java application with Maven, package it with Docker, transfer build artifacts over SSH to a remote Docker host, and launch the updated container.

### Key Highlights
- **Source Control:** GitHub (`main` branch) with `Jenkinsfile` stored inside the repository.
- **CI/CD Engine:** Jenkins Controller running automated pipeline stages and **Poll SCM** triggers.
- **Build Tool:** Apache Maven (`mvn clean package`) with Java.
- **Containerization & Deployment:** Docker image build and container execution on a dedicated remote Docker host via **Publish Over SSH**.

---

## Architecture & Environment

| Component | Role | Details |
| :--- | :--- | :--- |
| **GitHub Repository** | Source & Pipeline Code | Stores Java source code, `pom.xml`, `Dockerfile`, and `Jenkinsfile` |
| **Jenkins Controller** | CI/CD Orchestration | Runs Checkout, Maven build, Docker image build, and SSH deployment |
| **Docker Host** | Container Runtime | Builds/runs application containers inside `/opt/docker` |

---

## Pipeline Workflow (`Jenkinsfile`)

1. **Checkout:** Pulls the latest code and `Jenkinsfile` from GitHub.
2. **Build with Maven:** Compiles source code and packages the artifact using `mvn clean package`.
3. **Build Docker Image:** Builds the Docker image (`areen-devops-project:latest`) from the repository.
4. **Run Container:** Executes a container build/run check during the pipeline flow.
5. **Deploy to Docker Host:** Transfers `Dockerfile` and build artifacts (`target/*.jar`) over SSH using `sshPublisher`, stops/removes any previous `my-app` container, builds the image in `/opt/docker`, and starts the new container.

---

## Repository Structure

```text
areen-devops-project/
├── src/
│   └── ...               # Java application source code
├── Dockerfile            # Container build instructions
├── Jenkinsfile           # Declarative CI/CD pipeline definition
├── pom.xml               # Maven project configuration and dependencies
└── README.md             # Project documentation
