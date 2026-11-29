# Installing the Liteo MCP server

Liteo is a hosted MCP server. There is nothing to clone, build or install, and no API key.

1. Add this entry to the MCP settings file (for Cline: `cline_mcp_settings.json`):

```json
{
  "mcpServers": {
    "liteo": {
      "type": "streamableHttp",
      "url": "https://app.liteo.io/api/mcp"
    }
  }
}
```

2. The first time a Liteo tool runs, a browser window opens. The user signs in with their Liteo account and approves the connection. Sign-in uses OAuth 2.1 with dynamic client registration, so no client ID or secret is needed.

3. Check the connection by calling `get_workspace`. It returns the workspace name and the user's role.

If the client cannot do OAuth for remote servers, use this bridge instead:

```json
{
  "mcpServers": {
    "liteo": {
      "command": "npx",
      "args": ["-y", "mcp-remote@0.1.49", "https://app.liteo.io/api/mcp", "--transport", "http-only"]
    }
  }
}
```

The user needs a Liteo account (free 14-day trial at https://app.liteo.io). The assistant can only see and change what the user's role and the connection's permissions in Liteo allow.
