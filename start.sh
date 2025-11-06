#!/bin/bash

# Lavalink Server Runner for DigitalOcean App Platform
# This script downloads and runs Lavalink

set -e

LAVALINK_VERSION="4.0.4"
LAVALINK_JAR="Lavalink.jar"
LAVALINK_URL="https://github.com/lavalink-devs/Lavalink/releases/download/${LAVALINK_VERSION}/Lavalink.jar"

# Get port from environment variable (DigitalOcean provides this)
PORT=${PORT:-8080}

# Verify Java is available
if ! command -v java &> /dev/null; then
    echo "Error: Java is not installed or not in PATH"
    exit 1
fi

echo "Java version:"
java -version
echo ""

# Check if Lavalink JAR exists, if not download it
if [ ! -f "$LAVALINK_JAR" ]; then
    echo "Downloading Lavalink ${LAVALINK_VERSION}..."
    if command -v wget &> /dev/null; then
        wget -O "$LAVALINK_JAR" "$LAVALINK_URL" || {
            echo "wget failed, trying curl..."
            curl -L -o "$LAVALINK_JAR" "$LAVALINK_URL" || {
                echo "Error: Failed to download Lavalink JAR file"
                echo "URL: $LAVALINK_URL"
                exit 1
            }
        }
    elif command -v curl &> /dev/null; then
        curl -L -o "$LAVALINK_JAR" "$LAVALINK_URL" || {
            echo "Error: Failed to download Lavalink JAR file"
            echo "URL: $LAVALINK_URL"
            exit 1
        }
    else
        echo "Error: Neither wget nor curl is available to download Lavalink"
        exit 1
    fi
    
    # Verify JAR file was downloaded
    if [ ! -f "$LAVALINK_JAR" ] || [ ! -s "$LAVALINK_JAR" ]; then
        echo "Error: Lavalink JAR file is missing or empty"
        exit 1
    fi
    echo "Download complete!"
fi

# Update application.yml with PORT from environment
if [ -f "application.yml" ] && [ -n "$PORT" ]; then
    # Use sed to replace port in application.yml if PORT env var is set
    sed -i "s/port:.*/port: ${PORT}/" application.yml
    echo "Updated application.yml port to ${PORT}"
fi

# Update password from environment if set
if [ -f "application.yml" ] && [ -n "$LAVALINK_PASSWORD" ]; then
    # Escape special characters in password for sed
    ESCAPED_PASSWORD=$(echo "$LAVALINK_PASSWORD" | sed 's/[[\.*^$()+?{|]/\\&/g')
    sed -i "s/password:.*/password: \"${ESCAPED_PASSWORD}\"/" application.yml
    echo "Updated application.yml password from environment variable"
fi

# Get password from environment or use default
PASSWORD=${LAVALINK_PASSWORD:-"Rk@77999"}

# Run Lavalink
echo "=========================================="
echo "Starting Lavalink server..."
echo "Port: ${PORT}"
echo "Password: ${PASSWORD}"
echo "=========================================="
echo ""

exec java $JAVA_OPTS -jar "$LAVALINK_JAR"

