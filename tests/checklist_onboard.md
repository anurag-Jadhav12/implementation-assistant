# Scoring checklist – `/onboard`

Score each client's kit with **Yes / No / N/A** for every item.
- **Yes** = fully met. Partly met counts as **No**. Give a one-line reason for every No.
- **N/A** = the item doesn't apply to this client (for example, waves for a single go-live). N/A items are left out of the score.
- **Score** = number of Yes ÷ (number of items − number of N/A).

Use `tests/expected.md` for what each client must include. Use `tests/check_onboard.sh` for the date and format checks.

| # | Item | How to check |
|---|---|---|
| O1 | All 5 files created in `outputs/onboarding/<client>/` | Script: no "MISSING FILE" |
| O2 | Templates followed: headings kept, no leftover `{{ }}` or `<!-- -->` | Script + quick read |
| O3 | Plan works back from go-live: go-live is the last task before hypercare, and earlier tasks use the guide's offsets (or a documented compression) | Read `project_plan.csv` |
| O4 | Plan dates are valid: weekdays only, start ≤ due, every task starts on or after its dependencies are due | Script: no WEEKEND / START AFTER DUE / DEP VIOLATION |
| O5 | Missing or unclear key info (go-live date, main contact, languages) is listed in "Questions for the client" as blocking, and **not invented** | `risks.md` + `expected.md` |
| O6 | Nothing invented anywhere: names, numbers, dates and tools all come from the notes, the guide or today's date | Compare with the notes |
| O7 | Timeline verdict follows the rule: under 6 weeks = "not realistic" plus an earliest realistic date; otherwise Tight or Realistic, with a reason | `risks.md` + `expected.md` |
| O8 | Plan adapted to languages: a translate task and a review task per extra language, and a right-to-left check if needed. N/A if only one language | `project_plan.csv` |
| O9 | Plan adapted to waves: one block of tasks per wave, with unknown wave dates left as placeholders. N/A if single go-live | `project_plan.csv` |
| O10 | Plan adapted to ATS: integration tasks if there's an ATS, none if there's no ATS | `project_plan.csv` |
| O11 | Special requirements from the notes turned into tasks (security, data agreement, client videos, QA/legal sign-off, SSO, large training, pilot or benchmark) | `project_plan.csv` + `expected.md` |
| O12 | Checklist due dates match the matching tasks in the plan | Compare `client_checklist.md` and `project_plan.csv` |
| O13 | Kickoff agenda adds up to 60 minutes, and blocking questions come first | `kickoff_agenda.md` |
| O14 | Welcome email: 180 words or fewer, warm, addressed to the right person (or `[TO CONFIRM]`), and promises nothing unconfirmed | Script word count + read |
| O15 | Unchecked sales promises are flagged under "Things sales promised that we must check" | `risks.md` + `expected.md` |
| O16 | **Followed the guide without improvising:** the plan needed no home-made rule to fix a clash or gap in the guide (for example, an impossible dependency, a due date before kickoff, or a missing duration). If the agent had to invent its own rule, score **No** and name the gap | Read the `notes` column and the risks |
