# Claude Desktop: same gateway, one config entry

Add `claude-desktop/claude_desktop_config.example.json` (with your gateway URL) under `mcpServers` in your Claude Desktop config. The file location depends on your build (standard builds use `~/Library/Application Support/Claude/`; some managed/gateway builds read their own folder, check its logs). Fully quit and reopen, then enable the connector under + > Connectors.

Prompts to try:
1. `Use the DeepWiki tools to list the documentation topics for modelcontextprotocol/python-sdk.`
2. `Ask DeepWiki: what transports does modelcontextprotocol/python-sdk support?`
3. `Using DeepWiki, compare how modelcontextprotocol/python-sdk and modelcontextprotocol/typescript-sdk handle streamable HTTP.`

Then open the Anypoint Message Log and Cost Management (MCP Servers tab) to see the calls and token counts.
