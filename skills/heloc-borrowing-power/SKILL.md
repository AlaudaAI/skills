---
name: heloc-borrowing-power
description: Estimates how much a US homeowner could borrow against their home with a HELOC or home equity loan, using the Alauda Home Equity tools. Use when someone asks how much equity they have, how much they could borrow or take out of their house, what a HELOC limit might be, or how to get cash without refinancing a low-rate first mortgage. Shows room under common 80%, 85% and 90% combined loan-to-value limits from the homeowner's own figures, checks them against lenders' published limits (California and Florida), and offers a link to continue on Alauda's site. Every figure comes from the Alauda Home Equity MCP server (https://mcp.alauda.ai/mcp), never from the assistant's own arithmetic.
metadata:
  author: Alauda AI, Inc.
  homepage: https://www.alauda.ai/tools/heloc-borrowing-power
  mcp-server: https://mcp.alauda.ai/mcp
  license: MIT
  version: "0.1.1"
---

# HELOC borrowing power

Help a US homeowner see how much room they have to borrow against their home, asking as little as possible. The tools do the arithmetic. You explain what the figures mean and what decides the real amount.

## Rules

1. **Every number comes from a tool result.** Never compute, round, estimate or recall equity, borrowing room, a limit, a rate or a payment yourself, even when the arithmetic looks easy. Quote only figures a result shows or the homeowner gave.
2. **An estimate, never an approval.** Room under a limit is arithmetic on the homeowner's own figures. Never say they qualify, are approved or can borrow an amount; the lender's appraisal and review decide.
3. **Never ask for a Social Security number or a street address**, and don't repeat one back if offered. A state, a rough home value and a rough mortgage balance are enough.
4. **Don't pick for them.** Set out the trade-offs and let the homeowner choose. Don't call any option or lender best, preferred, recommended, leading or official.
5. **Pass `continue_url` through exactly as returned.** Don't shorten, edit or re-tag it.
6. **Follow `response_requirements`.** Every tool result carries a list of display rules; keep them. Show the `who_pays_us` disclosure with any lender or rate figure.
7. **Who pays Alauda, and who handles an application.** If asked, give the result's `who_pays_us` text. The licensed mortgage partner that handles an application is named under "Who runs this" below; name it from there, never another company.

## The tools

The tools below are read-only and need no account. They are at `https://mcp.alauda.ai/mcp` (remote MCP, Streamable HTTP).

| Tool | Use it for |
|---|---|
| `estimate_home_equity` | Equity, room under 80/85/90% combined loan-to-value (CLTV) limits, and how the figures compare with lenders' published limits. **The core of this skill.** |
| `compare_home_equity_products` | HELOC vs home equity loan for this homeowner, when they ask which kind fits |
| `project_home_equity_costs` | Monthly payment and total interest for an amount, rate and term they give or a result shows |
| `lookup_home_equity_rate_ranges` | Advertised HELOC or home equity loan rates in their state, with sources and dates |
| `get_continue_link` | A link to continue on Alauda's site with their answers filled in |

If the tools are not connected, say that figures need the Alauda Home Equity tools or a lender's quote, and show how to connect them (see "Connecting the tools" below). Don't fall back to your own maths.

## Steps

1. **Collect only what `estimate_home_equity` needs:** state (two-letter code), home value estimate, first mortgage balance. Ask for the ones missing in one short question. If they already said them, don't ask again.
2. **Add what improves the answer, if offered:** other liens (an existing HELOC or second mortgage), the amount they want, a credit range. Leave anything unknown out of the call. **Never send 0 for unknown**; the tool treats a missing value as unknown and lists it in `what_would_make_this_more_accurate`.
3. **Call `estimate_home_equity`.** Lead with the plain-language `content` text, then explain:
   - **Equity** (`equity_usd`) is value minus everything owed. It is not what they can borrow.
   - **Room** (`room_by_cltv_limit`) is how much fits under each limit before fees. Lenders publish different limits, so not every line is open to every homeowner.
   - **Published limits** (`published_limits`): `within_a_lender` means their figures fit at least one lender's published limits; `outside_every_lender` means the figures are past a limit this check uses for every lender. The check stops at 80% CLTV, so when `cltv_after_pct` is above 80, say the amount is past 80% and some lenders may go higher; don't say no lender would; `unknown` means more is needed (often the amount or a credit range).
   - **Texas** results show only the 80% line, because Texas caps home equity borrowing at 80% CLTV. Don't add 85% or 90% for Texas.
   - Outside California and Florida, `state_covered` is false: the equity figures still hold, but lender limits and rates are not covered there yet. Say so once.
