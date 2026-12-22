# mc

Plugins for Claude and Gemini CLI from [Merge Combinator](https://mergecombinator.com), a venture studio for national security.

```
/plugin marketplace add m4ndolore/mc                                 # Claude Code
gemini extensions install https://github.com/m4ndolore/mc            # Gemini CLI
```

## Plugins

| Plugin | What it does | Status |
|---|---|---|
| [Build What Matters](plugins/mc-capture/README.md) (`mc-defense-funding`) | Compare your product with public work from Merge Combinator builders, trace funding and test what sets it apart. Find opportunities, partners and a practical next experiment. | 0.5.0 |

Install one with `/plugin install <plugin>@mc`.

`mc-defense-funding` lives in `plugins/mc-capture`, its name before the 0.4.0 rename. The Claude directory submission is tied to that folder and cannot be pointed at a new one, so keep the folder name. The plugin name, install ID and dist files stay `mc-defense-funding`.

## Repository layout

```
.claude-plugin/
  marketplace.json       lists every plugin in this repo
plugins/
  <plugin>/
    .claude-plugin/
      plugin.json        manifest (name, version, icon, URLs)
      icon.svg
    .mcp.json            MCP servers the plugin connects
    gemini-extension.json
                         the same servers for Gemini CLI
    skills/<skill>/
      SKILL.md           instructions Claude follows
      references/        detail the skill loads when it needs it
    README.md
    PRIVACY.md
    TERMS.md
server.json              MCP Registry entry for the opportunities server
tests/                   structure checks for every plugin
```

## Adding a plugin

1. Create `plugins/<name>/` with the layout above. Use the `mc-` prefix: plugin names are shared across the Claude plugin directory.
2. Add it to `.claude-plugin/marketplace.json` and to the table above.
3. Give it its own `PRIVACY.md` that says exactly what it sends and stores, and a `TERMS.md`. Set `privacyPolicyUrl`, `termsOfServiceUrl` and `documentationUrl` in `plugin.json`.
4. Run the checks below.

## Development

```
python3 -m unittest discover tests     # manifest and skill structure
claude plugin validate .               # marketplace and plugin manifests
./build.sh                             # checks, then dist/ upload files
```

## Releasing

1. Bump `version` in `plugin.json`, `gemini-extension.json` and `server.json`. The tests fail if they differ.
2. Run `./build.sh`.
3. Tag `v<version>` and create a GitHub release with `dist/gemini/<plugin>.tar.gz` as its only asset. Gemini CLI installs and updates from the latest release, and the [extension gallery](https://geminicli.com/extensions/) indexes it through the `gemini-cli-extension` repository topic.
4. Publish the MCP Registry entry: `mcp-publisher login github`, then `mcp-publisher publish`.
5. Resubmit the plugin in the Claude directory (claude.ai/directory/manage) if its listing should change.

The opportunities service and MCP server live in Merge Combinator's site repository (`cloudflare/opportunities-api`).
