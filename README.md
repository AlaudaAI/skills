# Alauda Agent Skills

[Agent Skills](https://agentskills.io) from [Alauda](https://www.alauda.ai/?utm_source=github&utm_medium=readme&utm_campaign=skills) for US homeowners weighing whether and how to borrow against their home.

Each skill lives in its own folder with a `SKILL.md` and works with any assistant that reads Agent Skills (Claude, Claude Code, Codex, Cursor, Gemini and others).

## Skills

The first skill is on its way; this list will grow as skills are added.

## The server the skills use

Skills in this repository take their figures from the Alauda Home Equity MCP server:

```
https://mcp.alauda.ai/mcp
```

It is a remote server (Streamable HTTP) with seven read-only tools for equity estimates, product comparisons, advertised rates and lenders, cost projections and plain-language explanations. No account or install is needed, and it never asks for a Social Security number or a street address.

More for AI agents: <https://www.alauda.ai/for-ai-agents?utm_source=github&utm_medium=readme&utm_campaign=skills>

## Contributing

Open a pull request with one folder per skill. A skill here must:

- take every number from tool results, never compute or hard-code rates;
- never ask for a Social Security number or a street address;
- keep `name` lowercase with hyphens and identical to the folder name, a `description` of at most 1024 characters, and `SKILL.md` under 500 lines.

## License

MIT
