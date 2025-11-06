# Use OpenJDK 17 as base image
FROM eclipse-temurin:17-jre-jammy

# Set working directory
WORKDIR /app

# Install wget and curl for downloading Lavalink
RUN apt-get update && \
    apt-get install -y wget curl && \
    rm -rf /var/lib/apt/lists/*

# Copy configuration file
COPY application.yml /app/application.yml

# Copy startup script
COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh

# Expose port (DigitalOcean will set PORT env var)
EXPOSE 8080

# Set default Java options
ENV JAVA_OPTS="-Xmx512M -XX:+UseG1GC"

# Run the startup script
CMD ["/app/start.sh"]

