# Risks and open questions – Ondaline Contact Services

**Prepared on:** 2026-12-21 · **Target go-live:** 2027-03-01 (1 March 2027, all sites at once)

## Timeline check
- **Weeks between today and go-live:** 10 weeks (2026-12-21 to 2027-03-01). TalentBridge is closed 24 December – 1 January, so the earliest kickoff is 2027-01-06, leaving about 8 weeks from kickoff to go-live.
- **Standard implementation:** 6–10 weeks (adjusted for scope: 2 languages (French + Spanish), an open data-storage / security question for the Morocco site, 3 assessment types including a voice recording and a language level check, 5 sites in 3 countries going live at once, and low-bandwidth candidate devices)
- **Verdict:** Tight
- Ten weeks is inside the standard range, but the holiday closure pushes kickoff to 2027-01-06, which is later than the plan's G-9w start (2026-12-28). The plan is therefore **compressed**: branding, the recruiter list, security / data-processing paperwork and agreeing assessment content all have to happen in the first week after kickoff. 1 March 2027 is achievable only if the base language, data-storage answer and assessment content are settled at kickoff and the client meets every checklist date.

## Top risks
| # | Risk | Evidence from the notes | Severity | How we reduce it | Owner |
|---|---|---|---|---|---|
| R1 | Compressed start: after the holiday closure, content agreement (normally 10 working days) shrinks to 3, and branding, recruiter list, security questionnaire and DPA are all due in the first week | "go-live: 1 March 2027, all sites at once" (kickoff cannot be before 2027-01-06) | High | Send the checklist on kickoff day, agree content scope in the kickoff meeting, weekly status check; agree a fallback (later date or phased sites) at kickoff if first-week items slip | Both |
| R2 | Data storage for the Morocco site is unanswered and was left open by sales; security questionnaire and DPA must be done before configuration starts | "Morocco site – need to check where data is stored, Sofía asked, I said I'd come back to her" | High | Get a written answer from TalentBridge on data storage before kickoff; bring it to the kickoff; start the security questionnaire and DPA on kickoff day | TalentBridge |
| R3 | Candidates on old Android phones and bad wifi: the voice recording and typing test may perform poorly and lose candidates | "candidates often use old android phones, bad wifi in some areas, must work on low bandwidth" | High | Confirm technical requirements for voice and typing tests on low bandwidth before committing; include real-device, low-bandwidth tests in UAT (T13) | TalentBridge |
| R4 | Requested features not yet confirmed as available: language level check (FR & ES), voice recording, typing speed + accuracy test, recruiter dashboard per site | "they want a language level check (FR & ES) inside the assessment"; "short voice recording … – they love this idea"; "they want a recruiter dashboard per site" | High | Check each item with Product before kickoff; present only confirmed scope at kickoff; log any gap as a change or later phase | TalentBridge |
| R5 | No ATS: TalentBridge is expected to be the main hiring tool at very high volume, which may go beyond what the platform is set up to do | "no ATS!! they use spreadsheets + email. want to use TalentBridge as the main tool for now"; "~14,000 hires/yr" | Medium | Clarify at kickoff what "main tool" means (candidate tracking, exports, reporting); agree what stays in spreadsheets; note the possible ATS "next year" for later | Both |
| R6 | Big-bang go-live across 5 sites in 3 countries with 25 recruiters and only two named client contacts | "sites in France (Lille, Lyon), Spain (Valencia, Seville) and Morocco (Casablanca…)"; "all sites at once"; "25 recruiters in total" | Medium | Ask for a contact per site; confirm who tests and signs off; discuss whether a phased rollout is acceptable if the plan slips | Client |
| R7 | Main contact prefers WhatsApp: decisions may not be recorded in a shared, traceable place | "very responsive on whatsapp lol" | Low | Agree the project channel at kickoff; confirm decisions by email after each meeting | TalentBridge |

## Questions for the client
| # | Question | Why it matters | Blocks the plan? |
|---|---|---|---|
| Q1 | Which language is the base language for candidate texts – French or Spanish? Which language does each site use (Lille, Lyon, Valencia, Seville, Casablanca)? | The plan assumes French as the base (3 of 5 sites) with Spanish as the translation; if this is wrong, approval and translation tasks swap | Yes |
| Q2 | Where must candidate data for the Morocco (Casablanca) site be stored, and what security / data-processing documents do you need from us (security questionnaire, DPA, IT or data protection contact)? | Configuration (T05) cannot start until the security questionnaire and DPA are done; sales promised an answer | Yes |
| Q3 | Is 1 March 2027 a fixed date, and must all 5 sites go live together, or could sites go live in waves if needed? | The plan is compressed; a phased option gives a fallback | No |
| Q4 | Language level check: which levels do bilingual agents need in French and Spanish, and for which roles or client accounts? | Defines the language check content and scoring | No |
| Q5 | Situational judgement test: do you have scenarios or competencies you want covered, or should we start from our standard content? | Content must be agreed within 3 working days of kickoff (T06) | No |
| Q6 | Typing test: what speed and accuracy thresholds do you use today? | Sets pass marks for the typing test | No |
| Q7 | Voice recording: in which languages, who listens to the recordings, and how are they scored? | Affects build, recruiter workload and bandwidth requirements | No |
| Q8 | Recruiter dashboards: what should each site's dashboard show? Can you send the list of the 25 recruiters by site? | Needed for user setup (T04) and to check the dashboard request | No |
| Q9 | What devices and connection quality do candidates typically have at each site? Can you help us test on real devices? | Low-bandwidth testing in UAT (T13) | No |
| Q10 | Who are the contacts for Lyon, Valencia, Seville and Casablanca? Who will test (UAT) and who gives the final go / no-go? What is Benoît Lacaze's role in the project? | Owners for checklist items, testing and sign-off | No |
| Q11 | Without an ATS, what do you need TalentBridge to do beyond assessments (tracking candidates, exports, reporting)? Is an ATS planned for next year, and which one? | Sets expectations for "main tool" and future integration | No |
| Q12 | Which language and channel do you prefer for project communication (email, WhatsApp, calls)? | Keeps decisions traceable and communication clear | No |

## Things sales promised that we must check
- Sales (Julien) told Sofía Arrieta he would come back to her on **where data is stored for the Morocco site** – an answer is owed.
- **Language level check (FR & ES) inside the assessment** – requested by the client; check it is supported before it is presented as in scope.
- **Short voice recording ("answer this angry customer")** – "they love this idea"; unclear whether sales presented it as included. Check it is supported, including on low bandwidth.
- **Typing speed + accuracy test** – check it is available in our library.
- **Recruiter dashboard per site (25 recruiters)** – check this is a standard feature, not custom work.
- **TalentBridge as the main tool instead of an ATS** – check the client's expectations match what the platform does.
- **Works on old Android phones and low bandwidth** – check our technical requirements before confirming.
