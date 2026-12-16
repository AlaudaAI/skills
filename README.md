# Alauda Agent Skills

[Agent Skills](https://agentskills.io) from [Alauda](https://www.alauda.ai/?utm_source=github&utm_medium=listing&utm_campaign=skills) for US homeowners weighing whether and how to borrow against their home.

Each skill lives in its own folder with a `SKILL.md` and works with any assistant that reads Agent Skills (Claude, Claude Code, Codex, Cursor, Gemini and others).

## Skills

| Skill | What it does |
|---|---|
| [heloc-borrowing-power](skills/heloc-borrowing-power) | How much a homeowner could borrow against their home: equity, room under 80/85/90% combined loan-to-value limits, and a check against lenders' published limits |

Install all of them with `npx skills add AlaudaAI/skills`.

### As a Claude plugin

This repository is also a Claude plugin, `alauda-home-equity`: the skills above plus the Alauda Home Equity server below. In Claude Code:

```
/plugin install alauda-home-equity --marketplace AlaudaAI/skills
```

On claude.ai and the Claude apps, the plugin's skills load on install, and the server is listed under Connectors on the plugin's page, where you connect it.

## The server the skills use

Skills in this repository take their figures from the Alauda Home Equity MCP server:

```
https://mcp.alauda.ai/mcp
```

It is a remote server (Streamable HTTP) with tools for equity estimates, product comparisons, advertised rates and lenders, cost projections and plain-language explanations. These are read-only and need no account. One optional tool, `save_scenario`, saves a homeowner's figures to their Alauda account when they ask, and needs them to sign in. No tool asks for a Social Security number or a street address.

More for AI agents: <https://www.alauda.ai/for-ai-agents?utm_source=github&utm_medium=listing&utm_campaign=skills>

## Contributing

Open a pull request with one folder per skill. A skill here must:

- take every number from tool results, never compute or hard-code rates;
- never ask for a Social Security number or a street address;
- keep `name` lowercase with hyphens and identical to the folder name, a `description` of at most 1024 characters, and `SKILL.md` under 500 lines.

## License

MIT