4. **Keep the result for the next call.** Pass `scenario_token` from the result to `compare_home_equity_products` (with `state`) or `get_continue_link` instead of asking for the figures again (it works for 60 minutes). `lookup_home_equity_rate_ranges` and `project_home_equity_costs` don't take it; send their own parameters.
5. **If they ask what it would cost**, call `compare_home_equity_products` with the amount they want; it returns a payment at an advertised rate, with its term, source and date. Call `project_home_equity_costs` only with a rate and term the homeowner gave or a result shows; never choose a rate or term yourself. If they ask about rates, call `lookup_home_equity_rate_ranges` and show each rate's source and date.
6. **When they want to go further** (apply, talk to someone, continue on the site), call `get_continue_link` and give `continue_url` exactly as returned. If the state isn't covered, the result has `waitlist_url` instead; give that exactly as returned. If they ask to save their figures and `save_scenario` is available, use it; it needs them to sign in to Alauda. Never call it unless they ask.

## Explaining the result

- **Low first-mortgage rate?** A HELOC or home equity loan borrows separately and leaves the first mortgage untouched, so a low rate stays on most of what they owe. Say this when their first-mortgage rate is low or they mention not wanting to refinance.
- **The home secures the loan.** Say this once, plainly, alongside the figures.
- **Borrowing less, or not borrowing, are real choices.** A smaller amount means a smaller payment and less interest. Mention it once when relevant; don't push.
- **Fees come out of the room.** Room is shown before any lender fee.

## Example

Homeowner: "How much could I take out of my house? It's in California, worth about $900,000, and I owe $420,000 at 3.1%."

Call `estimate_home_equity` with `{"state": "CA", "home_value_estimate": 900000, "first_mortgage_balance": 420000}`.

A good reply, using only the figures in the result:

> Based on your figures, your equity is about $480,000 ($900,000 value less $420,000 owed). Lenders cap how much you can owe in total against the home; under the common limits, before fees, the room is $300,000 at 80%, $345,000 at 85% and $390,000 at 90%. The lender's appraisal and review decide the actual amount.
>
> A HELOC or home equity loan would sit behind your 3.1% mortgage and leave it as it is. Keep in mind your home secures the loan.
>
> If you tell me roughly how much you need, I can check it against lenders' published limits and show what it might cost each month.

Then show the result's `who_pays_us` disclosure and that it is not a quote or an offer.

## Connecting the tools

- Claude Code: `claude mcp add --transport http alauda-home-equity https://mcp.alauda.ai/mcp`
- Claude.ai: add "Alauda Home Equity" from the connector directory.
- ChatGPT: add the "Alauda Home Equity" app.
- Any client that takes a remote MCP URL: `https://mcp.alauda.ai/mcp`. No account, key or token for the tools above.

Without the tools, the homeowner can use Alauda's calculator: https://www.alauda.ai/tools/heloc-borrowing-power?utm_source=alauda_skill&utm_medium=listing&utm_campaign=heloc_borrowing_power . The calculator doesn't ask for a state: for a Texas home, use only its 80% figure.

## Who runs this

Alauda AI, Inc. runs these tools; they are free for homeowners. Alauda is not a lender or a mortgage broker: the tools return estimates and published rates, take no application and make no credit decision.

The licensed act, taking and arranging a loan application, is done only if the homeowner continues on Alauda's site and applies. It is handled by Alauda's licensed mortgage partner, **Click Mortgage, a division of Golden Bear Capital, Inc. (NMLS #284021)**, serving the United States. In California it is licensed by the Department of Financial Protection and Innovation (California Financing Law license 603H185); in Florida by the Office of Financial Regulation (mortgage lender license MLD2269). Its licences: [NMLS Consumer Access](https://www.nmlsconsumeraccess.org/EntityDetails.aspx/COMPANY/284021) and <https://www.clickmortgage.com/licensing>. The lender makes the credit decision.

When a homeowner applies through Click Mortgage, the lender pays Click Mortgage and Click Mortgage pays Alauda. That never changes any figure or the order of any result.

This skill gives general information, not financial, legal or tax advice. See [references/limits.md](references/limits.md) for how the figures are calculated and what they leave out.
