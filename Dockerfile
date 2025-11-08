# Use a standard Java 21 image from the Eclipse Foundation
FROM eclipse-temurin:21-jdk-alpine
WORKDIR /app

# Point to the .jar file built by Maven
ARG JAR_FILE=target/*.jar

# Copy the .jar file into the container
COPY ${JAR_FILE} application.jar

# Expose the port your Spring app runs on
EXPOSE 8080

# Run the .jar file
ENTRYPOINT ["java", "-jar", "/app/application.jar"]