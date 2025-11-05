#!/bin/bash

# Download Lavalink if not already present
if [ ! -f "Lavalink.jar" ]; then
    echo "Downloading Lavalink..."
    wget -O Lavalink.jar https://github.com/lavalink-devs/Lavalink/releases/latest/download/Lavalink.jar
fi

# Run Lavalink
echo "Starting Lavalink server..."
java -Xmx512M -jar Lavalink.jar

