FROM amazoncorretto:21-al2023
WORKDIR /app
COPY target/areen-devops-project-1.0.0.jar app.jar
CMD ["java", "-jar", "app.jar"]
