# Risks and open questions – Serevan Therapeutics

**Prepared on:** 2026-12-21 · **Target go-live:** 2027-04-06

## Timeline check
- **Weeks between today and go-live:** 15 weeks (2026-12-21 → 2027-04-06)
- **Standard implementation:** 6–10 weeks (heavy scope here: security questionnaire and DPA before configuration, QA sign-off, SSO, custom ATS integration, possible French)
- **Verdict:** Tight
- There is enough calendar time and the plan did not need compressing (kickoff 2027-01-06, plan built back from 6 April 2027). It is rated Tight because of the heavy scope: the security questionnaire and DPA must both be done by 2027-02-09 before configuration starts, and QA's 2-week sign-off fills the slot before go / no-go exactly, with no buffer.

## Top risks
| # | Risk | Evidence from the notes | Severity | How we reduce it | Owner |
|---|---|---|---|---|---|
| R1 | Security questionnaire or DPA runs late and holds up all configuration (branding, assessments, ATS) | "full security questionnaire (~180 questions) BEFORE any candidate data goes in"; "DPA signed before config starts (legal says 2-4 weeks)"; go-live "flexible if security review takes longer" | High | Get the questionnaire and DPA draft at kickoff; plan uses the 4-week upper estimate (2027-01-13 → 2027-02-09); weekly check with Dr. Anneke Vos; agree up front what happens to go-live if 2027-02-09 is missed | Both |
| R2 | Integration with a customised ATS takes longer than the standard 10 days | "ATS: Corvel Talent Suite – they have a custom setup, integration might be tricky" | High | Added "Confirm ATS integration needs" (due 2027-02-09) before sandbox access; get a technical contact and sandbox early; escalate to our integration team after the first review | Both |
| R3 | QA sign-off has no buffer and runs during UAT; late fixes may need QA to re-review | "everything must be signed off by QA before go-live, QA needs 2 weeks"; "validated / audited content matters a lot" | High | QA review planned 2027-03-10 → 2027-03-23 (fits exactly); agree at kickoff what QA reviews, which evidence they need, and how fixes from UAT get re-checked before go / no-go on 2027-03-30 | Client |
| R4 | Data requirements may not match standard product setup (EU-only storage, video deletion after 6 months, no AI scoring on video) | "data stored in EU only"; "candidate video deleted after 6 months"; "no AI scoring on video, humans decide. they were very clear on this" | Medium | Confirm internally that each one is supported and configured before the security questionnaire is answered; write the answers down for the DPO | TalentBridge |
| R5 | Language scope not decided; French adds translation and review work | "maybe french for some lab tech roles in Belgium – they'll decide in january" | Medium | French tasks are in the plan as CONDITIONAL; ask for the decision as early as possible in January, at the latest before translation starts on 2027-02-24 | Client |
| R6 | SSO setup for about 60 users depends on the client's IT team | "IT contact for SSO: Niamh Gallagher (they want SSO login for recruiters + hiring managers, ~60 users)" | Medium | Invite Niamh Gallagher to kickoff; collect identity-provider details with the recruiter list (2027-02-16); SSO set up 2027-03-03 → 2027-03-09, before UAT | Both |
| R7 | Public holidays in the last 2 weeks before go-live: Good Friday 26 March 2027 (holiday in most Swiss cantons) and Easter Monday 29 March 2027 (Belgium, Ireland, Switzerland) fall during recruiter training and just before go / no-go | "R&D sites in Belgium + Ireland + Switzerland" | Low | Dates not moved (guide rule); schedule training sessions around local holidays per site | TalentBridge |

## Questions for the client
| # | Question | Why it matters | Blocks the plan? |
|---|---|---|---|
| Q1 | Will French be needed for lab technician roles in Belgium? When will you decide? (The plan needs the answer before 2027-02-24 at the latest.) | Languages are key information; French adds translation and native-speaker review tasks | Yes |
| Q2 | Can you send the security questionnaire (~180 questions) at kickoff, and who on your side reviews our answers with Dr. Anneke Vos? | Must be completed by 2027-02-09; configuration and candidate data wait for it | Yes |
| Q3 | Who in legal owns the DPA, and can it start right after kickoff so it is signed by 2027-02-09? | Configuration cannot start before the DPA is signed; legal estimated 2–4 weeks | Yes |
| Q4 | What is customised in your Corvel Talent Suite setup, who is the technical contact, and is a sandbox available? | Decides how much integration work is needed; feeds the 2027-02-09 integration-needs task | Yes |
| Q5 | Is 6 April 2027 the target, and what is the latest acceptable date if the security review takes longer? | Notes say the date is "flexible if security review takes longer"; we need to know the limit | No |
| Q6 | What exactly does QA sign off (assessments, scoring, emails, translations, branding?), who leads it, and what evidence do they need? | QA review has 2 weeks and no buffer before go / no-go | No |
| Q7 | For IT roles: which skills or programming languages should the coding test cover? For clinical roles: which scientific reasoning test and which interview questions for the structured video interview? Will you record any question videos yourselves? | Scope of assessments to agree by 2027-02-16 | No |
| Q8 | For the 6-month video deletion: 6 months from which point (interview completed, hiring decision)? | Needed to configure retention correctly and answer the questionnaire | No |
| Q9 | Which identity provider do you use for SSO, and of the ~60 users how many are recruiters and how many hiring managers, in which countries? | SSO setup and training plan | No |
| Q10 | Who owns branding assets, the recruiter list, email approval and UAT testing on your side? | Owners for the client checklist | No |

## Things sales promised that we must check
The notes do not say what sales (Olu A.) committed to. These client requirements must be confirmed internally before we repeat them to the client:
- Candidate data stored in the EU only.
- Candidate video deleted after 6 months.
- No AI scoring on video interviews; humans decide.
- Availability of a coding test (IT roles), a scientific reasoning test and a structured video interview (clinical roles).
- SSO login for about 60 recruiters and hiring managers.
- Integration with Corvel Talent Suite despite its custom setup.
- Any commitment on go-live flexibility ("flexible if security review takes longer").

## Assumptions
- Task start dates are calculated as due date minus (duration − 1) working days (guide 1.4); "starts the working day after its dependencies" (guide 1.5) is treated as "not before", since the guide's own fixed offsets leave gaps (e.g. T17 after T15).
- DPA duration set to 20 working days, the notes' upper estimate ("2-4 weeks"); security questionnaire uses the 15-day default.
- The "integration unclear" row was applied because the notes say the Corvel setup is custom and "might be tricky", even though the ATS is named.
- English is the base language ("english for everything"); French tasks are CONDITIONAL.
- QA sign-off duration is 10 working days (notes: "QA needs 2 weeks"); it reviews T07, T09 and the French review (if French goes ahead).
- T06 (agreeing assessment content) is a discussion, not platform configuration, so it starts after kickoff and does not wait for the DPA, as in the guide.
- The structured video interview does not mean the client records its own videos, so no video-recording tasks were added (see Q7).
- The decision on French uses the due date of T08 (2027-02-23), the last task before translation starts (guide section 6).
