# Agentforce: register the gateway-fronted MCP server

1. Deploy the Named Credential (`salesforce/`), pointing at your gateway route.
2. Setup > Agentforce Registry > Registered MCP Servers: add the server using that Named Credential. Select only tools with flat schemas (`read_wiki_structure`, `read_wiki_contents`). Status should be Active / Connected.
3. Assign the generated permission set (for DeepWiki: `DeepWikiOmniGateway_Perm_Set`) to the agent's running user.
4. MCP actions appear only in the new Agentforce Builder (Agent Script). Add the action to a subagent, Commit Version, Activate.
5. Live Test: ask "What documentation topics exist for modelcontextprotocol/python-sdk?" and open the Trace: you'll see `MCP RPC initialize`, `notifications/initialized` and the tool call.
6. Confirm the same requests in the Anypoint Message Log for your gateway.
