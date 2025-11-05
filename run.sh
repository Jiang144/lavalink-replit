#!/bin/bash

# Lavalink Server Runner for Replit
# This script downloads and runs Lavalink

# Don't exit on error for download retries, but exit on critical failures
set +e

# Try latest stable version first, fallback if needed
LAVALINK_VERSION="4.0.4"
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

# Check if application.yml exists
if [ ! -f "application.yml" ]; then
    echo "Warning: application.yml not found. Lavalink will use default configuration."
fi

# Run Lavalink
echo "Starting Lavalink server..."
echo "Server will be available at: https://your-repl-url.repl.co"
echo "Port: 443"
echo "Password: Rk@77999"
echo ""
echo "If you see errors, check:"
echo "1. Java version (should be 17+)"
echo "2. Network connectivity"
echo "3. Lavalink JAR file integrity"
echo ""
java $JAVA_OPTS -jar "$LAVALINK_JAR"
