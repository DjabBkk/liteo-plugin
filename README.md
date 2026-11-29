# Liteo plugin

Connect your AI assistant to [Liteo](https://liteo.io), the CRM for businesses that sell, install and service equipment. Find and update contacts, businesses, deals, tasks and notes, draft quotes and invoices, and track installed equipment and service visits.

This repo bundles Liteo's hosted MCP server (`https://app.liteo.io/api/mcp`) with a skill that teaches the assistant how to use it. You sign in with your Liteo account the first time a tool runs. There is no API key to copy.

## Install

| Client | How |
|---|---|
| Cursor | Install **Liteo** from the Cursor Marketplace, or add this repo as a plugin |
| Claude Code | `/plugin marketplace add DjabBkk/liteo-plugin`, then `/plugin install liteo` |
| Gemini CLI | `gemini extensions install https://github.com/DjabBkk/liteo-plugin` |
| Antigravity | `agy plugin install https://github.com/DjabBkk/liteo-plugin` |
| Kiro | Powers → Add Custom Power → Import power from GitHub → this repo |
| Hermes Agent | `hermes plugins install liteo` once it is in the catalog; see `hermes/README.md` |
| Any skills-aware agent | `npx skills add DjabBkk/liteo-plugin` |
| Claude, ChatGPT and others | Add `https://app.liteo.io/api/mcp` as a custom connector. See the [setup guide](https://liteo.io/docs/integrations/connect-your-ai-over-mcp) |

## What's inside

| File | Used by |
|---|---|
| `skills/liteo/SKILL.md` | Every client |
| `plugin.json`, `mcp.json` | Agent Plugins v1: Kiro, Hermes, Cursor |
| `.cursor-plugin/plugin.json` | Cursor |
| `.claude-plugin/plugin.json`, `.mcp.json` | Claude Code and the Claude plugin directory |
| `gemini-extension.json`, `GEMINI.md` | Gemini CLI |
| `.antigravity-plugin/plugin.json`, `mcp_config.json` | Antigravity |
| `openai/` | The ChatGPT plugin directory package (`openai/build.sh`) |
| `hermes/` | Hermes Agent package (signs in through a pinned `mcp-remote` bridge) |

## Privacy and support

The plugin talks only to `app.liteo.io`. What the assistant can read and change follows your role and the connection's permissions in Liteo. Privacy policy: https://liteo.io/privacy. Support: https://liteo.io/support.

## Licence

MIT
