# Use lightweight JDK
FROM eclipse-temurin:21-jdk-alpine

# Set working directory
WORKDIR /app

# Copy jar
COPY services/command-gateway/target/*.jar app.jar

# Run app
ENTRYPOINT ["java", "-jar", "app.jar"]
