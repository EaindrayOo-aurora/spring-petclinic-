# Java 17 runtime environment
FROM eclipse-temurin:17-jre

# Working directory inside the container
WORKDIR /app

# Copy the Maven-built JAR into the container
COPY target/spring-petclinic-4.0.0-SNAPSHOT.jar app.jar

# Spring Boot default application port
EXPOSE 8080

# Start the application
ENTRYPOINT ["java", "-jar", "app.jar"]
