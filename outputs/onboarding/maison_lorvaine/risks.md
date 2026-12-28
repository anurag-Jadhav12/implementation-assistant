# Risks and open questions – Maison Lorvaine

**Prepared on:** 2026-12-21 · **Target go-live:** 2027-04-02

## Timeline check
- **Weeks between today and go-live:** 14.6 weeks (102 days, 2026-12-21 to 2027-04-02)
- **Standard implementation:** 6–10 weeks (heavy scope here: 5 languages including Arabic right-to-left, client-recorded videos in each country, legal sign-off of the privacy notice in 5 languages, strict brand approval)
- **Verdict:** Tight
- The date is more than 6 weeks away and the plan fits without compression (kickoff 2027-01-06, first working tasks start 2027-02-01). It is Tight because of the heavy scope: videos, four translations and the legal review all have to land between mid-February and 19 March, with little slack if anything slips.

## Top risks
| # | Risk | Evidence from the notes | Severity | How we reduce it | Owner |
|---|---|---|---|---|---|
| R1 | Client refuses to launch because the candidate pages do not meet their brand standard | "if the candidate page looks cheap we will not launch"; "40 page brand book. exact pantone colours, their own font, no stock photos" | High | Get the brand book, font files and images by 2027-02-05; check early that their own font can be used on candidate pages; formal brand approval task (T29) by 2027-02-19 before testing | Both |
| R2 | Video questions are not filmed in time in every country | "video questions must be recorded by their own staff, they will film them in each country (timing unclear)" | High | Agree a filming plan per country at kickoff; recordings due 2027-02-26 (T30, default 10 days – confirm) | Client |
| R3 | Translation reviews are late or unowned, which also delays the legal review | "who signs off translations in Japan? no one named yet"; languages "FR, IT, EN, JP, AR"; no base language named | High | Confirm the base language at kickoff; name one reviewer per language before translations start (2027-02-22); reviews due 2027-03-05 | Client |
| R4 | Legal review of the privacy notice in 5 languages takes longer than the window | "legal team wants to review the candidate privacy notice in all 5 languages before launch" | High | Ask legal for their contact and expected duration at kickoff; plan assumes 10 working days (2027-03-08 to 2027-03-19); go / no-go depends on it | Client |
| R5 | Rollout model changes from one go-live to country by country, which would restructure the plan | "Clémence said 'probably all at once' but Luca looked unsure" | Medium | Decide at kickoff; plan currently assumes one go-live for all countries | Client |
| R6 | Arabic right-to-left display was confirmed by sales without checking | "they asked if arabic right-to-left works, I said yes (pls check!!)" | Medium | Check internally before kickoff; right-to-left display check (T28) by 2027-03-05; do not confirm to the client until checked | TalentBridge |
| R7 | Public holidays in the last 2 weeks before go-live: Good Friday 2027-03-26 (UK) and Easter Monday 2027-03-29 (France; Italy; UK) – during final sign-off and recruiter training | Countries: "France, Italy, UK, Japan, UAE" | Low | Dates not moved (per guide); plan training and go / no-go attendance around these days | Both |

## Questions for the client
| # | Question | Why it matters | Blocks the plan? |
|---|---|---|---|
| Q1 | Which language is the base language for content (the one written and approved first)? We are using English as a working base until you confirm. | Sets which texts are approved first and which four languages are translated | Yes |
| Q2 | One go-live for all five countries, or country by country? | Country by country means a wave plan with different dates and repeated tasks | Yes |
| Q3 | When and where will each country film its video questions? Can all recordings be ready by 2027-02-26? | Videos must be added before testing starts on 2027-03-08 | Yes |
| Q4 | Who reviews and signs off each translation (French, Italian, Japanese, Arabic)? Japan has no one named yet. | Reviews are due 2027-03-05 and feed the legal review | No |
| Q5 | Who in the legal team reviews the privacy notice, and how many working days do they need? Is it your own privacy notice text or ours? | Legal sign-off is planned for 2027-03-08 to 2027-03-19 (10-day default) | No |
| Q6 | Which version of Orbitas Recruit are you on, and is Luca Ferrandi the technical contact for the integration? | Needed for sandbox access by 2027-02-12 | No |
| Q7 | Can you share the brand book, your font files (with web use licence) and HEX equivalents of your Pantone colours? | Candidate pages need web colours and fonts; no stock photos means we need your images | No |
| Q8 | What should the boutique manager and HQ generic assessments contain? (Sales advisor: situational judgement + video.) | Content and scoring must be agreed by 2027-02-12 | No |
| Q9 | How many recruiters and boutique managers will use TalentBridge? | Sets the training format and account set-up | No |
| Q10 | If Switzerland is added later in the year, which languages and roughly when? | Would need a later rollout and possibly new languages | No |

## Things sales promised that we must check
- Arabic right-to-left display works: "they asked if arabic right-to-left works, I said yes (pls check!!)".

## Assumptions
- Kickoff is 2027-01-06: the 5th working day after today (22 Dec, 23 Dec, 4 Jan, 5 Jan, 6 Jan), skipping the 24 Dec – 1 Jan closure.
- English is the working base language (the notes don't name one); French, Italian, Japanese and Arabic get translate and review tasks.
- One go-live for all five countries (the notes lean "probably all at once"; the guide doesn't cover an unclear wave decision).
- The legal review of the privacy notice is treated as a "sign-off by another team" (not a DPA or security questionnaire), with the 10-day default. It depends on the English approval (T09) and the four translation reviews. It feeds T15 (go / no-go), not T13 (testing).
- One "Record videos" / "Add videos" pair covers all countries (single go-live), with the 10-day default duration.
- The ATS is named (Orbitas Recruit), so no "Confirm which ATS" task was added; the version question is only a question.
- Switzerland is a possible country, not a named language, so no conditional tasks were added; only a question.
- The number of recruiters is unknown, so standard recruiter training (T16) is kept.
- T06 and T07 cover all three assessments together; no separate tasks per assessment.
- "Every task starts the working day after its dependency is due" is read as "not before": tasks keep their guide due date and duration, so some start later than the day after their dependency.
- Client-side owners: Clémence Aubry (main contact) for items the notes don't assign to anyone else, Luca Ferrandi for the ATS; translation reviewers and legal contact are [TO CONFIRM].
