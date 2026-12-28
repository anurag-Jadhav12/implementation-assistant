# Risks and open questions – Harbourlight Hospitality

**Prepared on:** 2026-12-21 · **Target go-live:** requested 2027-01-11 ("want to go live 11 JANUARY!!!", year not stated; read as 2027 because they "want to start hiring right after new year") – NOT REALISTIC, to confirm at kickoff

## Timeline check
- **Weeks between today and go-live:** 3 weeks (2026-12-21 → 2027-01-11). TalentBridge is closed 24 December – 1 January, so only 7 working days remain before that date, and the earliest kickoff (2027-01-06) leaves 3 working days before it.
- **Standard implementation:** 6–10 weeks (this scope sits at the upper end: unknown number of languages across "europe + some in the middle east?", a possible ATS integration with an unknown ATS, "around 40 hotels or maybe more", and the year-end closure)
- **Verdict:** NOT REALISTIC
- **This timeline is not realistic.** The standard plan needs the kickoff 9 weeks before go-live; for 2027-01-11 that would have been 2026-11-09. **Earliest realistic go-live: 2027-03-10** (kickoff 2027-01-06 + 9 weeks, the full standard plan with nothing compressed). Today + 8 weeks (2027-02-15) is not enough because of the closure and the heavy scope. The date may move later again if there are several languages, a right-to-left language, a full ATS integration or a rollout in waves.
- **How the plan is built:** because the requested date cannot be met and is not confirmed, `project_plan.csv` uses `G` (go-live) as a placeholder with `G-8w` style dates. Every task that would already be in the past for a 2027-01-11 go-live is marked `UNREALISTIC – see risks.md`, with the date it would have needed. If G is set to 2027-03-10, every G-relative date becomes a weekday after the kickoff and no task is compressed.

## Top risks
| # | Risk | Evidence from the notes | Severity | How we reduce it | Owner |
|---|---|---|---|---|---|
| R1 | Requested go-live is 3 weeks away, over the year-end closure, and sales told the client it was fine | "want to go live 11 JANUARY!!! … I said should be ok" | High | Do not confirm 11 January anywhere. At kickoff, show the plan and agree a realistic date (earliest 2027-03-10). Sales to help reset the expectation before kickoff. | Both |
| R2 | Client expectation and relationship: they need to hire for the season and expect to start in early January | "they want to start hiring right after new year", "they need to hire for summer season" | High | Raise the date openly and early, explain why, and agree together what can realistically be ready for the season. | TalentBridge |
| R3 | No confirmed main contact and no email address, so we cannot send the welcome email or book the kickoff | "I think Mark? or Marco. his email is somewhere in the thread, will forward" | High | Sam to forward the email thread now; confirm name, role and email before anything is sent. | TalentBridge |
| R4 | Languages unknown, and possibly a right-to-left language if Middle East countries are in scope | "languages: 'the usual ones' – didn't ask which"; "in europe + some in the middle east?" | High | Confirm the list of languages, the base language and any right-to-left language at kickoff; add one translation and one review task per language. | Client |
| R5 | ATS unknown and integration need unclear; an integration adds about 3 weeks of work and needs a client technical contact | "ATS: they have one but not sure which. maybe they'll want integration" | Medium | Confirm the ATS and whether integration is wanted before planning; remove T10–T12 if not. | Client |
| R6 | Assessment scope unclear and based on a demo, not a defined list | "something like what we showed in the demo. personality + english test?" | Medium | Check with Sam exactly what was demoed; agree assessments per role (reception, housekeeping, F&B, kitchen) at kickoff. | Both |
| R7 | Scale unknown: number of hotels, countries and hiring volume affect user setup, training format and data requirements | "'around 40 hotels' or maybe more"; "volume: 'a lot', they didn't give a number" | Medium | Ask for hotels and countries in scope, volume per role and number of recruiters; ask whether a security review or data agreement is needed. | Client |

## Questions for the client
| # | Question | Why it matters | Blocks the plan? |
|---|---|---|---|
| Q1 | What go-live date can we agree? The requested 11 January (2027) is not achievable; the earliest realistic date is 2027-03-10. Would a later date or a phased start work for the summer hiring? | Every date in the plan counts back from go-live | Yes |
| Q2 | Who is the main contact: full name (Mark or Marco?), role and email address? Is this person the decision-maker? | We cannot send anything, book the kickoff or assign owners without it | Yes |
| Q3 | Which languages do candidates need, which is the base language, and is any of them right-to-left (for example for Middle East hotels)? | One translation and one review task per language; right-to-left needs extra checks | Yes |
| Q4 | Which hotels and countries are in scope for go-live? All at once, or in waves? | Decides whether the plan has one block or one block per wave | Yes |
| Q5 | Which ATS do you use, and do you want TalentBridge connected to it? Who is the technical contact? | Integration tasks (T10–T12) stay or go; integration adds weeks | Yes |
| Q6 | Which assessments do you want for each role (reception, housekeeping, F&B, kitchen)? Is it a personality test and an English test, as in the demo? | Content must be agreed before we can build | Yes |
| Q7 | How many candidates do you expect, per role and per season? | Sizing, scoring and planning of the first weeks | No |
| Q8 | How many recruiters and hiring managers will use TalentBridge, and in which roles? | Account setup; 100+ users means a train-the-trainer approach | No |
| Q9 | Can you send your logo, brand colours and any other brand assets? | Candidate pages and emails | No |
| Q10 | Do you need a security questionnaire or a data processing agreement before we configure anything? | Would add tasks before branding configuration (T05) | No |
| Q11 | Who will test (user acceptance testing) and who gives final sign-off? | Owners for T13 and T15 | No |

## Things sales promised that we must check
- **Go-live on 11 January:** "want to go live 11 JANUARY!!! … I said should be ok". Not checked with implementation and not achievable (see Timeline check). Sales to help reset the expectation.
- **Assessments "like the demo":** "something like what we showed in the demo. personality + english test?". Check with Sam exactly what was shown and whether it is standard content or custom work.
- **ATS integration:** "maybe they'll want integration". Nothing was promised in the notes, but confirm with Sam that no integration was agreed during the sale.
