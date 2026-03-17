# Base image with Node.js
FROM node:20-alpine

# Working directory inside the container
WORKDIR /app

# Install MCP server globally
RUN npm install -g @softeria/ms-365-mcp-server

# Expose default HTTP port (can be overridden with MCP_PORT)
EXPOSE 8080

# =================================================================
#  Environment variables for configuration
# =================================================================

# --- PORT ---
# Port for MCP server (default 8080)
ENV MCP_PORT="8080"

# --- AUTH / OAuth ---
# Your Azure AD app client ID (for OAuth flows)
ENV MS365_MCP_CLIENT_ID=""
# Azure AD tenant ID (default "common")
ENV MS365_MCP_TENANT_ID="common"
# Client secret for confidential apps
ENV MS365_MCP_CLIENT_SECRET=""
# Own Microsoft OAuth token (BYOT mode)
ENV MS365_MCP_OAUTH_TOKEN=""

# --- MCP BEHAVIOR ---
# Run server in read-only mode
ENV READ_ONLY="false"
# Tool filtering using regex (e.g., "mail|calendar")
ENV ENABLED_TOOLS=""
# Output format: "json" or "toon" (experimental)
ENV MS365_MCP_OUTPUT_FORMAT=""
# Logging level: info, warn, debug, error
ENV LOG_LEVEL="info"
# Disable console output
ENV SILENT="false"
# Force organization/work mode
ENV MS365_MCP_ORG_MODE="false"
# Force additional work scopes
ENV MS365_MCP_FORCE_WORK_SCOPES="false"

# =================================================================
#  Create entrypoint script using heredoc
# =================================================================

RUN cat <<'EOF' > /entrypoint.sh
#!/bin/sh
set -e

echo "Starting ms-365-mcp-server..."

# If MCP_PORT is set → run in HTTP mode
if [ -n "$MCP_PORT" ]; then
  echo "Running in HTTP mode on port $MCP_PORT"
  exec ms-365-mcp-server --http "$MCP_PORT"
else
  echo "Running in default mode"
  exec ms-365-mcp-server
fi
EOF

# Fix potential CRLF line endings and make script executable
RUN sed -i 's/\r$//' /entrypoint.sh && chmod +x /entrypoint.sh

# Use entrypoint
ENTRYPOINT ["/entrypoint.sh"]
