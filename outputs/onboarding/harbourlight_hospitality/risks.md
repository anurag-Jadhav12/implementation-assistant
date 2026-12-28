# Risks and open questions – Harbourlight Hospitality

**Prepared on:** 2026-12-21 · **Target go-live:** client asked for 2027-01-11 · PROPOSED 2027-03-10 (to confirm at kickoff)

## Timeline check
- **Weeks between today and go-live:** 3 weeks (2026-12-21 to 2027-01-11). Only 5 TalentBridge working days fall in that window before go-live week because of the 24 December – 1 January closure.
- **Standard implementation:** 6–10 weeks (scope still unknown: languages, ATS integration and assessments are all unconfirmed)
- **Verdict:** NOT REALISTIC
- This timeline is not realistic. The client asked for 11 January, which is under 6 weeks away, and the kickoff itself can't happen before 2027-01-06. The earliest realistic go-live is **Wednesday 2027-03-10** (kickoff 2027-01-06 + 9 weeks; no security questionnaire or DPA in the notes). The plan is built on that date.

## Top risks
| # | Risk | Evidence from the notes | Severity | How we reduce it | Owner |
|---|---|---|---|---|---|
| R1 | The client expects to go live on 11 January and sales told them it was fine. The realistic date is 10 March, which may disappoint them and clash with their summer-season hiring start. | "want to go live 11 JANUARY!!! they want to start hiring right after new year. I said should be ok" | High | Sales and [Implementation Manager] align before kickoff; explain the proposed 10 March date at kickoff; explore what the client really needs live first and when. | Both |
| R2 | We don't know who the main client contact is, so we can't send the welcome email or book the kickoff. | "I think Mark? or Marco. his email is somewhere in the thread, will forward" | High | Ask Sam to forward the email thread today; confirm name, role and email before anything goes out. | TalentBridge |
| R3 | Languages are unknown. Each extra language adds translation and review work; a right-to-left language would add more. | "languages: \"the usual ones\" – didn't ask which"; "in europe + some in the middle east?" | High | Blocking question at kickoff; English used as working base; translation tasks marked CONDITIONAL in the plan until languages are confirmed. | Both |
| R4 | ATS and integration needs are unknown. An integration is the longest stream in the plan. | "ATS: they have one but not sure which. maybe they'll want integration" | Medium | "Confirm which ATS and integration needs" task right after kickoff (due 2027-01-13); get sandbox access early. | Client |
| R5 | Assessment scope is vague and tied to a demo, so expectations may not match what we build. | "assessments: \"something like what we showed in the demo\". personality + english test?" | Medium | Check with Sam exactly what the demo showed; agree assessments per role (reception, housekeeping, F&B, kitchen) at kickoff. | Both |
| R6 | Size of the rollout is unknown (countries, hotels, volume, number of recruiters), so training and configuration effort can't be sized. A large recruiter group (100+) would change the training approach. | "\"around 40 hotels\" or maybe more, in europe + some in the middle east?"; "volume: \"a lot\", they didn't give a number" | Medium | Ask for countries, hotel list, expected volume and recruiter list at kickoff; adapt the training task if 100+ recruiters. | Client |
| R7 | If the Middle East hotels are in scope, Eid al-Fitr is expected around 9–10 March 2027 (date depends on moon sighting), right at the proposed go-live. | "some in the middle east?" | Low | Confirm countries; if relevant, agree whether to keep 10 March or adjust for those hotels. | Both |

## Questions for the client
| # | Question | Why it matters | Blocks the plan? |
|---|---|---|---|
| Q1 | Who is the main contact for this project (name, role, email)? Sales notes mention someone in HR, possibly Mark or Marco. | We need one owner for the checklist, sign-offs and kickoff. | Yes |
| Q2 | Which languages do candidates and recruiters need ("the usual ones")? Which language should be the base for content? Do the Middle East hotels need Arabic or another right-to-left language? | Each language adds translation and review tasks; right-to-left needs an extra display check. | Yes |
| Q3 | You asked to go live on 11 January. Can we agree on the proposed 10 March 2027, and is there anything that must be ready earlier for your summer-season hiring? | Sets the go-live date the whole plan is built on. | Yes |
| Q4 | Which ATS do you use, and do you want TalentBridge connected to it? Who is the technical contact? | Integration is the longest stream; we can't start it without this. | Yes |
| Q5 | Which assessments do you want for which roles (reception, housekeeping, F&B, kitchen)? Is it a personality assessment plus an English test? | Defines what we build and score. | No |
| Q6 | Which countries and how many hotels are in scope at go-live? Is it one go-live for all hotels or a phased rollout? | Changes the plan structure (waves) and the training scope. | No |
| Q7 | Roughly how many candidates do you expect to assess for the summer season? | Sizing and support planning. | No |
| Q8 | How many recruiters or hiring managers will use TalentBridge? | Over 100 users changes the training approach. | No |
| Q9 | Beyond the logo, do you have brand colours or brand guidelines for candidate pages? | Needed for branding configuration. | No |
| Q10 | Do you need a security questionnaire, data processing agreement or DPO review? | If yes, the earliest realistic go-live moves by about 2 weeks. | No |

## Things sales promised that we must check
- Go-live on 11 January 2027: sales said "should be ok". It is not realistic (see Timeline check).
- Assessments "something like what we showed in the demo": check with Sam exactly what was shown (personality + English test?) and that it matches what we can deliver.

## Assumptions
- "The usual ones" is read as more than one language, but none are named. English is used as the working base language, and one CONDITIONAL placeholder pair of translate/review tasks (T21/T22) is in the plan. Once languages are confirmed, add one pair per language (plus a right-to-left check if needed).
- Kickoff date counted from today (Monday 2026-12-21): working days 22 and 23 December, then 4, 5 and 6 January (closure skipped). Kickoff = Wednesday 2027-01-06.
- No security questionnaire or DPA is in the notes, so no +2 weeks was added to the earliest realistic go-live.
- One single go-live for all hotels; the notes mention no waves or pilot.
- Number of recruiters unknown, so the standard "Recruiter training" task (T16) is kept.
- Start dates use the guide's due offset minus duration. Where a task has slack, it starts later than the working day after its dependency, but never before it (rule 5 read as "no earlier than").
- T13 (UAT) also depends on the CONDITIONAL translation review task T22.
- Main contact shown as [CONTACT NAME – TO CONFIRM] everywhere, since the notes don't settle between "Mark" and "Marco".
