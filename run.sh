#!/bin/bash

# Lavalink Server Runner for Replit
# This script downloads and runs Lavalink

set -e  # Exit on error

LAVALINK_VERSION="4.0.5"
LAVALINK_JAR="Lavalink.jar"
LAVALINK_URL="https://github.com/lavalink-devs/Lavalink/releases/download/${LAVALINK_VERSION}/Lavalink.jar"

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
    wget -O "$LAVALINK_JAR" "$LAVALINK_URL" || {
        echo "Failed to download Lavalink. Trying curl..."
        curl -L -o "$LAVALINK_JAR" "$LAVALINK_URL" || {
            echo "Error: Failed to download Lavalink JAR file"
            exit 1
        }
    }
    echo "Download complete!"
fi

# Check if application.yml exists
if [ ! -f "application.yml" ]; then
    echo "Warning: application.yml not found. Lavalink will use default configuration."
fi

# Run Lavalink
echo "Starting Lavalink server..."
echo "Server will be available at: http://0.0.0.0:2333"
echo "Password: Rk@77999"
echo ""
java $JAVA_OPTS -jar "$LAVALINK_JAR"
