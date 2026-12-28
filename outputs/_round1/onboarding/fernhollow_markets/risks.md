# Risks and open questions – Fernhollow Markets

**Prepared on:** 2026-12-21 · **Target go-live:** 2027-02-15 (client calls it a "hard deadline")

## Timeline check
- **Weeks between today and go-live:** 8 weeks (2026-12-21 to 2027-02-15). Real working time is shorter: TalentBridge is closed 24 December – 1 January, so the earliest kickoff is 2027-01-06, which leaves about 6 working weeks.
- **Standard implementation:** 6–10 weeks (heavy scope here: Hirelane integration with auto-invite and results write-back, 300+ store managers to train, ~9,000 hires a year with seasonal peaks)
- **Verdict:** Tight
- 8 weeks is inside the "Tight" band, and the scope makes it tighter. The kickoff (2027-01-06) is later than G-9w, so the plan is **compressed**: several tasks run with shorter durations than the standard guide (marked `COMPRESSED` in `project_plan.csv`), with no buffer left. With full standard durations, a go-live counted from a 6 January kickoff would land around 2027-03-10 (kickoff + 9 weeks), which is after Easter hiring starts. We need Dean's team to hit every client due date and an agreed fallback if the Hirelane integration is not ready.

## Top risks
| # | Risk | Evidence from the notes | Severity | How we reduce it | Owner |
|---|---|---|---|---|---|
| R1 | Compressed timeline with no buffer, right before the Easter hiring peak. Any late client item moves go-live. | "go-live: 15 Feb 2027 hard deadline, easter hiring starts end of Feb" | High | Kickoff on 2027-01-06, client checklist sent the same day, weekly check-ins, agree at kickoff what happens if a date slips (fallback plan). | Both |
| R2 | Hirelane integration is on the critical path and we have no IT contact yet. Auto-invite and results write-back are not yet confirmed as possible. | "ATS: Hirelane (cloud). they want auto invite to assessment when candidate applies + results back into Hirelane"; IT contact: "someone from their IT team – Dean will send name" | High | Get the IT contact name and Hirelane sandbox access by 2027-01-11 (T10). TalentBridge checks Hirelane capabilities before kickoff. Agree a fallback (e.g. go live without write-back) at kickoff. | Both |
| R3 | Client expects apply → test → interview slot in under 48h. Interview scheduling is not confirmed as part of TalentBridge scope. | "candidate should apply, test, and get an interview slot in under 48h" | High | Check internally what we can deliver. At kickoff, agree which part TalentBridge owns (invite and results) and which part sits in Hirelane or with store managers. | TalentBridge |
| R4 | Training 300+ store managers before go-live, with a request for a video instead of live sessions that nobody has confirmed. | "they want to train 300+ store managers to read results. Dean asked if we can do 'a video or something' instead of live sessions" | Medium | Plan uses train-the-trainer plus a recorded training video (guide rule for 100+ users). Confirm the format internally before promising anything. Client cascades to stores. | Both |
| R5 | Rollout scope and user access are unclear: pilot in 20 stores or everywhere, and whether store managers log in to TalentBridge or only see results in Hirelane. Both change the plan, the user list and training. | "maybe pilot in 20 stores first then said no just go everywhere. to clarify"; "do store managers get a TalentBridge login or only see results in Hirelane?" | Medium | Decide both at kickoff. Pilot task kept as conditional in the plan (T21). | Client |
| R6 | High volume with sharp seasonal peaks, so any problem at go-live hits many candidates at once. | "around 9,000 hires a year!! huge spikes at easter + summer + xmas"; "~310 stores across UK + Ireland" | Medium | Thorough UAT on mobile, hypercare daily check-ins in the first week after go-live. | Both |
| R7 | Scope creep: a second assessment for team leaders. | "maybe a 2nd one for team leaders later, not now" | Low | Keep out of this project. Log it for the Customer Success Manager after go-live. | TalentBridge |

## Questions for the client
| # | Question | Why it matters | Blocks the plan? |
|---|---|---|---|
| Q1 | Who is the IT contact for Hirelane, and when can we get sandbox access? | Integration is on the critical path; sandbox access is due 2027-01-11 (T10). | Yes |
| Q2 | Pilot in 20 stores first, or go live in all ~310 stores at once? | A pilot changes the rollout into waves and adds tasks before go-live. | Yes |
| Q3 | Do store managers get a TalentBridge login, or do they only see results in Hirelane? | Changes the user list (T04), the integration scope and the training. | Yes |
| Q4 | What exactly should go back into Hirelane (score, report link, status), and which job requisitions and fields? | Needed to configure the integration (T11) in time. | Yes |
| Q5 | The 48h goal: who books the interview slot, and in which tool (Hirelane, TalentBridge, store manager)? | Sets what TalentBridge must deliver and how we measure success. | Yes |
| Q6 | If something is not ready (e.g. Hirelane write-back), can we go live on 15 Feb with a fallback, or does the date move? | The plan has no buffer; we need the fallback agreed up front. | Yes |
| Q7 | Do team leaders take the same 15-minute assessment as store assistants and night shift stockers for now? | Confirms the content we build in T06–T07. | No |
| Q8 | Which training format suits you: train-the-trainer plus a recorded video, and who will cascade to the store managers? | 300+ store managers to reach before go-live. | No |
| Q9 | Who signs off the assessment, emails and branding, and who makes the go / no-go decision? | Needed for T15 on 2027-02-08. | No |
| Q10 | Who will run user acceptance testing on your side? | UAT runs 2027-01-26 to 2027-02-02 (T13). | No |
| Q11 | Logo files and the exact green (HEX code). | Branding is due 2027-01-11 (T03). | No |
| Q12 | Does your team need a security or data protection review before go-live? | Not mentioned in the notes; if yes it adds tasks before branding configuration. | No |

## Things sales promised that we must check
No explicit "yes" from sales is recorded in the notes. These client expectations were raised on the sales call and nobody has confirmed them. Check them before anyone agrees to them:
- Candidate can "apply, test, and get an interview slot in under 48h" (interview scheduling is not confirmed as TalentBridge scope).
- Auto-invite to the assessment when a candidate applies in Hirelane, and results written back into Hirelane.
- Training for store managers by "a video or something" instead of live sessions.
- One short assessment, "15 min max, mobile first", for all store roles.
- Possible pilot in 20 stores (client was unsure).
