<img src="assets/logo.png" alt="XCubes logo" width="96">

# XCubes MCP server

XCubes is a multidimensional spreadsheet for finance teams: budgets, forecasts, consolidation and management reporting in one model. This MCP server lets Claude and other AI assistants read, build and edit your XCubes models with your own permissions.

The server is **hosted by XCubes**: there is nothing to run yourself. XCubes is a closed-source service, so this repository holds the connection instructions, not the server's code.

**You need:** an XCubes account ([sign up](https://www.xcubes.net/register)). Most clients sign in with it, so no API key is needed.

```
https://xcubes-api.azurewebsites.net/api/mcp
```

## Install

### Claude Code

1. Run this command in a terminal:

   ```bash
   claude mcp add --transport http xcubes https://xcubes-api.azurewebsites.net/api/mcp
   ```

2. Start Claude Code, type `/mcp`, choose `xcubes` and sign in with your XCubes email and password.

The sign-in lasts 90 days.

#### With an API key

Use a key if you sign in to XCubes with Google or Microsoft and have no password, if you work where no browser is available, or to limit what Claude Code can reach.

1. In XCubes, open **Settings → API → API Keys** and click **Create API Key**. Copy the key: it is shown only once.
2. Run this command, replacing `<your-api-key>`:

   ```bash
   claude mcp add --transport http xcubes https://xcubes-api.azurewebsites.net/api/mcp --header "Authorization: Bearer <your-api-key>"
   ```

3. Run `claude mcp list` and check that `xcubes` is connected.

To share the setup with a team, copy this repository's [`.mcp.json`](.mcp.json) into your project: it reads the key from the `XCUBES_API_KEY` environment variable, so the key stays out of the file.

### Claude on the web and desktop

Add XCubes from the [Claude directory](https://claude.ai/directory/connectors/xcubes) and sign in with your XCubes account. No API key is needed.

### Other MCP clients

Clients that support remote servers with OAuth need only the server URL above. For clients set up with a configuration file, use an API key:

```json
{
  "mcpServers": {
    "xcubes": {
      "type": "http",
      "url": "https://xcubes-api.azurewebsites.net/api/mcp",
      "headers": {
        "Authorization": "Bearer <your-api-key>"
      }
    }
  }
}
```

The exact format varies by client.

## Try it

New accounts can start from a sample model:

- "List the XCubes samples and set one up for me."
- "Explain how revenue is calculated in this model."
- "Which lines explain the gap between budget and actual this quarter?"
- "What happens to operating profit if prices rise by 3%? Don't change the model."
- "Build a monthly P&L with Budget and Actual scenarios, then add a dashboard."

## What it can do

- **Model:** create and edit projects, dimensions, cubes, formulas and references between cubes.
- **Analyze:** variances, what-if, goal seek, sensitivity tables, Monte Carlo, and tracing where a number comes from.
- **Load data:** import files, and preview, run and revert links that fill cubes from other sources.
- **Report:** build dashboards with charts, scorecards, tables and rankings.
- **Control:** locks, period protection, check rows and cost allocation.

Your client shows the current tool list once connected. If tools are missing after an update, remove the connector and add it again.

## Permissions and data

- The assistant acts as you and can only reach what your XCubes account can reach.
- Some tools overwrite or delete data. Each tool is marked as read-only or destructive, so your client can ask before running it.
- When you create an API key, **Restrict this key** limits it to the tools and projects you choose. You can also set an expiry date and revoke the key at any time.
- Keep the key out of files you commit.
- Most tools use no AI model. XCubes' optional server-side agents can send model data to Claude, run by Anthropic, to write explanations and proposals for human review.

See [Security](https://www.xcubes.net/security) and the [Privacy policy](https://www.xcubes.net/privacy).

## Documentation and support

- [Manual](https://www.xcubes.net/docs)
- [Build your first model](https://www.xcubes.net/docs/guides/build-your-first-model/)
- [The manual as one text file, for AI assistants](https://www.xcubes.net/llms-full.txt)
- Questions: info@xcubes.net
- Security reports: security@xcubes.net

## License

The contents of this repository are under the [MIT License](LICENSE). The license does not cover the XCubes service or its source code, or the XCubes name and logo.
