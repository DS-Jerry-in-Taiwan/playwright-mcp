#!/bin/bash

# Start Playwright MCP Docker container
echo "Starting Playwright MCP container..."
docker-compose up -d

# Wait for container to be ready
echo "Waiting for container to start..."
sleep 3

# Check container status
docker ps | grep playwright-mcp

echo "Playwright MCP is running on http://localhost:8931"
