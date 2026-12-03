# Gotcha: Agentforce can't register an MCP tool whose input uses `anyOf`

**Symptom:** Commit Version fails with `MCP tool ... does not define a usable input schema`.

**Cause:** DeepWiki's `ask_wiki_question` declares `repoName` as `anyOf: [string, array]`. Salesforce can't map a union type to an action input. Run `scripts/tools-list.sh` and look at that property.

**Fix:** register tools whose inputs are flat types. DeepWiki's `read_wiki_structure` and `read_wiki_contents` take a plain string `repoName` and register fine. The same `ask_wiki_question` tool works from Claude Desktop, which accepts the union.

**General rule:** if you control the MCP server, publish flat input schemas (string/number/boolean/enum) for tools Agentforce will call.
