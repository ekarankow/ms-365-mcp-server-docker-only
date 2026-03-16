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
#  Run command
# =================================================================
# Start server in Streamable HTTP mode using MCP_PORT
#CMD ["sh", "-c", "ms-365-mcp-server --http $MCP_PORT"]

# Start server in Streamable HTTP mode if MCP_PORT is set
CMD ["sh", "-c", "if [ -z \"$MCP_PORT\" ]; then ms-365-mcp-server; else ms-365-mcp-server --http $MCP_PORT; fi"]