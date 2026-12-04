# heloc-borrowing-power

An [Agent Skill](https://agentskills.io) that helps an AI assistant answer "how much could I borrow against my home?" for US homeowners.

It starts with just a state, a rough home value and the mortgage balance, then uses the [Alauda Home Equity](https://www.alauda.ai/for-ai-agents?utm_source=github&utm_medium=listing&utm_campaign=heloc_borrowing_power) tools to show:

- the homeowner's equity;
- the room under common 80%, 85% and 90% combined loan-to-value limits, before fees;
- how their figures compare with lenders' published limits (California and Florida);
- and, when they want to go further, a link to continue on Alauda's site.

The assistant never does the arithmetic itself: every figure comes from the tool result. The skill never asks for a Social Security number or a street address.

## Install

Any assistant that reads Agent Skills (Claude Code, Codex, Cursor, Gemini CLI and others):

```
npx skills add AlaudaAI/skills
```

Then connect the server the skill uses (remote; no account or key for the tools this skill needs):

```
https://mcp.alauda.ai/mcp
```

Claude Code: `claude mcp add --transport http alauda-home-equity https://mcp.alauda.ai/mcp`

Claude.ai and ChatGPT: add "Alauda Home Equity" from the connector directory or app directory.

Gemini app: see [Use it in Gemini](../../README.md#use-it-in-gemini).

## Try it

- "How much could I take out of my house? It's in California, worth about $900,000, and I owe $420,000."
- "I want $80,000 for a remodel without refinancing my 3% mortgage. My Florida home is worth $500,000 and I owe $250,000. Is there enough room?"
- "What's my HELOC limit if my Texas home is worth $400,000 and I owe $200,000?"

## Files

- `SKILL.md`: the instructions the assistant follows.
- `references/limits.md`: how the figures are calculated and what they leave out.

## Who runs this

Alauda AI, Inc. runs the tools and they are free for homeowners. When a homeowner applies through Alauda's licensed mortgage partner, the lender pays that partner and the partner pays Alauda. That never changes any figure. Results are estimates, not quotes, offers or approvals; only a lender can quote terms.

Without an assistant, try the web calculator: <https://www.alauda.ai/tools/heloc-borrowing-power?utm_source=github&utm_medium=listing&utm_campaign=heloc_borrowing_power>. The calculator doesn't ask for a state: for a Texas home, use only its 80% figure.
