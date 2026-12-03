# How the borrowing-power figures work

Background for explaining a result. Never use this file to compute a figure yourself: the numbers always come from `estimate_home_equity`.

## What the tool calculates

- **Owed** = first mortgage balance + other liens (an existing HELOC or second mortgage). Other liens left out are not counted, and the result says so in `assumptions`.
- **Equity** = home value estimate − owed. It can be negative.
- **Room under a limit** = home value estimate × the limit − owed, never below $0, rounded to whole dollars, before any lender fee.
- **Limits shown**: 80%, 85% and 90% combined loan-to-value (CLTV). These are limits lenders commonly publish, not any one lender's terms. Texas results show 80% only.
- **CLTV after** (`cltv_after_pct`, only when an amount is given) = (owed + amount wanted) ÷ home value estimate.
- **Published limits** (`published_limits`) checks the figures against an 80% CLTV limit and the credit minimums and line sizes in Alauda's lender catalog (California and Florida). Some lenders publish CLTV limits above 80%; the check doesn't count those. It is a check of the figures, never an approval.

## What it leaves out

- The lender's appraisal. The homeowner's own value estimate may be higher or lower.
- Income, debts and credit history. The lender reviews these.
- Fees. Room is shown before fees, and some lenders take fees from the proceeds.
- Rates and payments. Use `lookup_home_equity_rate_ranges` and `project_home_equity_costs`.

## Same idea as Alauda's web calculator

The calculator at https://www.alauda.ai/tools/heloc-borrowing-power?utm_source=alauda_skill&utm_medium=listing&utm_campaign=heloc_borrowing_power uses the same three limits and the same formula. Small differences: the calculator doesn't ask for a state (so it has no Texas cap), and it shows cents where the tool rounds to dollars. The tool also adds the published-limits check and CLTV after the amount wanted.
