# Liteo for Hermes Agent

The same Liteo skill and MCP server as the main package, with one difference: Hermes connects through [`mcp-remote`](https://www.npmjs.com/package/mcp-remote) (pinned to 0.1.49, run with `npx`), which opens the Liteo sign-in in your browser the first time a tool runs. Node.js 20.18.1 or newer and npm are required.

Install: `hermes plugins install liteo` (from the catalog), or `hermes plugins install DjabBkk/liteo-plugin --no-enable` and point it at the `hermes/` folder, then `hermes plugins enable liteo`.

## What to know before installing

- Every tool call goes to `https://app.liteo.io/api/mcp`. No other network calls, no telemetry.
- `mcp-remote` stores the Liteo sign-in token on your machine (in `~/.mcp-auth`) so you stay signed in.
- The server is marked untrusted, so Hermes asks before each tool call and refuses them in unattended runs.
- What the assistant can read and change follows your role and the connection's permissions in Liteo. Quotes and invoices stay drafts; sending them happens in Liteo.

The skill in `hermes/skills/liteo` is a copy of `skills/liteo`; keep them in sync.
