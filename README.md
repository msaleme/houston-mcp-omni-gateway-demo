# One gateway, three clients: MCP through MuleSoft Omni Gateway

Companion code for the **Houston MuleSoft Agent Fabric & MCP Workshop** (2 Dec 2026).
Session page: https://meetups.mulesoft.com/e/m8kypz/

A public MCP server (DeepWiki) is exposed through a MuleSoft Omni Gateway route and called from:
- **Agentforce** (registered in the Agentforce Registry), and
- **Claude Desktop** (one `mcp-remote` config entry).

Cost Management in Anypoint then shows every call with token counts.

## Quickstart
1. Put an MCP server behind your gateway (a route that forwards streamable HTTP). Copy `.env.example` to `.env` and set `GATEWAY_URL`.
2. Check it: `./scripts/tools-list.sh`
3. Claude Desktop: [docs/claude-desktop.md](docs/claude-desktop.md)
4. Agentforce: edit the endpoint in `salesforce/force-app/main/default/namedCredentials/DeepWiki_Gateway.namedCredential-meta.xml`, then run `SF_TARGET_ORG=<alias> salesforce/deploy.sh` (dry run) and add `deploy` for the real thing. Follow [docs/agentforce.md](docs/agentforce.md).

## Read this first
[docs/anyof-gotcha.md](docs/anyof-gotcha.md): why Agentforce rejects `ask_wiki_question` and what to use instead.

## Notes
- DeepWiki is a third-party public service used here for demonstration; this is not a production-readiness claim.
- The Named Credential uses no authentication because the demo route is public. Add auth policies on the gateway for anything real.
- No secrets live in this repo. `.env` is gitignored.

## License
MIT
