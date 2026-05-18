# Playwright MCP Docker Development

## Quick Start

### 1. Start the container

```bash
# Using docker-compose (recommended)
docker-compose up -d

# Or using the helper script
chmod +x start.sh
./start.sh
```

### 2. Verify it's running

```bash
docker ps | grep playwright-mcp
```

### 3. Access the service

The Playwright MCP server will be available at:
- **URL**: http://localhost:8931

### 4. Stop the container

```bash
# Using docker-compose
docker-compose down

# Or using the helper script
chmod +x stop.sh
./stop.sh
```

## Configuration

Environment variables can be modified in `docker-compose.yml`:

| Variable | Default | Description |
|----------|---------|-------------|
| PLAYWRIGHT_MCP_HEADLESS | true | Run browser in headless mode |
| PLAYWRIGHT_MCP_BROWSER | chromium | Browser to use (chromium, firefox, webkit) |

## Manual Docker Command

If you prefer not to use docker-compose:

```bash
docker run -d --name playwright-mcp \
  -p 8931:8931 \
  -e PLAYWRIGHT_MCP_HEADLESS=true \
  -e PLAYWRIGHT_MCP_BROWSER=chromium \
  mcr.microsoft.com/playwright/mcp
```
