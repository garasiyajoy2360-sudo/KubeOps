# Stage 1: Build application
FROM maven:3.9-eclipse-temurin-21 AS builder

WORKDIR /app

# Copy Maven configuration
COPY pom.xml .

# Download dependencies
RUN mvn dependency:go-offline

# Copy source code
COPY src ./src

# Build application
RUN mvn clean package -DskipTests


# Stage 2: Runtime image
FROM eclipse-temurin:21-jre

WORKDIR /app

# Create non-root user in runtime image
RUN groupadd --system --gid 10001 kubeops && \
    useradd --system --uid 10001 --gid kubeops kubeops

# Copy generated JAR
COPY --from=builder /app/target/*.jar app.jar

# Set application ownership
RUN chown kubeops:kubeops /app/app.jar

# Switch to non-root user
USER 10001:10001

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
