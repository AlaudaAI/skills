# Alauda Agent Skills

[Agent Skills](https://agentskills.io) from [Alauda](https://www.alauda.ai/?utm_source=github&utm_medium=listing&utm_campaign=skills) for US homeowners weighing whether and how to borrow against their home.

Each skill lives in its own folder with a `SKILL.md` and works with any assistant that reads Agent Skills (Claude, Claude Code, Codex, Cursor, Gemini and others).

## Skills

| Skill | What it does |
|---|---|
| [heloc-borrowing-power](skills/heloc-borrowing-power) | How much a homeowner could borrow against their home: equity, room under 80/85/90% combined loan-to-value limits, and a check against lenders' published limits |

Install all of them with `npx skills add AlaudaAI/skills`.

## Use it in Gemini

**Gemini app.** A skill there can't reach our server by itself, so add both parts:

1. Connect the tools. At [gemini.google.com](https://gemini.google.com), open Settings, then Connected Apps (it may be under Personal Intelligence). Under Custom apps, add `https://mcp.alauda.ai/mcp`, select Next, and sign in to Alauda when asked. Google allows this only for adults in the US with a personal Google account, in English, with History on.
2. Add the skill. Download `heloc-borrowing-power.zip` from the [latest release](https://github.com/AlaudaAI/skills/releases/latest). In Gemini, open Customize, then Skills, then Create, then Upload, and pick the zip.

Then ask with `/` and the skill's name, or `@` and the app's name.

**Gemini in Chrome.** At `chrome://skills`, select Create, then Upload file, and pick the same zip. The skill gives instructions only; the figures still need the tools.

**Gemini CLI.** One command installs the skills and the server together:

```
gemini extensions install https://github.com/AlaudaAI/skills
```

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

### Releasing

Set the same version in `gemini-extension.json` and the changed skill's `metadata.version`, merge, then push a tag such as `v0.1.1`. The release workflow builds the zips with `scripts/package.sh`.

## License

MIT
