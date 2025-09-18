# 1. Use Ubuntu 18.04 as base image
FROM ubuntu:bionic

# 2. Install OpenJDK 8
RUN apt-get update && \
    apt-get install -y openjdk-8-jdk && \
    apt-get clean

# 3. Check Java version
RUN java -version

# 4. Copy the JAR into container
COPY target/hellodocker-0.0.1-SNAPSHOT.jar /app/app.jar

# 5. Command to run your Java app
CMD ["java", "-cp", "/app/app.jar", "com.example.App"]
