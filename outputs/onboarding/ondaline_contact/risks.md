# Risks and open questions – Ondaline Contact Services

**Prepared on:** 2026-12-21 · **Target go-live:** 2027-03-01 (all sites at once)

## Timeline check
- **Weeks between today and go-live:** 10 weeks (2026-12-21 to 2027-03-01)
- **Standard implementation:** 6–10 weeks (adjusted for: 2 candidate languages (French + Spanish) with no named base language, no ATS, 5 sites in 3 countries going live together, and the TalentBridge closure 24 Dec – 1 Jan)
- **Verdict:** Tight
- The date is 10 weeks away, but the closure pushes kickoff to 2027-01-06, so every task before user acceptance testing had to be compressed to about 72% of its standard length (guide section 5). The compressed plan still fits: the last translation reviews are due 2027-02-01 and testing starts 2027-02-02, with no slack. Any late input from Ondaline in January will move go-live.

## Top risks
| # | Risk | Evidence from the notes | Severity | How we reduce it | Owner |
|---|---|---|---|---|---|
| R1 | Compressed plan with zero slack before testing; one big-bang launch across 5 sites in 3 countries | "go-live: 1 March 2027, all sites at once"; sites in "Lille, Lyon", "Valencia, Seville", "Casablanca" | High | Lock base language, content owners and reviewers at kickoff; weekly check on January deliverables; agree at kickoff what happens if items are late | Both |
| R2 | Candidate devices and connections may not support the voice recording and typing test well | "candidates often use old android phones, bad wifi in some areas, must work on low bandwidth"; "typing speed + accuracy test"; "short voice recording" | High | Check with product how voice recording and the typing test behave on low bandwidth and on phones before agreeing scope; include low-end Android tests in UAT | TalentBridge |
| R3 | Morocco data storage question is open and sales promised an answer; if it turns into a security questionnaire or data agreement, the guide adds 2 weeks and the plan would no longer fit | "Morocco site – need to check where data is stored, Sofía asked, I said I'd come back to her" | High | Get the hosting answer from TalentBridge before kickoff and give it to Sofía Arrieta; ask at kickoff whether any formal review is needed | TalentBridge |
| R4 | No ATS: Ondaline expects TalentBridge to be its main hiring tool at very high volume, which may go beyond assessment scope | "no ATS!! they use spreadsheets + email. want to use TalentBridge as the main tool for now"; "~14,000 hires/yr"; "recruiter dashboard per site, 25 recruiters" | Medium | Check the signed scope for per-site dashboards and candidate management; set clear expectations at kickoff | Both |
| R5 | Two languages plus a language level check, but no base language named; translation and review time is compressed | "languages: french + spanish"; "language level check (FR & ES) inside the assessment"; "(FR + ES versions)" | Medium | Blocking question on base language at kickoff; confirm the language level check is available; name native-speaker reviewers early | Both |
| R6 | Decisions may be made over WhatsApp and get lost | "very responsive on whatsapp lol" | Low | Agree at kickoff that decisions and approvals are confirmed by email | TalentBridge |
| R7 | Possible regional holiday at the Seville site on go-live day | Seville site in the notes; Andalusia Day (28 Feb) falls on Sunday 2027-02-28 | Low | Check whether the holiday is moved to Monday 2027-03-01 and whether Seville recruiters work that day | Both |

## Questions for the client
| # | Question | Why it matters | Blocks the plan? |
|---|---|---|---|
| Q1 | Which language is the base language for content: French or Spanish? (The plan uses English as a working base until you confirm.) | Sets which texts are written first and which are translated; changes the translation tasks | Yes |
| Q2 | Is 1 March 2027 a firm date for all sites at once, and is a later or phased start possible if January inputs slip? | The plan has no slack before testing | No |
| Q3 | What language level do bilingual agents need in French and Spanish, and which roles or sites need it? | Defines the language level check content and scoring | No |
| Q4 | Will candidates take the typing test and voice recording on their phones, or on site computers? | Typing on old phones may give unfair results; affects build and testing | No |
| Q5 | What exactly does Ondaline need on the per-site recruiter dashboards, and which recruiters belong to which site? | Scope check and account set-up for 25 recruiters | No |
| Q6 | For the Morocco site: is there a specific legal or internal requirement on where candidate data is stored? Will a formal security or data review be needed? | A formal review adds tasks and about 2 weeks | No |
| Q7 | Without an ATS, how will candidates be invited and how will results be shared today (spreadsheets, email)? | Defines how TalentBridge is set up as the main tool | No |
| Q8 | Who sends branding assets, and who are the native-speaker reviewers for French and Spanish? | Owners for the January deliverables | No |
| Q9 | Will Benoît Lacaze be part of the project team for the French sites, and who gives final sign-off? | Testing and go / no-go owners | No |
| Q10 | Which language would Sofía Arrieta prefer for project communication, and can we use email for decisions? | Keeps decisions traceable | No |

## Things sales promised that we must check
- Julien told Sofía Arrieta he would come back to her on where data is stored for the Morocco site ("I said I'd come back to her"). This answer is still owed.
- Not stated as promised, but check they are in the signed scope before kickoff: language level check (FR & ES) inside the assessment; voice recording "answer this angry customer"; recruiter dashboard per site; using TalentBridge as the main tool with no ATS.

## Assumptions
- No base language is named, so English is the working base (guide section 4) and French and Spanish each get translate and review tasks (T20–T23). This changes once Q1 is answered.
- The guide's fixed tasks (T13 onwards) keep their guide dates even where their dependencies finish earlier (T15, T16, T19). "Starts the working day after its dependencies" is read as "not earlier than".
- Compression used A = 18 working days (2027-01-07 to 2027-02-01) and S = 25 working days (2026-12-18 to 2027-02-01), ratio 0.72.
- The candidate voice recording is not treated as "client records its own videos", so no video tasks were added.
- The Morocco data storage question is treated only as a question (guide section 4), so no security questionnaire or data agreement tasks were added.
- The Morocco site is French-speaking per the notes, so no right-to-left tasks were added.
- The language level check is treated as part of assessment content (T06/T07), not a separate task.
- Welcome email is in English: the notes suggest Sofía Arrieta speaks Spanish and French but do not state her preferred language.
- Client checklist owners: Sofía Arrieta (main contact) for approvals and sign-offs; [TO CONFIRM] where the notes name no owner.
- UAT testers are due with T09 (no ATS), following the example in guide section 6.
