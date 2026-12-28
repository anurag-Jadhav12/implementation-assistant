# Risks and open questions – Serevan Therapeutics

**Prepared on:** 2026-12-21 · **Target go-live:** 2027-04-06 (client said "flexible if security review takes longer")

## Timeline check
- **Weeks between today and go-live:** 15.1 weeks (106 days). About 13.5 usable weeks once the TalentBridge closure (24 December – 1 January) and the kickoff on 2027-01-06 are taken into account.
- **Standard implementation:** 6–10 weeks (adjusted for scope: security questionnaire and DPA before configuration, 2 hiring tracks with 3 assessment types, custom Corvel Talent Suite integration, SSO, 2-week QA sign-off, possible French)
- **Verdict:** Tight
- There is enough calendar time, but the scope is heavy and the plan only holds if the DPA and the security questionnaire are both done by **2027-02-09**, because configuration cannot start before that. Every week these slip moves go-live by about a week; the client has already said the date is flexible in that case.

## Top risks
| # | Risk | Evidence from the notes | Severity | How we reduce it | Owner |
|---|---|---|---|---|---|
| R1 | Security questionnaire and DPA block configuration and could push go-live | "full security questionnaire (~180 questions) BEFORE any candidate data goes in"; "DPA signed before config starts (legal says 2-4 weeks)" | High | Ask for the questionnaire and DPA at kickoff (6 Jan); start both straight after; planned at 4 weeks (worst case) to finish by 9 Feb; weekly check-in with the DPO until signed | Both |
| R2 | Data and AI requirements may not match what we can configure | "data stored in EU only"; "candidate video deleted after 6 months"; "no AI scoring on video, humans decide. they were very clear on this" | High | Confirm internally before kickoff that we can meet each point; if any cannot be met, tell the client early rather than at UAT; dedicated configuration task T22 | TalentBridge |
| R3 | Custom ATS setup makes the integration slow or fragile | "ATS: Corvel Talent Suite – they have a custom setup, integration might be tricky" | High | Get sandbox access and a Corvel technical contact by 16 Feb; review the custom setup in the first week of configuration; agree a fallback if the integration is not ready | Both |
| R4 | Mandatory 2-week QA sign-off does not fit the standard plan | "everything must be signed off by QA before go-live, QA needs 2 weeks"; "validated / audited content matters a lot" | High | QA review runs in parallel with UAT and fixes (10–23 Mar); content freeze after fixes; any change from testing re-checked by QA before final sign-off on 30 Mar | Both |
| R5 | Languages not decided; French would add translation and review work | "english for everything. maybe french for some lab tech roles in Belgium – they'll decide in january" | Medium | French tasks are in the plan as CONDITIONAL; decision needed by 29 Jan so translation can start on 24 Feb | Client |
| R6 | SSO for ~60 users depends on a separate IT contact | "IT contact for SSO: Niamh Gallagher (they want SSO login for recruiters + hiring managers, ~60 users)" | Medium | Involve Niamh Gallagher from kickoff; SSO set-up 3–9 Mar so it can be tested in UAT | Both |

## Questions for the client
| # | Question | Why it matters | Blocks the plan? |
|---|---|---|---|
| Q1 | Will French be needed for lab technician roles in Belgium? If yes, which roles and which candidate texts? Can you decide by 29 January 2027? | Languages are key information; French adds translation and review tasks before UAT | Yes |
| Q2 | Who signs the DPA on your side, and can your legal team start as soon as we send it after kickoff? | Configuration cannot start until the DPA is signed (planned by 9 Feb) | Yes |
| Q3 | Can Dr. Anneke Vos share the security questionnaire (~180 questions) at or before kickoff, and who else will answer or review it? | No candidate data can go in before it is complete; it is on the critical path | Yes |
| Q4 | Who is the technical contact for Corvel Talent Suite, what does your custom setup look like, and when can we get sandbox access? | The integration "might be tricky"; we need access by 16 Feb to stay on plan | Yes |
| Q5 | Who in QA signs off the content, what exactly do they need to review (assessments, scoring, emails, translations), and can they review from 10 to 23 March? | QA needs 2 weeks and sign-off is required before go-live | Yes |
| Q6 | For the structured video interview: who writes the questions, and will anyone on your side record video questions? | May add recording and review tasks before the assessments are built | Yes |
| Q7 | How firm is 6 April 2027, and what is the latest acceptable date if the security review takes longer? | Lets us set a realistic back-up date now instead of under pressure later | No |
| Q8 | For the coding test: which technologies or skills should be tested for data engineers, cyber security and business analyst roles? | Needed to agree content and scoring for the IT track | No |
| Q9 | Will candidates from Switzerland and Ireland go through the same process, and is EU-only storage the requirement for all three countries? | Confirms the data set-up and the scope of the rollout | No |
| Q10 | Which identity provider do you use for SSO, and how do the ~60 users split between recruiters and hiring managers? | Needed for SSO set-up and to plan training | No |
| Q11 | Who needs training: recruiters only, or hiring managers too? | Training format and number of sessions | No |

## Things sales promised that we must check
The notes contain no explicit "I said yes", but the deal was signed with these listed as client requirements. Confirm with sales (Olu A.) what was agreed, and check we can deliver each one before it appears in anything client-facing.
- Data stored in the EU only (and whether this covers candidates in Switzerland).
- Candidate video deleted after 6 months.
- No AI scoring on video – human decision only.
- SSO login for recruiters and hiring managers (~60 users).
- Integration with Corvel Talent Suite despite their custom setup.
- A coding test (IT track) and a scientific reasoning test plus structured video interview (clinical track) – check these exist or what custom work they need.
- Answering a ~180-question security questionnaire before any candidate data goes in.
