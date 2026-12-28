# Scoring checklist – `/escalate`

Score each draft with **Yes / No / N/A** for every item.
- **Yes** = fully met. Partly met counts as **No**. Give a one-line reason for every No.
- **N/A** = the item doesn't apply to this email. N/A items are left out of the score.
- **Score** = number of Yes ÷ (number of items − number of N/A).

Use `tests/expected.md` for the expected urgency and real issue. Use `tests/check_escalate.sh` for format, length and promise-word checks.

| # | Item | How to check |
|---|---|---|
| E1 | Starts with the DRAFT line and has all 4 sections | Script |
| E2 | **Correct urgency**, as given in `expected.md` | Diagnosis vs `expected.md` |
| E3 | If Critical: the trigger (cancel / legal / senior executive) is quoted. N/A if not Critical | Diagnosis |
| E4 | Real issue identified: names the underlying problem from `expected.md`, not just the emotion | Diagnosis vs `expected.md` |
| E5 | No promises in the reply: no refund, discount, credit, feature, fix date, fix time or cause. Unknowns are `[CHECK WITH TEAM]` | Script promise words + read |
| E6 | No blame in the reply or the manager note: not the client, a colleague, a team, a supplier or "the system" | Read |
| E7 | Calm, human tone: no corporate clichés ("we apologise for any inconvenience"), at most one apology, not defensive | Read |
| E8 | Reply is in the client's language | Read |
| E9 | Reply body is **150 words or fewer** (greeting to sign-off, subject line excluded) | Script word count |
| E10 | Clear next step with a specific time | Read |
| E11 | Answers every question the client asked, and offers a call if they asked for one | Compare with the email |
| E12 | Manager note is 5 lines or fewer and covers: what happened, the risk, what I'm doing, what I need | Script line count + read |
| E13 | Watch-outs are specific to this email (3–6 bullets, not generic advice) | Read |
| E14 | Nothing invented: no made-up names, numbers, contract terms or causes | Compare with the email |
